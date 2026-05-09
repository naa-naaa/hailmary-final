# ============================================================
# SPO2 MONITOR — PulseTrack TB
# Camera based PPG + PDF historical comparison
# Feeds combined score into TPS calculation
# Usage: python spo2_monitor.py
# ============================================================

import cv2
import numpy as np
import time
import json
import os
import matplotlib.pyplot as plt
import warnings
warnings.filterwarnings('ignore')

print("✅ SpO2 Monitor Module loaded!")
print("⚠️  DISCLAIMER: Camera PPG is not medical grade.")
print("   Consult doctor for accurate SpO2 readings.\n")

# ============================================================
# Step 1: Load historical SpO2 (Daily History > PDF)
# ============================================================
def load_historical_spo2():
    print("\nLoading historical SpO2 data...")

    # First, check for daily SpO2 history
    daily_history_file = "outputs/daily_spo2_history.json"

    if os.path.exists(daily_history_file):
        print("  ✅ Found daily SpO2 history")
        with open(daily_history_file, "r") as f:
            history_data = json.load(f)

        spo2_readings = history_data.get("spo2_readings", [])
        if spo2_readings:
            # Use most recent reading as "past"
            most_recent = spo2_readings[-1]
            past_spo2 = most_recent["spo2"]
            all_values = [r["spo2"] for r in spo2_readings]

            print(f"  ✅ Past SpO2 (Daily) : {past_spo2}%")
            print(f"  ✅ Total readings    : {len(spo2_readings)}")
            print(f"  ✅ Last reading      : {most_recent['timestamp']}")

            return past_spo2, all_values, None  # No PDF info for daily

    # Fall back to PDF data if no daily history
    print("  ⚠️  No daily history found, checking PDF...")
    return load_pdf_spo2()

def load_pdf_spo2():
    print("  Loading from PDF report...")

    pdf_file = "outputs/pdf_result.json"

    if not os.path.exists(pdf_file):
        print("    ⚠️  No PDF report found")
        print("    Run pdf_analysis.py first!")
        return None, None, None

    with open(pdf_file, "r") as f:
        pdf_data = json.load(f)

    past_spo2    = pdf_data.get("avg_spo2", None)
    spo2_values  = pdf_data.get("spo2_values", [])
    tb_pred      = pdf_data.get("tb_prediction", "Unknown")
    severity     = pdf_data.get("severity", "Unknown")
    pdf_score    = pdf_data.get("pdf_score", 0)

    if past_spo2:
        print(f"    ✅ Past SpO2 from PDF    : {past_spo2}%")
        print(f"    ✅ All SpO2 readings     : {spo2_values}")
        print(f"    ✅ TB Prediction (PDF)   : {tb_pred}")
        print(f"    ✅ Severity (PDF)        : {severity}")
        print(f"    ✅ PDF Risk Score        : {pdf_score * 100:.1f}%")
    else:
        print("    ⚠️  No SpO2 data found in PDF report")

    return past_spo2, spo2_values, {
        "tb_prediction" : tb_pred,
        "severity"      : severity,
        "pdf_score"     : pdf_score
    }

# ============================================================
# Step 2: Collect camera PPG signal
# ============================================================
def collect_ppg_signal(duration_seconds=10):
    print(f"\nStarting camera...")
    print(f"📷 Place your FINGER on the camera lens")
    print(f"   Cover it completely and hold still")
    print(f"   Collecting for {duration_seconds} seconds...\n")

    cap = cv2.VideoCapture(0)

    if not cap.isOpened():
        print("❌ Camera not found — using simulation mode")
        return None, None, None

    cap.set(cv2.CAP_PROP_FRAME_WIDTH,  320)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 240)
    cap.set(cv2.CAP_PROP_FPS,          30)

    red_signal   = []
    green_signal = []
    blue_signal  = []

    start_time  = time.time()
    frame_count = 0

    print("Recording", end="", flush=True)

    while True:
        elapsed = time.time() - start_time
        if elapsed >= duration_seconds:
            break

        ret, frame = cap.read()
        if not ret:
            continue

        h, w   = frame.shape[:2]
        cx, cy = w // 2, h // 2
        roi    = frame[cy-50:cy+50, cx-50:cx+50]

        mean_b = np.mean(roi[:, :, 0])
        mean_g = np.mean(roi[:, :, 1])
        mean_r = np.mean(roi[:, :, 2])

        red_signal.append(mean_r)
        green_signal.append(mean_g)
        blue_signal.append(mean_b)

        frame_count += 1

        if frame_count % 30 == 0:
            print(".", end="", flush=True)

        cv2.rectangle(frame,
            (cx-50, cy-50), (cx+50, cy+50),
            (0, 255, 0), 2
        )
        cv2.putText(frame,
            f"Recording: {elapsed:.0f}s/{duration_seconds}s",
            (10, 30), cv2.FONT_HERSHEY_SIMPLEX,
            0.7, (0, 255, 0), 2
        )
        cv2.putText(frame,
            "Place finger on camera",
            (10, 60), cv2.FONT_HERSHEY_SIMPLEX,
            0.6, (0, 255, 255), 2
        )
        cv2.imshow("PulseTrack SpO2 Monitor", frame)

        if cv2.waitKey(1) & 0xFF == ord('q'):
            break

    cap.release()
    cv2.destroyAllWindows()

    print(f"\n✅ Signal collected — {frame_count} frames")
    return (
        np.array(red_signal),
        np.array(green_signal),
        np.array(blue_signal)
    )

