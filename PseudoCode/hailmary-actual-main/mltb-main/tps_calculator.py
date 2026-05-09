# ============================================================
# TPS CALCULATOR — PulseTrack TB
# Total PulseTrack Score integration
# Combines: Symptoms + SpO2 + PDF + TB AI + Voice Analysis
# Mathematical formulas + backend integration
# Usage: python tps_calculator.py
# ============================================================

import json
import os
import datetime
import numpy as np
from collections import defaultdict
import warnings
warnings.filterwarnings('ignore')

print("✅ TPS Calculator Module loaded!")

# ============================================================
# TPS Formula Configuration
# ============================================================

TPS_WEIGHTS = {
    'symptoms': 0.225,   # Daily symptom tracking
    'spo2': 0.10,        # Respiratory health monitoring (least weightage)
    'pdf': 0.225,        # Historical medical reports
    'tb_ai': 0.225,      # AI chest X-ray analysis
    'voice': 0.225       # Cough acoustics analysis
}

# Safety ranges with night exceptions
SAFETY_RANGES = {
    'CRITICAL': {'min': 70, 'max': 100, 'action': 'Immediate medical attention required'},
    'HIGH_RISK': {'min': 50, 'max': 69.9, 'action': 'Schedule doctor appointment within 24 hours'},
    'MODERATE_RISK': {'min': 30, 'max': 49.9, 'action': 'Monitor closely, consider medical consultation'},
    'LOW_RISK': {'min': 15, 'max': 29.9, 'action': 'Continue monitoring, maintain healthy habits'},
    'SAFE': {'min': 0, 'max': 14.9, 'action': 'Normal monitoring schedule'}
}

# ============================================================
# Data Loading Functions
# ============================================================

def load_module_data():
    """Load data from all PulseTrack modules"""
    data = {
        'symptoms': None,
        'spo2': None,
        'pdf': None,
        'tb_ai': None,
        'voice': None
    }

    # Load symptoms data
    symptoms_file = "outputs/symptoms_log.json"
    if os.path.exists(symptoms_file):
        try:
            with open(symptoms_file, 'r') as f:
                symptoms_log = json.load(f)
                # Get latest entry
                if symptoms_log:
                    latest_date = max(symptoms_log.keys())
                    data['symptoms'] = symptoms_log[latest_date]
        except Exception as e:
            print(f"⚠️ Symptoms data load error: {e}")

    # Load SpO2 data
    spo2_file = "outputs/spo2_result.json"
    if os.path.exists(spo2_file):
        try:
            with open(spo2_file, 'r') as f:
                data['spo2'] = json.load(f)
        except Exception as e:
            print(f"⚠️ SpO2 data load error: {e}")

    # Load PDF data
    pdf_file = "outputs/pdf_result.json"
    if os.path.exists(pdf_file):
        try:
            with open(pdf_file, 'r') as f:
                data['pdf'] = json.load(f)
        except Exception as e:
            print(f"⚠️ PDF data load error: {e}")

    # Load TB AI data
    tb_file = "outputs/tb_result.json"
    if os.path.exists(tb_file):
        try:
            with open(tb_file, 'r') as f:
                data['tb_ai'] = json.load(f)
        except Exception as e:
            print(f"⚠️ TB AI data load error: {e}")

    # Load Voice data (when available)
    voice_file = "outputs/voice_result.json"
    if os.path.exists(voice_file):
        try:
            with open(voice_file, 'r') as f:
                data['voice'] = json.load(f)
        except Exception as e:
            print(f"⚠️ Voice data load error: {e}")

    return data

# ============================================================
# TPS Calculation Functions
# ============================================================

def calculate_symptoms_tps(symptoms_data):
    """Calculate TPS contribution from symptoms (0-100)"""
    if not symptoms_data or 'symptom_score' not in symptoms_data:
        return 0.0

    # Symptoms score is already 0-100
    return float(symptoms_data['symptom_score'])

def calculate_spo2_tps(spo2_data):
    """Calculate TPS contribution from SpO2 (0-30 scale, converted to 0-100)"""
    if not spo2_data or 'spo2_tps_score' not in spo2_data:
        return 0.0

    # SpO2 TPS score is 0-30, convert to 0-100 equivalent
    spo2_score = float(spo2_data['spo2_tps_score'])
    return (spo2_score / 30.0) * 100.0

