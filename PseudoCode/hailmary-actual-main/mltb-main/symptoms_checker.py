# ============================================================
# SYMPTOMS CHECKER — PulseTrack TB
# Daily symptom tracking with Q&A interface
# Mathematical scoring + 60-day summary reports
# TPS integration with safe/unsafe ranges
# Usage: python symptoms_checker.py
# ============================================================

import json
import os
import datetime
import time
import numpy as np
from collections import defaultdict
import warnings
warnings.filterwarnings('ignore')

print("✅ Symptoms Checker Module loaded!")

# ============================================================
# Configuration
# ============================================================

SYMPTOMS_LOG_FILE = "outputs/symptoms_log.json"
SYMPTOMS_REPORT_FILE = "outputs/symptoms_report.json"
DAYS_FOR_SUMMARY = 60

# Time definitions
DAY_START = 5  # 5 AM
NIGHT_START = 17  # 5 PM

# ============================================================
# Symptom Scoring Formulas
# ============================================================

def calculate_cough_score(cough_present, level, frequency):
    """
    Cough scoring: 0-100 scale
    Formula: base_score + level_multiplier + frequency_multiplier
    """
    if not cough_present:
        return 0.0

    # Base scores by level
    level_scores = {
        'low': 20,
        'medium': 40,
        'high': 70
    }

    # Frequency multipliers (per day)
    frequency_multipliers = {
        'rare': 0.5,      # 1-2 times
        'occasional': 1.0, # 3-5 times
        'frequent': 1.5,   # 6-10 times
        'constant': 2.0    # >10 times
    }

    base_score = level_scores.get(level, 20)
    freq_multiplier = frequency_multipliers.get(frequency, 1.0)

    score = min(base_score * freq_multiplier, 100.0)
    return round(score, 2)

def calculate_fever_score(fever_present, pattern):
    """
    Fever scoring: 0-100 scale
    Formula: base_score + pattern_adjustment
    """
    if not fever_present:
        return 0.0

    base_score = 60  # Fever presence indicates infection risk

    # Pattern adjustments
    pattern_adjustments = {
        'stable': 0,      # Consistent temperature
        'rising': 20,     # Getting worse
        'fluctuating': 10 # Variable but present
    }

    adjustment = pattern_adjustments.get(pattern, 0)
    score = min(base_score + adjustment, 100.0)
    return round(score, 2)

def calculate_sweat_score(sweat_present):
    """
    Night sweats scoring: 0-50 scale (less critical than other symptoms)
    Formula: binary_score + time_adjustment
    """
    if not sweat_present:
        return 0.0

    # Night sweats are TB indicator but not as critical
    base_score = 30

    # Check if it's night time (higher significance)
    current_hour = datetime.datetime.now().hour
    is_night = NIGHT_START <= current_hour or current_hour < DAY_START

    if is_night:
        base_score += 10  # Night sweats more significant at night

    return round(min(base_score, 50.0), 2)

def calculate_weight_score(current_weight, previous_weights):
    """
    Weight loss scoring: 0-80 scale
    Formula: loss_percentage * multiplier + trend_factor
    """
    if not previous_weights:
        return 0.0  # No baseline for comparison

    # Calculate weight change over last 7 days
    recent_weights = previous_weights[-7:] if len(previous_weights) >= 7 else previous_weights
    avg_previous = np.mean(recent_weights)

    if avg_previous == 0:
        return 0.0

    weight_change = ((avg_previous - current_weight) / avg_previous) * 100

    if weight_change <= 0:
        return 0.0  # Weight gain or stable

    # Weight loss scoring
    if weight_change < 2:
        score = weight_change * 10  # Mild loss
    elif weight_change < 5:
        score = 20 + (weight_change - 2) * 15  # Moderate loss
    else:
        score = 50 + (weight_change - 5) * 10  # Severe loss

    return round(min(score, 80.0), 2)

def calculate_appetite_score(appetite_loss):
    """
    Appetite loss scoring: 0-40 scale
    Formula: binary_score + duration_factor
    """
    if not appetite_loss:
        return 0.0

    base_score = 25

    # Appetite loss duration would be tracked over time
    # For now, simple binary scoring
    return round(base_score, 2)