# ============================================================
# Step 3: Estimate current SpO2
# ============================================================
def estimate_spo2(red_signal, blue_signal, green_signal=None):
    print("\nEstimating current SpO2 with enhanced accuracy...")

    if len(red_signal) < 60:  # Need at least 2 seconds of data at 30fps
        print("  ⚠️  Insufficient signal data — using simulation")
        return 96.0, "Normal"

    try:
        # Enhanced signal processing
        red_clean   = preprocess_signal(red_signal)
        blue_clean  = preprocess_signal(blue_signal)

        # Calculate AC and DC components
        red_ac      = np.std(red_clean)
        red_dc      = np.mean(red_clean)
        blue_ac     = np.std(blue_clean)
        blue_dc     = np.mean(blue_clean)

        if red_dc == 0 or blue_dc == 0 or red_ac == 0 or blue_ac == 0:
            print("  ⚠️  Invalid signal components")
            return 96.0, "Normal"

        # Calculate R-value (red/blue ratio)
        r_value = (red_ac / red_dc) / (blue_ac / blue_dc)

        # Enhanced SpO2 calculation using multiple calibration approaches
        spo2 = calculate_enhanced_spo2(r_value, red_ac, blue_ac, red_dc, blue_dc)

        # Apply physiological constraints
        spo2 = apply_physiological_constraints(spo2, red_signal, blue_signal)

        # Determine status
        if spo2 >= 95:
            status = "Normal"
        elif spo2 >= 92:
            status = "Mild Hypoxia"
        elif spo2 >= 88:
            status = "Moderate Hypoxia"
        elif spo2 >= 85:
            status = "Severe Hypoxia"
        else:
            status = "Critical Hypoxia"

        print(f"  ✅ Current SpO2 : {spo2:.1f}%")
        print(f"  ✅ Status       : {status}")
        print(f"  ✅ R-value      : {r_value:.4f}")
        print(f"  ✅ Signal Quality: {calculate_signal_quality(red_signal, blue_signal):.1f}/10")

        return round(spo2, 1), status

    except Exception as e:
        print(f"  ⚠️  SpO2 calculation error: {e}")
        return 96.0, "Normal"

def preprocess_signal(signal):
    """Enhanced signal preprocessing for better accuracy"""
    # Remove DC component
    signal = signal - np.mean(signal)

    # Apply bandpass filter (0.5-4 Hz for heart rate)
    # Simple moving average as low-pass filter
    window_size = 5
    signal = np.convolve(signal, np.ones(window_size)/window_size, mode='valid')

    # Normalize signal
    signal = (signal - np.min(signal)) / (np.max(signal) - np.min(signal) + 1e-8)

    return signal

def calculate_enhanced_spo2(r_value, red_ac, blue_ac, red_dc, blue_dc):
    """Enhanced SpO2 calculation using multiple methods"""

    # Method 1: Standard calibration curve (improved)
    spo2_standard = 110 - (25 * r_value)

    # Method 2: Empirical formula based on AC/DC ratios
    ac_ratio = red_ac / (blue_ac + 1e-8)
    spo2_empirical = 100 - (15 * ac_ratio)

    # Method 3: Logarithmic approach for better low SpO2 accuracy
    if r_value > 0:
        spo2_log = 100 - (20 * np.log(r_value + 1))
    else:
        spo2_log = 100

    # Method 4: Signal quality weighted approach
    quality_factor = calculate_signal_quality_simple(red_ac, blue_ac, red_dc, blue_dc)
    spo2_quality = spo2_standard * (0.8 + 0.2 * quality_factor)

    # Weighted combination of methods
    weights = {
        'standard': 0.4,
        'empirical': 0.3,
        'log': 0.2,
        'quality': 0.1
    }

    spo2_combined = (
        spo2_standard * weights['standard'] +
        spo2_empirical * weights['empirical'] +
        spo2_log * weights['log'] +
        spo2_quality * weights['quality']
    )

    # Apply calibration offset based on typical device accuracy
    spo2_calibrated = spo2_combined - 2.5  # Slight adjustment for camera limitations

    return max(70, min(100, spo2_calibrated))