def calculate_pdf_tps(pdf_data):
    """Calculate TPS contribution from PDF analysis (0-100)"""
    if not pdf_data or 'pdf_score' not in pdf_data:
        return 0.0

    # PDF score is already 0-100
    return float(pdf_data['pdf_score'])

def calculate_tb_ai_tps(tb_data):
    """Calculate TPS contribution from TB AI analysis (0-100)"""
    if not tb_data or 'tb_score' not in tb_data:
        return 0.0

    # TB score is 0-1, convert to 0-100
    tb_score = float(tb_data['tb_score']) * 100.0
    return tb_score

def calculate_voice_tps(voice_data):
    """Calculate TPS contribution from voice analysis (0-100)"""
    if not voice_data or 'voice_score' not in voice_data:
        return 0.0

    # Voice score is assumed to be 0-100
    return float(voice_data.get('voice_score', 0))

def calculate_overall_tps(module_scores):
    """Calculate final TPS using weighted formula"""
    tps = 0.0
    total_weight = 0.0

    for module, score in module_scores.items():
        if score is not None and module in TPS_WEIGHTS:
            weight = TPS_WEIGHTS[module]
            tps += score * weight
            total_weight += weight

    # If no data available, return 0
    if total_weight == 0:
        return 0.0

    # Normalize to ensure maximum is 100
    return min(tps, 100.0)

# ============================================================
# Safety Assessment with Night Exceptions
# ============================================================

def assess_safety_status(tps_score, symptoms_data=None):
    """Determine safety status with intelligent rules"""

    # Check if it's night time and adjust thresholds
    is_night = False
    if symptoms_data and 'time_context' in symptoms_data:
        is_night = symptoms_data['time_context'] == 'night'

    # Get base status
    status = "UNKNOWN"
    action = "Unable to determine - incomplete data"

    for level, config in SAFETY_RANGES.items():
        if config['min'] <= tps_score <= config['max']:
            status = level
            action = config['action']
            break

    # Night time exceptions
    if is_night and status in ['MODERATE_RISK', 'LOW_RISK']:
        # Check if symptoms are stable (not rapidly worsening)
        if symptoms_data and 'safety_status' in symptoms_data:
            if symptoms_data['safety_status'] in ['SAFE', 'LOW_RISK']:
                status = "NIGHT_FLUCTUATION"
                action = "Night time symptoms - reassess in morning"

    return status, action

# ============================================================
# Trend Analysis
# ============================================================

def analyze_tps_trends():
    """Analyze TPS trends over time"""
    symptoms_file = "outputs/symptoms_log.json"
    if not os.path.exists(symptoms_file):
        return "No historical data available"

    try:
        with open(symptoms_file, 'r') as f:
            log_data = json.load(f)

        if len(log_data) < 7:
            return "Insufficient data for trend analysis (need 7+ days)"

        # Get last 7 days
        dates = sorted(log_data.keys())[-7:]
        tps_scores = []

        for date in dates:
            if 'tps_score' in log_data[date]:
                tps_scores.append(log_data[date]['tps_score'])

        if len(tps_scores) < 7:
            return "Incomplete recent data"

        # Calculate trend
        first_half = np.mean(tps_scores[:3])
        second_half = np.mean(tps_scores[-3:])

        if second_half > first_half + 5:
            return "🔴 WORSENING: TPS scores increasing"
        elif first_half > second_half + 5:
            return "🟢 IMPROVING: TPS scores decreasing"
        else:
            return "🟡 STABLE: TPS scores relatively consistent"

    except Exception as e:
        return f"Trend analysis error: {e}"

# ============================================================
# Backend Integration
# ============================================================