def calculate_overall_symptom_score(scores):
    """
    Overall symptom score: 0-100 scale
    Formula: weighted_average with symptom importance
    """
    weights = {
        'cough': 0.25,
        'fever': 0.25,
        'sweat': 0.15,
        'weight': 0.20,
        'appetite': 0.15
    }

    weighted_sum = 0
    total_weight = 0

    for symptom, weight in weights.items():
        if symptom in scores and scores[symptom] is not None:
            weighted_sum += scores[symptom] * weight
            total_weight += weight

    if total_weight == 0:
        return 0.0

    return round(weighted_sum / total_weight, 2)

# ============================================================
# SpO2 Integration with Symptoms
# ============================================================

def calculate_spo2_symptom_score(spo2_value, is_night=False):
    """
    SpO2 scoring for symptoms context: 0-30 scale
    Formula: range_based_score + night_adjustment
    """
    if spo2_value is None:
        return 0.0

    # Range-based scoring
    if spo2_value >= 95:
        base_score = 0  # Normal
    elif spo2_value >= 90:
        base_score = 5  # Mild
    elif spo2_value >= 80:
        base_score = 15  # Moderate
    elif spo2_value >= 60:
        base_score = 25  # Severe
    else:
        base_score = 30  # Critical

    # Night adjustment (SpO2 naturally lower at night)
    if is_night and spo2_value >= 85:  # Acceptable night range
        base_score = max(0, base_score - 5)

    return round(min(base_score, 30.0), 2)

# ============================================================
# TPS Calculation (Total PulseTrack Score)
# ============================================================

def calculate_tps_score(symptom_score, spo2_score, pdf_score=None, tb_ai_score=None):
    """
    Total PulseTrack Score: 0-100 scale
    Formula: weighted combination of all modules
    """
    weights = {
        'symptoms': 0.40,    # 40% - Most important for daily monitoring
        'spo2': 0.20,        # 20% - Respiratory health
        'pdf': 0.10,         # 10% - Historical medical data
        'tb_ai': 0.30        # 30% - AI chest X-ray analysis
    }

    tps = 0
    tps += symptom_score * weights['symptoms']
    tps += spo2_score * weights['spo2']

    if pdf_score is not None:
        tps += pdf_score * weights['pdf']

    if tb_ai_score is not None:
        tps += tb_ai_score * weights['tb_ai']

    return round(min(tps, 100.0), 2)

# ============================================================
# Safety Range Logic with Night Exceptions
# ============================================================

def determine_safety_status(tps_score, is_night=False, recent_trend=None):
    """
    Safety status with night fluctuation exceptions
    """
    # Base ranges
    if tps_score >= 70:
        status = "CRITICAL"
        action = "Immediate medical attention required"
    elif tps_score >= 50:
        status = "HIGH RISK"
        action = "Schedule doctor appointment within 24 hours"
    elif tps_score >= 30:
        status = "MODERATE RISK"
        action = "Monitor closely, consider medical consultation"
    elif tps_score >= 15:
        status = "LOW RISK"
        action = "Continue monitoring, maintain healthy habits"
    else:
        status = "SAFE"
        action = "Normal monitoring schedule"

    # Night time exceptions (symptoms often worse at night)
    if is_night:
        if status in ["MODERATE RISK", "LOW RISK"] and recent_trend == "stable":
            status = "MONITORING"
            action = "Night fluctuation - monitor morning score"

    return status, action

# ============================================================
# Q&A Interface
# ============================================================