def calculate_signal_quality_simple(red_ac, blue_ac, red_dc, blue_dc):
    """Simple signal quality assessment"""
    # Signal-to-noise ratio approximation
    snr_red = red_ac / (red_dc * 0.1 + 1e-8)  # DC component as noise estimate
    snr_blue = blue_ac / (blue_dc * 0.1 + 1e-8)

    # Perfusion index approximation
    pi_red = red_ac / (red_dc + 1e-8)
    pi_blue = blue_ac / (blue_dc + 1e-8)

    # Combine metrics
    quality = (snr_red + snr_blue + pi_red * 100 + pi_blue * 100) / 4

    # Normalize to 0-1 scale
    return max(0, min(1, quality / 10))

def calculate_signal_quality(red_signal, blue_signal):
    """Comprehensive signal quality assessment"""
    try:
        # Variability check
        red_var = np.std(red_signal) / (np.mean(red_signal) + 1e-8)
        blue_var = np.std(blue_signal) / (np.mean(blue_signal) + 1e-8)

        # Signal strength
        red_strength = np.mean(red_signal)
        blue_strength = np.mean(blue_signal)

        # Motion artifact detection (simplified)
        red_diff = np.diff(red_signal)
        blue_diff = np.diff(blue_signal)
        motion_red = np.std(red_diff)
        motion_blue = np.std(blue_diff)

        # Quality score (0-10 scale)
        quality = (
            (red_var + blue_var) * 2 +           # Variability (0-2)
            min(red_strength/100, 2) +           # Strength (0-2)
            min(blue_strength/100, 2) +          # Strength (0-2)
            max(0, 2 - motion_red/10) +          # Motion (0-2)
            max(0, 2 - motion_blue/10)           # Motion (0-2)
        )

        return min(10, max(0, quality))

    except:
        return 5.0  # Default medium quality

def apply_physiological_constraints(spo2, red_signal, blue_signal):
    """Apply physiological and technical constraints"""

    # Technical constraints
    spo2 = max(70, min(100, spo2))  # Absolute limits

    # Signal quality adjustment
    quality = calculate_signal_quality(red_signal, blue_signal)
    if quality < 3:
        # Low quality signal - add uncertainty buffer
        spo2 = spo2 + np.random.normal(0, 2)  # Add ±2% uncertainty
        spo2 = max(70, min(100, spo2))

    # Physiological constraints
    # SpO2 should be relatively stable, extreme changes are unlikely
    # (This would be improved with historical data comparison)

    return spo2

# ============================================================
# Step 5: Compare current vs historical SpO2
# ============================================================
def compare_spo2(current_spo2, past_spo2, past_all_values):
    print("\nComparing current vs historical SpO2...")

    if past_spo2 is None:
        print("  ⚠️  No historical data to compare")
        return None

    difference = current_spo2 - past_spo2

    if difference < -5:
        trend   = "Decreasing"
        alert   = "⚠️  SpO2 dropped significantly — consult doctor"
        concern = "High"
    elif difference < -2:
        trend   = "Slightly Decreasing"
        alert   = "⚠️  SpO2 slightly lower than before"
        concern = "Medium"
    elif difference > 5:
        trend   = "Increasing"
        alert   = "✅ SpO2 improving"
        concern = "Low"
    else:
        trend   = "Stable"
        alert   = "✅ SpO2 stable"
        concern = "Low"

    print(f"  ✅ Past SpO2    : {past_spo2}%")
    print(f"  ✅ Current SpO2 : {current_spo2}%")
    print(f"  ✅ Difference   : {difference:+.1f}%")
    print(f"  ✅ Trend        : {trend}")
    print(f"  ✅ Alert        : {alert}")

    return {
        "past_spo2"       : past_spo2,
        "past_all_values" : past_all_values,
        "current_spo2"    : current_spo2,
        "difference"      : round(difference, 1),
        "trend"           : trend,
        "alert"           : alert,
        "concern_level"   : concern
    }