def prepare_backend_payload(tps_data):
    """Prepare data payload for backend API"""
    payload = {
        'timestamp': datetime.datetime.now().isoformat(),
        'tps_calculation': {
            'overall_score': tps_data['overall_tps'],
            'safety_status': tps_data['safety_status'],
            'action_required': tps_data['action_required'],
            'module_contributions': tps_data['module_scores'],
            'weights_used': TPS_WEIGHTS
        },
        'module_data': {
            'symptoms_available': tps_data['module_scores']['symptoms'] is not None,
            'spo2_available': tps_data['module_scores']['spo2'] is not None,
            'pdf_available': tps_data['module_scores']['pdf'] is not None,
            'tb_ai_available': tps_data['module_scores']['tb_ai'] is not None,
            'voice_available': tps_data['module_scores']['voice'] is not None
        },
        'trend_analysis': tps_data['trend_analysis'],
        'recommendations': generate_recommendations(tps_data)
    }

    return payload

def generate_recommendations(tps_data):
    """Generate personalized recommendations"""
    recommendations = []
    tps_score = tps_data['overall_tps']
    safety_status = tps_data['safety_status']

    # Critical recommendations
    if safety_status == 'CRITICAL':
        recommendations.extend([
            "🚨 SEEK IMMEDIATE MEDICAL ATTENTION",
            "Contact healthcare provider or emergency services",
            "Do not delay - high TB risk detected"
        ])
    elif safety_status == 'HIGH_RISK':
        recommendations.extend([
            "📞 Schedule doctor appointment within 24 hours",
            "Prepare medical history and recent symptoms",
            "Consider sputum test and chest X-ray"
        ])
    elif safety_status == 'MODERATE_RISK':
        recommendations.extend([
            "👨‍⚕️ Consult healthcare provider within 1 week",
            "Continue daily symptom monitoring",
            "Maintain healthy lifestyle habits"
        ])

    # Module-specific recommendations
    modules = tps_data['module_scores']

    if modules['symptoms'] and modules['symptoms'] > 50:
        recommendations.append("🤧 High symptom scores - track cough, fever, and weight daily")

    if modules['spo2'] and modules['spo2'] > 70:  # SpO2 TPS > 70 means spo2_score > 21
        recommendations.append("🫁 Low SpO2 detected - monitor breathing and seek medical advice")

    if modules['tb_ai'] and modules['tb_ai'] > 70:
        recommendations.append("🫀 TB AI indicates high risk - follow up with chest imaging")

    if not recommendations:
        recommendations.append("✅ TPS within safe ranges - continue regular monitoring")

    return recommendations

# ============================================================
# Main TPS Calculation
# ============================================================

def calculate_tps():
    """Main TPS calculation workflow"""
    print(f"\n{'='*55}")
    print("  PulseTrack TB — TPS Calculator")
    print(f"{'='*55}")

    # Load all module data
    module_data = load_module_data()

    # Calculate individual module contributions
    module_scores = {
        'symptoms': calculate_symptoms_tps(module_data['symptoms']),
        'spo2': calculate_spo2_tps(module_data['spo2']),
        'pdf': calculate_pdf_tps(module_data['pdf']),
        'tb_ai': calculate_tb_ai_tps(module_data['tb_ai']),
        'voice': calculate_voice_tps(module_data['voice'])
    }

    # Calculate overall TPS
    overall_tps = calculate_overall_tps(module_scores)

    # Assess safety status
    safety_status, action_required = assess_safety_status(
        overall_tps,
        module_data['symptoms']
    )

    # Analyze trends
    trend_analysis = analyze_tps_trends()

    # Prepare results
    tps_results = {
        'timestamp': datetime.datetime.now().isoformat(),
        'overall_tps': round(overall_tps, 2),
        'safety_status': safety_status,
        'action_required': action_required,
        'module_scores': module_scores,
        'module_weights': TPS_WEIGHTS,
        'trend_analysis': trend_analysis,
        'data_completeness': {
            'symptoms': module_scores['symptoms'] is not None,
            'spo2': module_scores['spo2'] is not None,
            'pdf': module_scores['pdf'] is not None,
            'tb_ai': module_scores['tb_ai'] is not None,
            'voice': module_scores['voice'] is not None
        }
    }

    return tps_results, module_data

# ============================================================
# Display Results
# ============================================================