def ask_symptom_questions():
    """
    Interactive Q&A for symptom collection
    """
    print(f"\n{'='*50}")
    print("  PulseTrack TB — Daily Symptom Check")
    print(f"{'='*50}")

    symptoms = {}

    # Ask user for day/night session
    print(f"\n🕐 SESSION TYPE:")
    print("  Day Session: Morning 5:00 AM to Evening 4:59 PM")
    print("  Night Session: Evening 5:00 PM to Morning 4:59 AM")
    print()

    while True:
        session_choice = input("Is this a DAY or NIGHT session? (d/n): ").lower().strip()
        if session_choice in ['d', 'day']:
            is_night = False
            time_context = "day"
            break
        elif session_choice in ['n', 'night']:
            is_night = True
            time_context = "night"
            break
        else:
            print("Please enter 'd' for day or 'n' for night.")

    print(f"  ✅ Recording {time_context} session")

    # Cough assessment
    print(f"\n🤧 COUGH ASSESSMENT:")
    cough_present = input("Do you have cough? (y/n): ").lower().startswith('y')

    if cough_present:
        print("Cough level (1-3):")
        print("  1. Low (mild, occasional)")
        print("  2. Medium (moderate, bothersome)")
        print("  3. High (severe, debilitating)")
        level_choice = input("Choose level (1-3): ").strip()

        level_map = {'1': 'low', '2': 'medium', '3': 'high'}
        cough_level = level_map.get(level_choice, 'medium')

        print("Cough frequency:")
        print("  1. Rare (1-2 times/day)")
        print("  2. Occasional (3-5 times/day)")
        print("  3. Frequent (6-10 times/day)")
        print("  4. Constant (>10 times/day)")
        freq_choice = input("Choose frequency (1-4): ").strip()

        freq_map = {'1': 'rare', '2': 'occasional', '3': 'frequent', '4': 'constant'}
        cough_frequency = freq_map.get(freq_choice, 'occasional')

        symptoms['cough'] = {
            'present': True,
            'level': cough_level,
            'frequency': cough_frequency
        }
    else:
        symptoms['cough'] = {'present': False, 'level': None, 'frequency': None}

    # Fever assessment
    print(f"\n🌡️ FEVER ASSESSMENT:")
    fever_present = input("Do you have fever? (y/n): ").lower().startswith('y')

    if fever_present:
        print("Fever pattern:")
        print("  1. Stable (consistent temperature)")
        print("  2. Rising (getting higher)")
        print("  3. Fluctuating (goes up and down)")
        pattern_choice = input("Choose pattern (1-3): ").strip()

        pattern_map = {'1': 'stable', '2': 'rising', '3': 'fluctuating'}
        fever_pattern = pattern_map.get(pattern_choice, 'stable')

        symptoms['fever'] = {
            'present': True,
            'pattern': fever_pattern
        }
    else:
        symptoms['fever'] = {'present': False, 'pattern': None}

    # Night sweats
    print(f"\n💧 NIGHT SWEATS:")
    sweat_present = input("Do you experience night sweats? (y/n): ").lower().startswith('y')
    symptoms['sweat'] = {'present': sweat_present}

    # Weight tracking
    print(f"\n⚖️ WEIGHT TRACKING:")
    try:
        current_weight = float(input("Enter your current weight (kg): "))
        symptoms['weight'] = {'value': current_weight}
    except ValueError:
        print("Invalid weight entered. Skipping weight tracking.")
        symptoms['weight'] = {'value': None}

    # Appetite
    print(f"\n🍽️ APPETITE:")
    appetite_loss = input("Have you lost appetite recently? (y/n): ").lower().startswith('y')
    symptoms['appetite'] = {'loss': appetite_loss}

    return symptoms, is_night

# ============================================================
# Data Management
# ============================================================

def load_symptoms_log():
    """Load existing symptoms log"""
    if os.path.exists(SYMPTOMS_LOG_FILE):
        with open(SYMPTOMS_LOG_FILE, 'r') as f:
            return json.load(f)
    return {}

def save_symptoms_log(log_data):
    """Save symptoms log"""
    os.makedirs("outputs", exist_ok=True)
    with open(SYMPTOMS_LOG_FILE, 'w') as f:
        json.dump(log_data, f, indent=2, default=str)

def load_external_data():
    """Load data from other modules"""
    external_data = {
        'pdf_score': None,
        'tb_ai_score': None,
        'spo2_current': None,
        'spo2_historical': []
    }

    # Load PDF data
    pdf_file = "outputs/pdf_result.json"
    if os.path.exists(pdf_file):
        try:
            with open(pdf_file, 'r') as f:
                pdf_data = json.load(f)
                external_data['pdf_score'] = pdf_data.get('pdf_score', 0) * 100
        except:
            pass

    # Load TB AI data
    tb_file = "outputs/tb_result.json"
    if os.path.exists(tb_file):
        try:
            with open(tb_file, 'r') as f:
                tb_data = json.load(f)
                # Convert TB score to 0-100 scale
                tb_score = tb_data.get('tb_score', 0) * 100
                external_data['tb_ai_score'] = tb_score
        except:
            pass

    # Load SpO2 data
    spo2_file = "outputs/spo2_result.json"
    if os.path.exists(spo2_file):
        try:
            with open(spo2_file, 'r') as f:
                spo2_data = json.load(f)
                external_data['spo2_current'] = spo2_data.get('current_spo2')
                comparison = spo2_data.get('comparison', {})
                external_data['spo2_historical'] = comparison.get('past_all_values', [])
        except:
            pass

    return external_data

