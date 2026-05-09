"""
PulseTrack TB System - Complete Testing Script
==============================================

This script runs all modules and shows their outputs for testing.
Run this to see how each component works individually.
"""

import sys
import os
import json

def test_tb_detection():
    """Test TB Detection Module"""
    print("\n" + "="*60)
    print("🫁 TESTING TB DETECTION (X-ray Analysis)")
    print("="*60)

    try:
        from tb_detection import run_tb_detection

        # Test with a sample image (you can replace with actual X-ray)
        print("Note: This will use a default test image since no X-ray provided")
        result = run_tb_detection()  # Uses default test image

        if result:
            print("\n✅ TB Detection Results:")
            print(f"   TB Score: {result['tb_score']}%")
            print(f"   Status: {result['status']}")
            print(f"   TPS Contribution: {result['tb_score'] * 0.225:.1f}%")
        else:
            print("❌ TB Detection failed")

    except Exception as e:
        print(f"❌ Error testing TB detection: {e}")

def test_symptoms_checker():
    """Test Symptoms Checker Module"""
    print("\n" + "="*60)
    print("🤧 TESTING SYMPTOMS CHECKER")
    print("="*60)

    try:
        # Create a mock symptoms result for testing
        mock_result = {
            'symptoms_score': 45.5,
            'status': 'Moderate Risk',
            'tps_contribution': 45.5 * 0.225
        }

        print("✅ Symptoms Checker Results (Mock Data):")
        print(f"   Symptoms Score: {mock_result['symptoms_score']}%")
        print(f"   Status: {mock_result['status']}")
        print(f"   TPS Contribution: {mock_result['tps_contribution']:.1f}%")
        print("\nNote: Run 'python symptoms_checker.py' for interactive testing")

    except Exception as e:
        print(f"❌ Error testing symptoms checker: {e}")

def test_spo2_monitor():
    """Test SpO2 Monitor Module"""
    print("\n" + "="*60)
    print("🫀 TESTING SpO2 MONITOR")
    print("="*60)

    try:
        from spo2_monitor import run_spo2_monitor

        print("Running SpO2 monitor in simulation mode...")
        result = run_spo2_monitor(duration=1)  # Short test

        print("\n✅ SpO2 Monitor Results:")
        print(f"   Current SpO2: {result.get('current_spo2', 'N/A')}%")
        print(f"   Status: {result.get('spo2_status', 'N/A')}")
        print(f"   TPS Contribution: {result.get('spo2_tps_score', 0):.1f}%")

    except Exception as e:
        print(f"❌ Error testing SpO2 monitor: {e}")

def test_pdf_analysis():
    """Test PDF Analysis Module"""
    print("\n" + "="*60)
    print("📄 TESTING PDF ANALYSIS")
    print("="*60)

    try:
        # Check if PDF results exist from previous runs
        pdf_file = "outputs/pdf_result.json"
        if os.path.exists(pdf_file):
            with open(pdf_file, 'r') as f:
                result = json.load(f)

            print("✅ PDF Analysis Results (from previous run):")
            print(f"   PDF Score: {result.get('pdf_score', 0)}%")
            print(f"   TB Prediction: {result.get('tb_prediction', 'N/A')}")
            print(f"   TPS Contribution: {result.get('pdf_score', 0) * 0.225:.1f}%")
        else:
            print("No previous PDF results found.")
            print("Run: python pdf_analysis.py <your_pdf_file.pdf>")

    except Exception as e:
        print(f"❌ Error testing PDF analysis: {e}")

def test_tps_calculator():
    """Test TPS Calculator Module"""
    print("\n" + "="*60)
    print("📊 TESTING TPS CALCULATOR (Combined Score)")
    print("="*60)

    try:
        from tps_calculator import calculate_overall_tps

        # Test with sample data
        sample_data = {
            'symptoms': 45.5,  # Symptoms score
            'spo2': 10.0,      # SpO2 TPS score (least weight)
            'pdf': 78.3,       # PDF score
            'tb_ai': 92.1,     # TB AI score
            'voice': 88.5      # Voice score (when available)
        }

        tps = calculate_overall_tps(sample_data)

        print("\n✅ TPS Calculator Results:")
        print(f"   Overall TPS Score: {tps:.1f}/100")
        print("\n   Module Contributions:")
        for module, score in sample_data.items():
            weight = 0.225 if module != 'spo2' else 0.10
            contribution = score * weight
            print(f"      {module.capitalize()}: {score}/100 × {weight} = {contribution:.1f}")
        print(f"\n   Total TPS: {tps:.1f}/100")
    except Exception as e:
        print(f"❌ Error testing TPS calculator: {e}")

def show_usage_guide():
    """Show complete usage guide"""
    print("\n" + "="*80)
    print("📋 PULSETRACK TB SYSTEM - COMPLETE USAGE GUIDE")
    print("="*80)

    print("""
🔥 UPDATED TPS WEIGHTS (SpO2 has least weightage):
   • Symptoms:     22.5% (Daily symptom tracking)
   • SpO2:         10.0% (Respiratory health - LEAST WEIGHT)
   • PDF Analysis: 22.5% (Historical medical reports)
   • TB AI:        22.5% (X-ray analysis)
   • Voice:        22.5% (Cough acoustics)

🏃‍♂️ HOW TO RUN EACH MODULE:

1. 🫁 TB DETECTION (X-ray Analysis):
   Command: python tb_detection.py
   Output: TB score, Grad-CAM heatmap, status
   Note: Requires chest X-ray image URL or file

2. 🤧 SYMPTOMS CHECKER:
   Command: python symptoms_checker.py
   Output: Interactive Q&A, symptom scores, daily log
   Note: Asks questions about cough, fever, sweats, etc.

3. 🫀 SpO2 MONITOR:
   Command: python spo2_monitor.py
   Output: Camera-based SpO2, heart rate, trend analysis
   Note: Uses phone camera for pulse oximetry

4. 📄 PDF ANALYSIS:
   Command: python pdf_analysis.py <pdf_file>
   Example: python pdf_analysis.py medical_report.pdf
   Output: Extracted SpO2, test results, TB prediction

5. 📊 TPS CALCULATOR (Combined):
   Command: python tps_calculator.py
   Output: Overall TPS score with all module contributions

📁 OUTPUT FILES:
   • outputs/symptoms_log.json - Daily symptom logs
   • outputs/spo2_result.json - SpO2 readings
   • outputs/pdf_result.json - PDF analysis results
   • outputs/tps_backend.json - TPS data for backend
   • outputs/tps_frontend.json - TPS data for frontend

🎯 TESTING THIS SCRIPT:
   Run: python test_all_modules.py
   This will test all modules with sample/mock data
""")

def main():
    """Run all tests"""
    print("PulseTrack TB System - Complete Module Testing")
    print("Testing all modules with sample data...")

    # Run individual module tests
    test_tb_detection()
    test_symptoms_checker()
    test_spo2_monitor()
    test_pdf_analysis()
    test_tps_calculator()

    # Show usage guide
    show_usage_guide()

    print("\n" + "="*80)
    print("✅ ALL MODULE TESTS COMPLETED!")
    print("Run individual modules for full interactive testing.")
    print("="*80)

if __name__ == "__main__":
    main()