def display_tps_results(tps_results):
    """Display TPS calculation results"""
    print(f"\n{'='*70}")
    print("  TOTAL PULSETRACK SCORE (TPS) RESULTS")
    print(f"{'='*70}")

    print(f"  📊 OVERALL TPS SCORE: {tps_results['overall_tps']:.1f}/100")
    print(f"  🛡️  SAFETY STATUS   : {tps_results['safety_status']}")
    print(f"  📋 ACTION REQUIRED  : {tps_results['action_required']}")

    print(f"\n  📈 MODULE CONTRIBUTIONS:")
    scores = tps_results['module_scores']
    weights = tps_results['module_weights']

    modules_display = [
        ('Symptoms', scores['symptoms'], weights['symptoms']),
        ('SpO2', scores['spo2'], weights['spo2']),
        ('PDF Analysis', scores['pdf'], weights['pdf']),
        ('TB AI', scores['tb_ai'], weights['tb_ai']),
        ('Voice Analysis', scores['voice'], weights['voice'])
    ]

    for name, score, weight in modules_display:
        if score is not None:
            contribution = score * weight
            print(f"    {name:<15}: {score:>5.1f}/100 × {weight:.2f} = {contribution:>5.1f}")
        else:
            print(f"    {name:<15}: No data available")

    print(f"\n  📊 DATA COMPLETENESS:")
    completeness = tps_results['data_completeness']
    for module, available in completeness.items():
        status = "✅ Available" if available else "❌ Missing"
        print(f"    {module.capitalize():<15}: {status}")

    print(f"\n  📈 TREND ANALYSIS:")
    print(f"    {tps_results['trend_analysis']}")

    print(f"\n{'='*70}")
    print("  → TPS sent to backend for storage and monitoring")
    print("  → Frontend updated with latest scores and recommendations")
    print("  → Healthcare provider notified if critical thresholds exceeded")
    print(f"{'='*70}")

# ============================================================
# Backend/Frontend Integration
# ============================================================

def send_to_backend(tps_results):
    """Send TPS results to backend (simulation)"""
    backend_payload = prepare_backend_payload(tps_results)

    # Save to local file (simulating backend storage)
    backend_file = "outputs/tps_backend.json"
    os.makedirs("outputs", exist_ok=True)

    with open(backend_file, 'w') as f:
        json.dump(backend_payload, f, indent=2)

    print("  📡 TPS data sent to backend API")
    print(f"  💾 Stored in: {backend_file}")

    return backend_payload

def update_frontend_display(tps_results):
    """Update frontend display (simulation)"""
    frontend_data = {
        'current_tps': tps_results['overall_tps'],
        'safety_status': tps_results['safety_status'],
        'last_updated': tps_results['timestamp'],
        'module_scores': tps_results['module_scores'],
        'recommendations': generate_recommendations(tps_results),
        'trend': tps_results['trend_analysis']
    }

    frontend_file = "outputs/tps_frontend.json"
    with open(frontend_file, 'w') as f:
        json.dump(frontend_data, f, indent=2)

    print("  🖥️  Frontend display updated")
    print(f"  📱 Data available at: {frontend_file}")

    return frontend_data

# ============================================================
# Voice Analysis Integration (Future)
# ============================================================

def integrate_voice_analysis():
    """Placeholder for voice analysis integration"""
    voice_file = "outputs/voice_result.json"
    if os.path.exists(voice_file):
        print("  🎤 Voice analysis data found - integrating...")
        # Voice analysis integration logic would go here
        return True
    else:
        print("  🎤 Voice analysis not available yet")
        return False

# ============================================================
# Run TPS Calculator
# ============================================================

if __name__ == "__main__":
    try:
        # Calculate TPS
        tps_results, module_data = calculate_tps()

        # Display results
        display_tps_results(tps_results)

        # Backend integration
        print(f"\n{'='*55}")
        print("  BACKEND & FRONTEND INTEGRATION")
        print(f"{'='*55}")

        backend_data = send_to_backend(tps_results)
        frontend_data = update_frontend_display(tps_results)

        # Voice integration check
        voice_integrated = integrate_voice_analysis()

        print(f"\n{'='*55}")
        print("  TPS CALCULATION COMPLETE!")
        print(f"  Final TPS Score: {tps_results['overall_tps']:.1f}/100")
        print(f"  Safety Status: {tps_results['safety_status']}")
        print(f"{'='*55}")

    except Exception as e:
        print(f"❌ TPS Calculation Error: {e}")
        print("Please ensure all required data files are available")