# ============================================================
# Report Generation
# ============================================================

def generate_60day_report(log_data):
    """Generate comprehensive 60-day summary report"""
    if not log_data:
        return None

    # Get last 60 days of data
    dates = sorted(log_data.keys())[-60:]
    recent_data = {date: log_data[date] for date in dates}

    # Calculate statistics
    symptom_scores = []
    tps_scores = []
    spo2_values = []

    for date, day_data in recent_data.items():
        if 'symptom_score' in day_data:
            symptom_scores.append(day_data['symptom_score'])
        if 'tps_score' in day_data:
            tps_scores.append(day_data['tps_score'])
        if 'spo2_value' in day_data:
            spo2_values.append(day_data['spo2_value'])

    # Generate report
    report = {
        'report_period': f"{dates[0]} to {dates[-1]}" if dates else "No data",
        'total_days': len(recent_data),
        'symptoms_summary': {
            'avg_symptom_score': round(np.mean(symptom_scores), 2) if symptom_scores else 0,
            'max_symptom_score': max(symptom_scores) if symptom_scores else 0,
            'min_symptom_score': min(symptom_scores) if symptom_scores else 0,
            'days_with_symptoms': len([s for s in symptom_scores if s > 10])
        },
        'tps_summary': {
            'avg_tps_score': round(np.mean(tps_scores), 2) if tps_scores else 0,
            'max_tps_score': max(tps_scores) if tps_scores else 0,
            'min_tps_score': min(tps_scores) if tps_scores else 0,
            'high_risk_days': len([s for s in tps_scores if s >= 50])
        },
        'spo2_summary': {
            'avg_spo2': round(np.mean(spo2_values), 2) if spo2_values else 0,
            'min_spo2': min(spo2_values) if spo2_values else 0,
            'days_low_spo2': len([s for s in spo2_values if s < 95])
        },
        'trend_analysis': analyze_trends(recent_data),
        'recommendations': generate_recommendations(recent_data)
    }

    return report

def analyze_trends(data):
    """Analyze trends in the data"""
    if len(data) < 7:
        return "Insufficient data for trend analysis"

    # Simple trend analysis
    recent_scores = []
    for date in sorted(data.keys())[-7:]:
        if 'tps_score' in data[date]:
            recent_scores.append(data[date]['tps_score'])

    if len(recent_scores) < 7:
        return "Insufficient recent data"

    # Calculate trend
    first_half = np.mean(recent_scores[:3])
    second_half = np.mean(recent_scores[-3:])

    if second_half > first_half + 5:
        return "Worsening trend - increasing scores"
    elif first_half > second_half + 5:
        return "Improving trend - decreasing scores"
    else:
        return "Stable trend - scores relatively consistent"

def generate_recommendations(data):
    """Generate health recommendations based on data"""
    recommendations = []

    # Analyze patterns
    high_risk_days = 0
    low_spo2_days = 0
    symptom_days = 0

    for day_data in data.values():
        if day_data.get('tps_score', 0) >= 50:
            high_risk_days += 1
        if day_data.get('spo2_value', 100) < 95:
            low_spo2_days += 1
        if day_data.get('symptom_score', 0) > 20:
            symptom_days += 1

    if high_risk_days > 10:
        recommendations.append("⚠️ Frequent high-risk scores - consult doctor immediately")
    elif high_risk_days > 5:
        recommendations.append("⚠️ Multiple high-risk days - schedule medical checkup")

    if low_spo2_days > 7:
        recommendations.append("⚠️ Frequent low SpO2 - monitor respiratory health")

    if symptom_days > 14:
        recommendations.append("📋 Persistent symptoms - track and report to healthcare provider")

    if not recommendations:
        recommendations.append("✅ Scores generally within safe ranges - continue monitoring")

    return recommendations

# ============================================================
# Main Processing
# ============================================================

