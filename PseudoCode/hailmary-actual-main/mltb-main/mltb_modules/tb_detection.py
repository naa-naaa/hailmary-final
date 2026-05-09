from __future__ import annotations

import threading
import uuid
from pathlib import Path

import numpy as np

cv2 = None
torch = None
xrv = None
Image = None


_MODEL = None
_MODEL_LOCK = threading.Lock()

TB_FINDING_WEIGHTS = {
    "Infiltration": 0.30,
    "Pneumonia": 0.25,
    "Consolidation": 0.20,
    "Fibrosis": 0.15,
    "Nodule": 0.05,
    "Mass": 0.05,
}


def _ensure_dependencies() -> None:
    global cv2, torch, xrv, Image
    if cv2 is None:
        import cv2 as cv2_module
        cv2 = cv2_module
    if torch is None:
        import torch as torch_module
        torch = torch_module
    if xrv is None:
        import torchxrayvision as xrv_module
        xrv = xrv_module
    if Image is None:
        from PIL import Image as image_module
        Image = image_module


def _load_model():
    _ensure_dependencies()
    global _MODEL
    if _MODEL is None:
        with _MODEL_LOCK:
            if _MODEL is None:
                model = xrv.models.DenseNet(weights="densenet121-res224-nih")
                model.eval()
                _MODEL = model
    return _MODEL


def _load_image(image_path: str) -> np.ndarray:
    _ensure_dependencies()
    path = Path(image_path)
    if not path.exists():
        raise FileNotFoundError(f"X-ray file not found: {image_path}")
    return np.array(Image.open(path).convert("L"))


