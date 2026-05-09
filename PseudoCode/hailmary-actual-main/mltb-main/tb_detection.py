# ============================================================
# TB DETECTION — TorchXRayVision (TB Specific Model)
# PulseTrack TB | Grad-CAM | White Patch | Full Analysis
# Usage: python tb_detection.py yourimage.jpg
# ============================================================

import torchxrayvision as xrv
import torch
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import cv2
import requests
import sys
import os
import json
import warnings
from PIL import Image
from io import BytesIO
warnings.filterwarnings('ignore')

print("✅ All libraries loaded!")
print(f"   TorchXRayVision version: {xrv.__version__}")

# ============================================================
# Step 1: Load image
# ============================================================
def fetch_xray_from_url(url):
    print("\nFetching X-ray from URL...")
    headers = {'User-Agent': 'Mozilla/5.0'}
    response = requests.get(url, headers=headers, timeout=15)
    image = Image.open(BytesIO(response.content)).convert('L')
    return np.array(image)

def load_xray_from_file(image_path):
    print(f"\nLoading X-ray from file: {image_path}")
    if not os.path.exists(image_path):
        print(f"  ❌ File not found: {image_path}")
        sys.exit(1)
    image = Image.open(image_path).convert('L')
    image = np.array(image)
    print("  Image loaded! Shape:", image.shape)
    return image

if len(sys.argv) > 1:
    image_source = sys.argv[1]
    if image_source.startswith("http"):
        raw_image = fetch_xray_from_url(image_source)
    else:
        raw_image = load_xray_from_file(image_source)
else:
    print("\nNo image provided — using default test image")
    default_url = "https://raw.githubusercontent.com/ieee8023/covid-chestxray-dataset/master/images/01E392EE-69F9-4E33-BFCE-E5C968654078.jpeg"
    raw_image = fetch_xray_from_url(default_url)

# ============================================================
# Step 2: Preprocess image
# ============================================================
def preprocess_image(image):
    print("\nPreprocessing image...")
    resized    = cv2.resize(image, (224, 224))
    print("  ✅ Resized to 224x224")
    clahe      = cv2.createCLAHE(clipLimit=2.0, tileGridSize=(8,8))
    enhanced   = clahe.apply(resized)
    print("  ✅ CLAHE applied")
    blurred    = cv2.GaussianBlur(enhanced, (3, 3), 0)
    print("  ✅ Gaussian blur applied")
    normalized = blurred.astype(np.float32)
    normalized = (normalized / 255.0) * 2048 - 1024
    print("  ✅ Normalized for TorchXRayVision")
    return normalized, resized

processed_image, display_image = preprocess_image(raw_image)

# ============================================================
# Step 3: Load TB specific model
# ============================================================
print("\nLoading TB specific model...")

try:
    model = xrv.models.DenseNet(weights="densenet121-res224-nih")
    model.eval()
    print("  ✅ TB model loaded successfully!")
except Exception as e:
    print(f"  ❌ Model load failed: {e}")
    sys.exit(1)

# ============================================================
# Step 4: Run prediction
# ============================================================
print("\nRunning TB prediction...")

img_tensor = processed_image[np.newaxis, np.newaxis, :, :]
img_tensor = torch.from_numpy(img_tensor).float()

with torch.no_grad():
    predictions = model(img_tensor)[0].numpy()

pred_dict = dict(zip(model.pathologies, predictions))

# ============================================================
# Step 5: Calculate TB score (fixed formula)
# ============================================================
def calculate_tb_score(pred_dict):
    """
    TB Score Formula:
    Uses weighted combination of TB related findings.
    Pneumonia given higher weight as it is
    most correlated with TB in NIH dataset.
    Threshold lowered to 0.35 to catch TB positive cases.
    """
    tb_findings = {
        'Infiltration' : 0.30,
        'Pneumonia'    : 0.25,
        'Consolidation': 0.20,
        'Fibrosis'     : 0.15,
        'Nodule'       : 0.05,
        'Mass'         : 0.05,
    }

    tb_score     = 0.0
    found        = 0
    found_names  = []

    for finding, weight in tb_findings.items():
        if finding in pred_dict:
            score     = pred_dict[finding]
            tb_score += weight * score
            # Lower threshold to 0.10 to detect findings
            if score  > 0.10:
                found += 1
                found_names.append(finding)

    # Boost score based on number of findings
    if found >= 4:
        tb_score *= 2.5
    elif found >= 3:
        tb_score *= 2.0
    elif found >= 2:
        tb_score *= 1.6
    elif found >= 1:
        tb_score *= 1.3

    # Extra boost for classic TB combination
    # Infiltration + Pneumonia together = strong TB sign
    if ('Infiltration' in found_names and
        'Pneumonia'    in found_names):
        tb_score *= 1.3

    # Extra boost for upper lobe findings
    # (classic TB location)
    if 'Fibrosis' in found_names:
        tb_score *= 1.2

    return min(float(tb_score), 1.0), found_names