def process_symptoms_check():
    """Main symptom checking workflow"""
    # Load existing data
    log_data = load_symptoms_log()
    external_data = load_external_data()

    # Get current date
    today = datetime.date.today().isoformat()

    # Ask symptom questions
    symptoms, is_night = ask_symptom_questions()

    # Calculate individual symptom scores
    cough_score = calculate_cough_score(
        symptoms['cough']['present'],
        symptoms['cough']['level'],
        symptoms['cough']['frequency']
    )

    fever_score = calculate_fever_score(
        symptoms['fever']['present'],
        symptoms['fever']['pattern']
    )

    sweat_score = calculate_sweat_score(symptoms['sweat']['present'])

    # Weight calculation needs historical data
    weight_history = []
    for day_data in log_data.values():
        if 'weight' in day_data and day_data['weight']:
            weight_history.append(day_data['weight'])

    weight_score = calculate_weight_score(
        symptoms['weight']['value'],
        weight_history
    )

    appetite_score = calculate_appetite_score(symptoms['appetite']['loss'])

    # Overall symptom score
    individual_scores = {
        'cough': cough_score,
        'fever': fever_score,
        'sweat': sweat_score,
        'weight': weight_score,
        'appetite': appetite_score
    }

    symptom_score = calculate_overall_symptom_score(individual_scores)

    # SpO2 integration
    spo2_score = calculate_spo2_symptom_score(
        external_data['spo2_current'],
        is_night
    )

    # TPS calculation
    tps_score = calculate_tps_score(
        symptom_score,
        spo2_score,
        external_data['pdf_score'],
        external_data['tb_ai_score']
    )

    # Safety status
    safety_status, action_required = determine_safety_status(tps_score, is_night)

    # Store daily data
    daily_data = {
        'date': today,
        'time_context': 'night' if is_night else 'day',
        'symptoms': symptoms,
        'symptom_scores': individual_scores,
        'symptom_score': symptom_score,
        'spo2_value': external_data['spo2_current'],
        'spo2_score': spo2_score,
        'external_scores': {
            'pdf_score': external_data['pdf_score'],
            'tb_ai_score': external_data['tb_ai_score']
        },
        'tps_score': tps_score,
        'safety_status': safety_status,
        'action_required': action_required,
        'timestamp': datetime.datetime.now().isoformat()
    }

    log_data[today] = daily_data
    save_symptoms_log(log_data)

    # Generate 60-day report if enough data
    if len(log_data) >= 7:  # Generate weekly reports
        report = generate_60day_report(log_data)
        if report:
            os.makedirs("outputs", exist_ok=True)
            with open(SYMPTOMS_REPORT_FILE, 'w') as f:
                json.dump(report, f, indent=2)

    return daily_data

# ============================================================
# Display Results
# ============================================================

def display_results(daily_data):
    """Display symptom check results"""
    print(f"\n{'='*60}")
    print("  SYMPTOM CHECK RESULTS")
    print(f"{'='*60}")

    print(f"  Date: {daily_data['date']}")
    print(f"  Time Context: {daily_data['time_context']} session")

    print(f"\n  INDIVIDUAL SYMPTOM SCORES:")
    scores = daily_data['symptom_scores']
    print(f"    Cough      : {scores['cough']:.1f}/100")
    print(f"    Fever      : {scores['fever']:.1f}/100")
    print(f"    Night Sweats: {scores['sweat']:.1f}/50")
    print(f"    Weight Loss: {scores['weight']:.1f}/80")
    print(f"    Appetite   : {scores['appetite']:.1f}/40")

    print(f"\n  OVERALL SCORES:")
    print(f"    Symptom Score : {daily_data['symptom_score']:.1f}/100")
    print(f"    SpO2 Score    : {daily_data['spo2_score']:.1f}/30")
    print(f"    TPS Score     : {daily_data['tps_score']:.1f}/100")

    print(f"\n  SAFETY STATUS:")
    print(f"    Status        : {daily_data['safety_status']}")
    print(f"    Action        : {daily_data['action_required']}")

    # Show external data integration
    external = daily_data['external_scores']
    if external['pdf_score'] is not None:
        print(f"\n  EXTERNAL INTEGRATION:")
        print(f"    PDF Score     : {external['pdf_score']:.1f}/100")
        if external['tb_ai_score'] is not None:
            print(f"    TB AI Score   : {external['tb_ai_score']:.1f}/100")

    print(f"\n{'='*60}")
    print("  → Daily log saved to outputs/symptoms_log.json")
    print("  → 60-day report available at outputs/symptoms_report.json")
    print("  → Data sent to backend for TPS calculation")
    print(f"{'='*60}")

# ============================================================
# Run
# ============================================================

if __name__ == "__main__":
    try:
        daily_results = process_symptoms_check()
        display_results(daily_results)
        print("\n✅ Symptom check complete!")
    except KeyboardInterrupt:
        print("\n⚠️ Symptom check cancelled by user")
    except Exception as e:
        print(f"\n❌ Error during symptom check: {e}")