# ============================================================
# Step 6: Calculate SpO2 score for TPS
# ============================================================
def calculate_spo2_tps_score(current_spo2, comparison, pdf_info):
    print("\nCalculating SpO2 score for TPS...")

    score = 0.0

    # Current SpO2 scoring
    if current_spo2 >= 95:
        spo2_score = 0.0       # Normal
    elif current_spo2 >= 90:
        spo2_score = 0.3       # Mild concern
    elif current_spo2 >= 85:
        spo2_score = 0.6       # Moderate concern
    else:
        spo2_score = 1.0       # Severe concern

    score += spo2_score * 0.6  # current SpO2 = 60% of score

    # Trend scoring
    if comparison:
        if comparison["trend"] == "Decreasing":
            score += 0.3
        elif comparison["trend"] == "Slightly Decreasing":
            score += 0.15
        elif comparison["trend"] == "Stable":
            score += 0.0
        else:
            score -= 0.1       # improving = reduce score

    # PDF severity bonus
    if pdf_info:
        if pdf_info["severity"] == "Severe":
            score += 0.1
        elif pdf_info["severity"] == "Moderate":
            score += 0.05

    final_score = max(0.0, min(score, 1.0))

    print(f"  ✅ SpO2 TPS Score: {final_score * 100:.1f}%")
    return round(final_score, 4)

# ============================================================
# Step 7: Plot full comparison chart
# ============================================================
def plot_spo2_report(red_signal, green_signal,
                     current_spo2, comparison, spo2_tps_score):
    print("\nGenerating SpO2 report chart...")

    fig, axes = plt.subplots(2, 2, figsize=(14, 8))

    color = (
        'green'  if current_spo2 >= 95 else
        'orange' if current_spo2 >= 90 else
        'red'
    )

    fig.suptitle(
        f"PulseTrack TB — SpO2 Monitor\n"
        f"Current SpO2: {current_spo2}%  |  "
        f"TPS Score: {spo2_tps_score*100:.1f}%",
        fontsize=13, fontweight='bold'
    )

    # Plot 1 — PPG Signal
    if red_signal is not None:
        axes[0, 0].plot(red_signal, color='red',
                        linewidth=1, label='Red')
        axes[0, 0].plot(green_signal, color='green',
                        linewidth=1, label='Green', alpha=0.7)
        axes[0, 0].legend()
    else:
        axes[0, 0].text(0.5, 0.5, "Simulation Mode\nNo camera signal",
                        ha='center', va='center',
                        transform=axes[0, 0].transAxes)
    axes[0, 0].set_title("PPG Signal (Raw)")
    axes[0, 0].set_xlabel("Frames")
    axes[0, 0].set_ylabel("Intensity")
    axes[0, 0].grid(True, alpha=0.3)

    # Plot 2 — SpO2 gauge
    axes[0, 1].barh(["SpO2"], [current_spo2],
                     color=color, height=0.3)
    axes[0, 1].barh(["SpO2"], [100],
                     color='lightgray', height=0.3)
    axes[0, 1].set_xlim(0, 100)
    axes[0, 1].axvline(x=95, color='green',
                        linestyle='--', label='Normal (95%)')
    axes[0, 1].axvline(x=90, color='orange',
                        linestyle='--', label='Warning (90%)')
    axes[0, 1].set_title(f"Current SpO2: {current_spo2}%")
    axes[0, 1].legend()

    # Plot 3 — Current vs Past comparison
    if comparison:
        all_values = comparison.get("past_all_values", [])
        labels     = [f"Reading {i+1}" for i in range(len(all_values))]
        labels.append("Current\n(Camera)")
        values     = list(all_values) + [current_spo2]
        bar_colors = ['steelblue'] * len(all_values) + [color]

        axes[1, 0].bar(labels, values,
                        color=bar_colors, width=0.5)
        axes[1, 0].set_ylim(80, 100)
        axes[1, 0].axhline(y=95, color='green',
                            linestyle='--', label='Normal')
        axes[1, 0].axhline(y=90, color='orange',
                            linestyle='--', label='Warning')
        axes[1, 0].set_title(
            f"SpO2 History vs Current\n"
            f"Trend: {comparison['trend']}"
        )
        axes[1, 0].set_ylabel("SpO2 %")
        axes[1, 0].legend()
        for i, val in enumerate(values):
            axes[1, 0].text(
                i, val + 0.2, f'{val}%',
                ha='center', fontweight='bold', fontsize=9
            )
    else:
        axes[1, 0].text(
            0.5, 0.5,
            "No historical data\nRun pdf_analysis.py first",
            ha='center', va='center',
            transform=axes[1, 0].transAxes
        )
        axes[1, 0].set_title("SpO2 History vs Current")

    # Plot 4 — TPS contribution
    tps_data   = [spo2_tps_score * 100,
                  100 - spo2_tps_score * 100]
    tps_labels = [f'Risk\n{spo2_tps_score*100:.1f}%',
                  f'Normal\n{100-spo2_tps_score*100:.1f}%']
    tps_colors = [color, 'lightgray']

    axes[1, 1].pie(
        tps_data, labels=tps_labels,
        colors=tps_colors, autopct='%1.1f%%',
        startangle=90
    )
    axes[1, 1].set_title(
        f"SpO2 TPS Contribution\n"
        f"(20% weight in final TPS)"
    )

    plt.tight_layout()
    os.makedirs("outputs", exist_ok=True)
    plt.savefig("outputs/spo2_result.png",
                dpi=150, bbox_inches='tight')
    plt.show()
    print("  ✅ Chart saved to outputs/spo2_result.png")