def _preprocess(image: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    _ensure_dependencies()
    resized = cv2.resize(image, (224, 224))
    clahe = cv2.createCLAHE(clipLimit=2.0, tileGridSize=(8, 8))
    enhanced = clahe.apply(resized)
    blurred = cv2.GaussianBlur(enhanced, (3, 3), 0)
    normalized = blurred.astype(np.float32)
    normalized = (normalized / 255.0) * 2048 - 1024
    return normalized, resized


def _calculate_tb_score(predictions: dict[str, float]) -> tuple[float, list[str]]:
    score = 0.0
    found_names: list[str] = []
    for finding, weight in TB_FINDING_WEIGHTS.items():
        finding_score = float(predictions.get(finding, 0.0))
        score += weight * finding_score
        if finding_score > 0.10:
            found_names.append(finding)

    found = len(found_names)
    if found >= 4:
        score *= 2.5
    elif found >= 3:
        score *= 2.0
    elif found >= 2:
        score *= 1.6
    elif found >= 1:
        score *= 1.3

    if "Infiltration" in found_names and "Pneumonia" in found_names:
        score *= 1.3
    if "Fibrosis" in found_names:
        score *= 1.2

    return min(float(score), 1.0), found_names


def _severity(tb_score: float) -> str:
    if tb_score >= 0.70:
        return "Severe"
    if tb_score >= 0.50:
        return "Moderate"
    if tb_score >= 0.35:
        return "Mild"
    return "None"


def _white_patch_analysis(image: np.ndarray) -> dict:
    h, w = image.shape
    gray = image
    blur = cv2.GaussianBlur(gray, (5, 5), 0)

    thresh = cv2.adaptiveThreshold(
        blur, 255,
        cv2.ADAPTIVE_THRESH_GAUSSIAN_C,
        cv2.THRESH_BINARY_INV,
        11, 2
    )

    kernel = np.ones((3, 3), np.uint8)
    morph = cv2.morphologyEx(thresh, cv2.MORPH_CLOSE, kernel)

    spine_mask = np.ones_like(morph)
    spine_mask[:, int(w * 0.42):int(w * 0.58)] = 0
    masked = morph * spine_mask

    contours, _ = cv2.findContours(masked, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)

    valid = [c for c in contours if cv2.contourArea(c) > 500]
    opacity = (sum(cv2.contourArea(c) for c in valid) / image.size)
    
    print(f"[DEBUG] Contour count: {len(contours)}, Valid: {len(valid)}")
    print(f"[DEBUG] Opacity percentage: {opacity:.2f}%")

    patches = []
    for contour in valid:
        area = cv2.contourArea(contour)
        x, y, bw, bh = cv2.boundingRect(contour)
        if bw / (bh + 1e-5) > 4.0 or y > h * 0.80:
            continue
        side = "Left Lung" if x + bw // 2 < w // 2 else "Right Lung"
        cy = y + bh // 2
        zone = "Upper" if cy < h // 3 else "Mid" if cy < (2 * h) // 3 else "Lower"
        risk = "High" if area > 3000 else "Moderate" if area > 1500 else "Low"
        patches.append({
            "location": f"{zone} {side}",
            "risk": risk,
            "area": int(area),
            "bbox": [int(x), int(y), int(bw), int(bh)],
        })

    patches = sorted(patches, key=lambda item: item["area"], reverse=True)[:5]
    bilateral = any("Left" in p["location"] for p in patches) and any("Right" in p["location"] for p in patches)
    upper_lobe = any("Upper" in p["location"] for p in patches)
    patch_risk_score = min(len(patches) * 0.08 + (0.15 if bilateral else 0) + (0.10 if upper_lobe else 0), 1.0)
    
    return {
        "opacity_percentage": round(opacity, 2),
        "total_patches": len(patches),
        "patches": patches,
        "bilateral": bilateral,
        "upper_lobe": upper_lobe,
        "patch_risk_score": round(patch_risk_score, 4),
    }


def _generate_heatmap(model, tensor, pred_dict: dict[str, float], display_image: np.ndarray, output_dir: Path, is_tb_positive: bool = False) -> tuple[str | None, dict]:
    activations = {}
    gradients = {}

    def forward_hook(_, __, output):
        activations["features"] = output

    def backward_hook(_, __, grad_output):
        gradients["features"] = grad_output[0]

    target_layer = model.features.denseblock4
    fh = target_layer.register_forward_hook(forward_hook)
    bh = target_layer.register_full_backward_hook(backward_hook)

    try:
        tensor.requires_grad_(True)
        output = model(tensor)
        pathology_list = list(model.pathologies)
        combined = np.zeros((7, 7), dtype=np.float32)
        total_weight = 0.0

        for pathology, weight in TB_FINDING_WEIGHTS.items():
            if pathology not in pathology_list or pred_dict.get(pathology, 0.0) <= 0.05:
                continue
            idx = pathology_list.index(pathology)
            model.zero_grad()
            output[0][idx].backward(retain_graph=True)
            grads = gradients["features"].detach().cpu().numpy()[0]
            acts = activations["features"].detach().cpu().numpy()[0]
            pooled = grads.mean(axis=(1, 2))
            heatmap = np.zeros(acts.shape[1:], dtype=np.float32)
            for channel, channel_weight in enumerate(pooled):
                heatmap += channel_weight * acts[channel]
            heatmap = np.maximum(heatmap, 0)
            if heatmap.max() > 0:
                heatmap = heatmap / heatmap.max()
            weighted = weight * float(pred_dict[pathology])
            combined += heatmap * weighted
            total_weight += weighted

        if total_weight > 0:
            combined = combined / total_weight
            
        combined = np.maximum(combined, 0)
        if combined.max() > 0:
            combined /= combined.max()
            
        # Threshold to remove low-confidence noise
        combined[combined < 0.4] = 0
            
        resized = cv2.resize(combined, (224, 224))
        original_rgb = np.stack([display_image] * 3, axis=-1)
        if is_tb_positive:
            colored = cv2.applyColorMap(np.uint8(255 * resized), cv2.COLORMAP_JET)
            colored = cv2.cvtColor(colored, cv2.COLOR_BGR2RGB)
            superimposed = cv2.addWeighted(original_rgb, 0.6, colored, 0.4, 0)
        else:
            superimposed = original_rgb

        output_dir.mkdir(parents=True, exist_ok=True)
        filename = f"{uuid.uuid4().hex}_heatmap.png"
        heatmap_path = output_dir / filename
        cv2.imwrite(str(heatmap_path), cv2.cvtColor(superimposed, cv2.COLOR_RGB2BGR))

        h, w = resized.shape
        analysis = {
            "left_lung_mean": round(float(resized[:, : w // 3].mean()), 4),
            "right_lung_mean": round(float(resized[:, 2 * w // 3:].mean()), 4),
            "upper_zone_mean": round(float(resized[: h // 2, :].mean()), 4),
            "lower_zone_mean": round(float(resized[h // 2:, :].mean()), 4),
        }
        analysis["most_suspicious"] = (
            "Left Lung" if analysis["left_lung_mean"] > analysis["right_lung_mean"] else "Right Lung"
        )
        return str(heatmap_path), analysis
    finally:
        fh.remove()
        bh.remove()


def analyze_xray(image_path: str, output_dir: str = "data/outputs") -> dict:
    _ensure_dependencies()
    raw_image = _load_image(image_path)
    processed, display_image = _preprocess(raw_image)
    model = _load_model()
    tensor = torch.from_numpy(processed[np.newaxis, np.newaxis, :, :]).float()

    with torch.no_grad():
        predictions = model(tensor)[0].detach().cpu().numpy()

    pred_dict = {name: float(value) for name, value in zip(model.pathologies, predictions)}
    tb_score, active_findings = _calculate_tb_score(pred_dict)
    prediction = "TB Positive" if tb_score > 0.35 else "Normal"
    confidence = tb_score
    white_patches = _white_patch_analysis(display_image)
    heatmap_path, heatmap_analysis = _generate_heatmap(model, tensor, pred_dict, display_image, Path(output_dir), tb_score > 0.35)

    return {
        "tb_score": round(tb_score * 100, 2),
        "tb_score_raw": round(tb_score, 4),
        "prediction": prediction,
        "confidence": round(float(confidence), 4),
        "severity": _severity(tb_score),
        "active_findings": active_findings,
        "heatmap_path": heatmap_path,
        "white_patch_analysis": white_patches,
        "heatmap_analysis": heatmap_analysis,
        "tb_findings": {key: round(float(value), 4) for key, value in pred_dict.items()},
    }