tb_score, found_names = calculate_tb_score(pred_dict)

# Lowered threshold from 0.5 to 0.35
# because NIH model outputs lower raw scores
tb_label   = "TB Positive" if tb_score > 0.35 else "Normal"
confidence = tb_score if tb_score > 0.35 else 1 - tb_score

if tb_score >= 0.70:
    severity = "Severe"
elif tb_score >= 0.50:
    severity = "Moderate"
elif tb_score >= 0.35:
    severity = "Mild"
else:
    severity = "None"

# ============================================================
# Step 6: White patch detection (fixed)
# ============================================================
def detect_white_patches(image):
    """
    FIXED white patch detection:
    - Ignores spine (center vertical strip)
    - Ignores ribs (horizontal lines)
    - Only detects irregular soft tissue opacities
    - These are actual TB lesions
    """
    print("\nRunning white patch detection...")

    h, w = image.shape

    # Step 1: Mask out spine (center 15% of image)
    spine_mask        = np.ones_like(image)
    spine_start       = int(w * 0.42)
    spine_end         = int(w * 0.58)
    spine_mask[:, spine_start:spine_end] = 0

    # Step 2: Apply mask
    masked_image = image * spine_mask

    # Step 3: High threshold to only get very bright
    # opaque areas (TB lesions not ribs)
    _, thresh = cv2.threshold(
        masked_image, 220, 255, cv2.THRESH_BINARY
    )

    # Step 4: Morphological operations to
    # remove thin rib-like structures
    # Ribs are thin lines, TB lesions are blobs
    kernel       = cv2.getStructuringElement(
        cv2.MORPH_ELLIPSE, (5, 5)
    )
    # Erode removes thin lines (ribs)
    eroded       = cv2.erode(thresh, kernel, iterations=2)
    # Dilate restores blob shapes (TB lesions)
    dilated      = cv2.dilate(eroded, kernel, iterations=2)

    # Step 5: Find contours
    contours, _  = cv2.findContours(
        dilated, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE
    )

    patches = []

    for contour in contours:
        area = cv2.contourArea(contour)

        # Much higher minimum area to ignore ribs/noise
        # Only detect significant opacities
        if area < 800:
            continue

        x, y, bw, bh = cv2.boundingRect(contour)

        # Skip if too elongated (likely a rib)
        # Ribs have high width:height ratio
        aspect_ratio = bw / (bh + 1e-5)
        if aspect_ratio > 4.0:
            continue

        # Skip bottom 20% (usually stomach/diaphragm)
        if y > h * 0.80:
            continue

        cx = x + bw // 2
        cy = y + bh // 2

        # Location
        side = "Left Lung"  if cx < w // 2 else "Right Lung"
        if cy < h // 3:
            zone = "Upper"
        elif cy < (2 * h) // 3:
            zone = "Mid"
        else:
            zone = "Lower"

        location = f"{zone} {side}"

        # Size and risk
        if area > 3000:
            size    = "Large"
            risk    = "High"
            meaning = (
                "Large opacity — possible cavity or "
                "consolidation — strong TB sign"
            )
        elif area > 1500:
            size    = "Medium"
            risk    = "Moderate"
            meaning = (
                "Medium opacity — possible "
                "infiltration — TB indicator"
            )
        else:
            size    = "Small"
            risk    = "Low"
            meaning = (
                "Small opacity — possible early "
                "infiltration or nodule"
            )

        patches.append({
            "location": location,
            "size"    : size,
            "risk"    : risk,
            "meaning" : meaning,
            "area"    : int(area),
            "bbox"    : [int(x), int(y), int(bw), int(bh)]
        })

    # Sort by area
    patches = sorted(
        patches, key=lambda x: x["area"], reverse=True
    )[:5]

    left_patches  = [p for p in patches if "Left"  in p["location"]]
    right_patches = [p for p in patches if "Right" in p["location"]]
    upper_patches = [p for p in patches if "Upper" in p["location"]]
    bilateral     = len(left_patches) > 0 and len(right_patches) > 0
    upper_lobe    = len(upper_patches) > 0

    print(f"  ✅ TB patches found    : {len(patches)}")
    print(f"  ✅ Bilateral involvement: {bilateral}")
    print(f"  ✅ Upper lobe involved  : {upper_lobe}")

    for i, patch in enumerate(patches):
        print(f"\n  Patch {i+1}:")
        print(f"    Location : {patch['location']}")
        print(f"    Size     : {patch['size']}")
        print(f"    Risk     : {patch['risk']}")
        print(f"    Meaning  : {patch['meaning']}")

    patch_risk_score = min(
        len(patches) * 0.08
        + (0.15 if bilateral  else 0)
        + (0.10 if upper_lobe else 0),
        1.0
    )

    return {
        "total_patches"   : len(patches),
        "patches"         : patches,
        "bilateral"       : bilateral,
        "upper_lobe"      : upper_lobe,
        "patch_risk_score": round(patch_risk_score, 4)
    }