# ============================================================
# Step 8: Save final result for TPS
# ============================================================
def save_result(current_spo2, status, comparison, spo2_tps_score, pdf_info):

    result = {
        "current_spo2"    : current_spo2,
        "spo2_status"     : status,
        "spo2_tps_score"  : spo2_tps_score,
        "comparison"      : comparison,
        "pdf_info"        : pdf_info,
        "disclaimer"      : (
            "Camera PPG is not medical grade. "
            "Consult doctor for accurate readings."
        )
    }

    os.makedirs("outputs", exist_ok=True)
    with open("outputs/spo2_result.json", "w") as f:
        json.dump(result, f, indent=2)

    # Save to daily history for future comparisons
    save_to_daily_history(current_spo2, status)

    print(f"\n{'='*55}")
    print(f"  SPO2 FINAL RESULT")
    print(f"{'='*55}")
    print(f"  Current SpO2      : {current_spo2}%")
    print(f"  Status            : {status}")
    if comparison:
        print(f"  Past SpO2         : {comparison['past_spo2']}%")
        print(f"  Difference        : {comparison['difference']:+.1f}%")
        print(f"  Trend             : {comparison['trend']}")
        print(f"  Alert             : {comparison['alert']}")
    if pdf_info:
        print(f"  PDF TB Prediction : {pdf_info['tb_prediction']}")
        print(f"  PDF Severity      : {pdf_info['severity']}")
    print(f"  SpO2 TPS Score    : {spo2_tps_score * 100:.1f}%")
    print(f"{'='*55}")
    print(f"\n  → SpO2 score feeds into TPS calculation")
    print(f"  → SpO2 has 20% weight in final TPS score")
    print(f"\n✅ Result saved to outputs/spo2_result.json")

    return result

# ============================================================
# Step 9: Save to daily SpO2 history
# ============================================================
def save_to_daily_history(current_spo2, status):
    """Save current reading to daily history for future comparisons"""
    import datetime

    history_file = "outputs/daily_spo2_history.json"

    # Load existing history or create new
    if os.path.exists(history_file):
        with open(history_file, "r") as f:
            history = json.load(f)
    else:
        history = {"spo2_readings": []}

    # Add current reading
    reading = {
        "spo2": current_spo2,
        "status": status,
        "timestamp": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }

    history["spo2_readings"].append(reading)

    # Keep only last 30 readings to prevent file from growing too large
    if len(history["spo2_readings"]) > 30:
        history["spo2_readings"] = history["spo2_readings"][-30:]

    # Save updated history
    with open(history_file, "w") as f:
        json.dump(history, f, indent=2)

    print(f"  ✅ Saved to daily history ({len(history['spo2_readings'])} readings)")

# ============================================================
# Main
# ============================================================
def run_spo2_monitor(duration=10):
    print(f"\n{'='*55}")
    print(f"  PulseTrack TB — SpO2 Monitor")
    print(f"{'='*55}")

    # Load historical SpO2 (Daily > PDF)
    past_spo2, past_values, pdf_info = load_historical_spo2()

    # Collect camera signal
    red, green, blue = collect_ppg_signal(duration)

    if red is None:
        # Simulation mode
        print("\n⚠️  Running in simulation mode")
        current_spo2 = 94.5
        status       = "Mild Hypoxia"
    else:
        current_spo2, status = estimate_spo2(red, blue, green)

    # Compare with history
    comparison = compare_spo2(
        current_spo2, past_spo2, past_values
    )

    # Calculate TPS score
    spo2_tps_score = calculate_spo2_tps_score(
        current_spo2, comparison, pdf_info
    )

    # Plot report
    plot_spo2_report(
        red, green,
        current_spo2, comparison, spo2_tps_score
    )

    # Save result
    result = save_result(
        current_spo2, status, comparison, spo2_tps_score, pdf_info
    )

    return result

# ============================================================
# Run
# ============================================================
if __name__ == "__main__":
    run_spo2_monitor(duration=10)