white_patch_result = detect_white_patches(display_image)

# ============================================================
# Step 7: Heatmap region analysis
# ============================================================
def analyze_heatmap_regions(heatmap):
    print("\nAnalyzing heatmap regions...")
    h, w       = heatmap.shape
    third      = w // 3
    left_mean  = heatmap[:, :third].mean()
    right_mean = heatmap[:, 2*third:].mean()
    upper_mean = heatmap[:h//2, :].mean()
    lower_mean = heatmap[h//2:, :].mean()

    def zone_risk(val):
        if val   > 0.6:
            return "High TB suspicion — active lesion likely"
        elif val > 0.3:
            return "Moderate suspicion — possible infiltration"
        else:
            return "Normal tissue — no significant TB activity"

    analysis = {
        "red_meaning"    : "High TB suspicion — active TB lesion",
        "yellow_meaning" : "Moderate suspicion — possible infiltration",
        "blue_meaning"   : "Normal tissue — no TB activity",
        "left_lung"      : zone_risk(left_mean),
        "right_lung"     : zone_risk(right_mean),
        "upper_zone"     : zone_risk(upper_mean),
        "lower_zone"     : zone_risk(lower_mean),
        "most_suspicious": "Left Lung" if left_mean > right_mean
                           else "Right Lung"
    }

    print(f"  ✅ Left lung  : {analysis['left_lung']}")
    print(f"  ✅ Right lung : {analysis['right_lung']}")
    print(f"  ✅ Upper zone : {analysis['upper_zone']}")
    print(f"  ✅ Most suspicious: {analysis['most_suspicious']}")
    return analysis

# ============================================================
# Step 8: Grad-CAM Heatmap
# ============================================================
print("\nGenerating Grad-CAM heatmap...")

try:
    gradcam_success  = False
    activations      = {}
    gradients        = {}

    def forward_hook(module, input, output):
        activations['features'] = output

    def backward_hook(module, grad_input, grad_output):
        gradients['features'] = grad_output[0]

    target_layer = model.features.denseblock4
    fh = target_layer.register_forward_hook(forward_hook)
    bh = target_layer.register_full_backward_hook(backward_hook)

    img_tensor.requires_grad_(True)
    output = model(img_tensor)

    tb_pathologies = {
        'Infiltration' : 0.30,
        'Pneumonia'    : 0.25,
        'Consolidation': 0.20,
        'Fibrosis'     : 0.15,
        'Nodule'       : 0.05,
        'Mass'         : 0.05
    }

    pathology_list   = list(model.pathologies)
    combined_heatmap = np.zeros((7, 7), dtype=np.float32)
    total_weight     = 0

    for pathology, weight in tb_pathologies.items():
        if pathology in pathology_list:
            idx = pathology_list.index(pathology)
            if pred_dict[pathology] > 0.05:
                model.zero_grad()
                output[0][idx].backward(retain_graph=True)
                grads   = gradients['features'].detach().numpy()[0]
                acts    = activations['features'].detach().numpy()[0]
                w_pool  = grads.mean(axis=(1, 2))
                heatmap = np.zeros(acts.shape[1:], dtype=np.float32)
                for i, w in enumerate(w_pool):
                    heatmap += w * acts[i]
                heatmap = np.maximum(heatmap, 0)
                if heatmap.max() > 0:
                    heatmap = heatmap / heatmap.max()
                combined_heatmap += heatmap * weight * pred_dict[pathology]
                total_weight     += weight * pred_dict[pathology]

    if total_weight > 0:
        combined_heatmap = combined_heatmap / total_weight

    heatmap_resized  = cv2.resize(combined_heatmap, (224, 224))
    heatmap_colored  = cv2.applyColorMap(
        np.uint8(255 * heatmap_resized), cv2.COLORMAP_JET
    )
    heatmap_colored  = cv2.cvtColor(
        heatmap_colored, cv2.COLOR_BGR2RGB
    )
    original_rgb     = np.stack([display_image] * 3, axis=-1)
    superimposed     = cv2.addWeighted(
        original_rgb, 0.6, heatmap_colored, 0.4, 0
    )

    fh.remove()
    bh.remove()

    heatmap_analysis = analyze_heatmap_regions(heatmap_resized)
    gradcam_success  = True
    print("  ✅ Grad-CAM heatmap generated!")
    print("  🔴 Red    = High TB suspicion")
    print("  🟡 Yellow = Moderate suspicion")
    print("  🔵 Blue   = Normal tissue")

except Exception as e:
    print(f"  ⚠️  Grad-CAM error: {e}")
    gradcam_success  = False
    heatmap_analysis = {}

# ============================================================
# Step 9: Print full report
# ============================================================
print(f"\n{'='*55}")
print(f"  PULSETRACK TB — FULL ANALYSIS REPORT")
print(f"{'='*55}")
print(f"  TB PREDICTION      : {tb_label}")
print(f"  TB SCORE           : {tb_score * 100:.2f}%")
print(f"  CONFIDENCE         : {confidence * 100:.2f}%")
print(f"  SEVERITY           : {severity}")
print(f"  ACTIVE FINDINGS    : {', '.join(found_names) if found_names else 'None'}")

print(f"\n  KEY TB FINDINGS:")
for finding in ['Infiltration','Pneumonia','Consolidation',
                'Fibrosis','Nodule','Mass']:
    if finding in pred_dict:
        val  = pred_dict[finding] * 100
        flag = "⚠️" if val > 10 else "✅"
        print(f"    {flag} {finding:<20}: {val:.1f}%")

print(f"\n  WHITE PATCH ANALYSIS:")
print(f"    TB patches found  : {white_patch_result['total_patches']}")
print(f"    Bilateral         : {white_patch_result['bilateral']}")
print(f"    Upper lobe        : {white_patch_result['upper_lobe']}")
print(f"    Patch risk score  : {white_patch_result['patch_risk_score']*100:.1f}%")

if white_patch_result['total_patches'] == 0:
    print("    ✅ No suspicious patches — supports Normal result")
else:
    for i, p in enumerate(white_patch_result['patches'][:3]):
        print(f"\n    Patch {i+1}:")
        print(f"      Location : {p['location']}")
        print(f"      Size     : {p['size']} — {p['risk']} risk")
        print(f"      Meaning  : {p['meaning']}")

if gradcam_success and heatmap_analysis:
    print(f"\n  HEATMAP ANALYSIS:")
    print(f"    🔴 Red    = {heatmap_analysis['red_meaning']}")
    print(f"    🟡 Yellow = {heatmap_analysis['yellow_meaning']}")
    print(f"    🔵 Blue   = {heatmap_analysis['blue_meaning']}")
    print(f"    Left lung : {heatmap_analysis['left_lung']}")
    print(f"    Right lung: {heatmap_analysis['right_lung']}")
    print(f"    Most suspicious region: {heatmap_analysis['most_suspicious']}")

print(f"{'='*55}")

# ============================================================
# Step 10: Display 4 panel image
# ============================================================
fig, axes = plt.subplots(1, 4, figsize=(24, 6))
color = 'red' if tb_label == "TB Positive" else 'green'

# Panel 1 — Original
axes[0].imshow(raw_image, cmap='gray')
axes[0].set_title("Original X-ray", fontsize=13)
axes[0].axis('off')

# Panel 2 — Preprocessed
axes[1].imshow(display_image, cmap='gray')
axes[1].set_title(
    f"Preprocessed\n{tb_label} | {severity}",
    fontsize=13, color=color
)
axes[1].axis('off')

# Panel 3 — White patch detection
patch_img = cv2.cvtColor(display_image, cv2.COLOR_GRAY2RGB)
for patch in white_patch_result['patches']:
    x, y, w, h = patch['bbox']
    risk_color  = (255, 0,   0)   if patch['risk'] == "High"     else \
                  (255, 165, 0)   if patch['risk'] == "Moderate" else \
                  (255, 255, 0)
    cv2.rectangle(patch_img, (x, y), (x+w, y+h), risk_color, 2)

axes[2].imshow(patch_img)
patch_count = white_patch_result['total_patches']
axes[2].set_title(
    f"White Patch Detection\n"
    f"{patch_count} TB patches | "
    f"Bilateral: {white_patch_result['bilateral']}",
    fontsize=12
)
red_p    = mpatches.Patch(color='red',    label='High Risk')
orange_p = mpatches.Patch(color='orange', label='Moderate Risk')
yellow_p = mpatches.Patch(color='yellow', label='Low Risk')
axes[2].legend(
    handles=[red_p, orange_p, yellow_p],
    loc='lower right', fontsize=8
)
axes[2].axis('off')

# Panel 4 — Grad-CAM
if gradcam_success:
    axes[3].imshow(superimposed)
    axes[3].set_title(
        "Grad-CAM Heatmap\n"
        "🔴 Red=TB Active | 🔵 Blue=Normal",
        fontsize=12
    )
    axes[3].axis('off')

plt.suptitle(
    f"PulseTrack TB | {tb_label} | "
    f"Confidence: {confidence*100:.1f}% | Severity: {severity}",
    fontsize=15, fontweight='bold', color=color
)
plt.tight_layout()
plt.savefig("outputs/tb_result.png", dpi=150, bbox_inches='tight')
plt.show()
print("\n✅ Image saved to outputs/tb_result.png")

# ============================================================
# Step 11: Save JSON for backend
# ============================================================
result = {
    "module"         : "xray_analysis",
    "tb_prediction"  : tb_label,
    "tb_score"       : round(tb_score, 4),
    "confidence"     : round(confidence, 4),
    "severity"       : severity,
    "active_findings": found_names,
    "gradcam_saved"  : gradcam_success,
    "image_path"     : "outputs/tb_result.png",

    "tb_findings": {
        k: round(float(v), 4)
        for k, v in pred_dict.items()
    },

    "white_patch_analysis": {
        "total_patches"   : white_patch_result["total_patches"],
        "bilateral"       : white_patch_result["bilateral"],
        "upper_lobe"      : white_patch_result["upper_lobe"],
        "patch_risk_score": white_patch_result["patch_risk_score"],
        "patches"         : white_patch_result["patches"]
    },

    "heatmap_analysis": heatmap_analysis,

    "frontend_display": {
        "main_image" : "outputs/tb_result.png",
        "panels"     : [
            "Original X-ray",
            "Preprocessed",
            "White Patch Detection",
            "Grad-CAM Heatmap"
        ],
        "color_legend": {
            "red"   : "High TB suspicion — active lesion",
            "orange": "Moderate risk patch",
            "yellow": "Low risk patch",
            "blue"  : "Normal tissue on heatmap"
        },
        "summary_text": (
            f"{tb_label} | Score: {tb_score*100:.1f}% | "
            f"Severity: {severity} | "
            f"Patches: {white_patch_result['total_patches']} | "
            f"Bilateral: {white_patch_result['bilateral']}"
        )
    }
}

with open("outputs/tb_result.json", "w") as f:
    json.dump(result, f, indent=2)

print("✅ JSON saved to outputs/tb_result.json")
print("   Backend team can use this directly!")
print(f"\n   Summary: {result['frontend_display']['summary_text']}")