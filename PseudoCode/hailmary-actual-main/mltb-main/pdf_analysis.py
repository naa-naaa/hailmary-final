# ============================================================
# PDF ANALYSIS — PulseTrack TB
# Extracts TB findings from medical PDF reports
# Inputs: Sputum, BAL, IGRA, Mantoux, Lung Reports
# Usage: python pdf_analysis.py report.pdf
# ============================================================

import sys
import os
import json
import re
import warnings
warnings.filterwarnings('ignore')

import pdfplumber

print("✅ PDF Analysis Module loaded!")

# ============================================================
# TB Keywords Database
# ============================================================

SPUTUM_KEYWORDS = [
    "afb", "acid fast bacilli", "sputum", "smear",
    "culture", "mycobacterium", "tuberculosis",
    "drug sensitive", "drug resistant", "mdr",
]

BAL_KEYWORDS = [
    "bal", "bronchoalveolar", "lavage", "bronchoscopy",
    "cell count", "lymphocytes", "neutrophils",
    "bacterial growth"
]

IGRA_KEYWORDS = [
    "igra", "interferon gamma", "quantiferon",
    "t-spot", "ifn-gamma", "tb antigen",
    "quantiferon-tb"
]

MANTOUX_KEYWORDS = [
    "mantoux", "tuberculin", "ppd", "skin test",
    "induration", "purified protein", "tst result"
]

LUNG_REPORT_KEYWORDS = [
    "chest x-ray", "chest xray", "radiograph",
    "lung report", "pulmonology", "respiratory",
    "fev1", "fvc", "spirometry", "lung function",
    "radiological", "postero-anterior"
]

MEDICATION_KEYWORDS = [
    "isoniazid", "inh", "rifampicin", "rifampin",
    "pyrazinamide", "ethambutol", "streptomycin",
    "levofloxacin", "moxifloxacin", "bedaquiline",
    "delamanid", "linezolid", "clofazimine",
    "dots", "hrze", "hrz"
]

SEVERITY_KEYWORDS = {
    "severe"   : [
        "severe", "advanced", "extensive",
        "cavitary", "mdr", "xdr", "bilateral involvement"
    ],
    "moderate" : [
        "moderate", "multiple lesions",
        "bilateral consolidation", "bilateral infiltration"
    ],
    "mild"     : [
        "mild", "minimal", "early stage",
        "limited", "unilateral", "small lesion"
    ]
}

NEGATION_WORDS = [
    "no ", "not ", "absent", "clear bilaterally",
    "without", "no evidence", "no significant",
    "ruled out", "negative", "no growth",
    "no afb", "not detected", "no mycobacterium",
    "no consolidation", "no infiltration",
    "no effusion", "no cavitation", "no opacity"
]

# ============================================================
# Helper — check if line is negated
# ============================================================
def is_negated_line(line):
    return any(neg in line for neg in NEGATION_WORDS)

# ============================================================
# Step 1: Load PDF
# ============================================================
def load_pdf(pdf_path):
    print(f"\nLoading PDF: {pdf_path}")

    if not os.path.exists(pdf_path):
        print(f"  ❌ File not found: {pdf_path}")
        sys.exit(1)

    full_text = ""
    pages     = 0

    with pdfplumber.open(pdf_path) as pdf:
        pages = len(pdf.pages)
        print(f"  ✅ PDF opened — {pages} page(s) found")

        for i, page in enumerate(pdf.pages):
            text = page.extract_text()
            if text:
                full_text += text + "\n"
                print(f"  ✅ Page {i+1} extracted")
            else:
                print(
                    f"  ⚠️  Page {i+1} — no text found "
                    f"(may be scanned image)"
                )

    if not full_text.strip():
        print("  ⚠️  No text extracted — PDF may be image based")
        return "", pages

    print(f"  ✅ Total characters extracted: {len(full_text)}")
    return full_text.lower(), pages

# ============================================================
# Step 2: Extract patient info
# ============================================================
def extract_patient_info(text):
    print("\nExtracting patient information...")

    info = {
        "name"  : "Not found",
        "age"   : "Not found",
        "gender": "Not found",
        "date"  : "Not found",
        "id"    : "Not found"
    }

    # Age
    age_match = re.search(r'age\s*[:\-]?\s*(\d{1,3})\s*years?', text)
    if age_match:
        info["age"] = age_match.group(1) + " years"
        print(f"  ✅ Age found: {info['age']}")

    # Gender
    if "female" in text or "woman" in text or "mrs" in text:
        info["gender"] = "Female"
    elif "male" in text or "man" in text or "mr" in text:
        info["gender"] = "Male"
    print(f"  ✅ Gender found: {info['gender']}")

    # Date
    date_match = re.search(
        r'report date\s*[:\-]?\s*(\d{1,2}[\/\-]\d{1,2}[\/\-]\d{2,4})',
        text
    )
    if date_match:
        info["date"] = date_match.group(1)
        print(f"  ✅ Date found: {info['date']}")

    # Patient ID
    id_match = re.search(
        r'patient id\s*[:\-]?\s*([a-z0-9\-]+)', text
    )
    if id_match:
        info["id"] = id_match.group(1).upper()
        print(f"  ✅ ID found: {info['id']}")

    # Nikshay ID
    nikshay_match = re.search(
        r'nikshay id\s*[:\-]?\s*([a-z0-9\-]+)', text
    )
    if nikshay_match:
        info["nikshay_id"] = nikshay_match.group(1).upper()
        print(f"  ✅ Nikshay ID: {info['nikshay_id']}")

    return info

# ============================================================
# Step 3: Extract SpO2 values
# ============================================================
def extract_spo2_values(text):
    print("\nExtracting SpO2 values...")

    spo2_values = []

    patterns = [
        r'spo2\s*(?:resting)?\s*[:\-]?\s*(\d{2,3})\s*%?',
        r'oxygen saturation\s*[:\-]?\s*(\d{2,3})\s*%?',
        r'o2 sat\s*[:\-]?\s*(\d{2,3})\s*%?',
        r'saturation\s*[:\-]?\s*(\d{2,3})\s*%?',
        r'spo2\s*(?:exertion)?\s*[:\-]?\s*(\d{2,3})\s*%?'
    ]

    for pattern in patterns:
        matches = re.findall(pattern, text)
        for match in matches:
            value = int(match)
            if 50 <= value <= 100:
                spo2_values.append(value)

    # Remove duplicates and sort
    spo2_values = sorted(list(set(spo2_values)), reverse=True)

    if spo2_values:
        avg = sum(spo2_values) / len(spo2_values)
        print(f"  ✅ SpO2 values found  : {spo2_values}")
        print(f"  ✅ Average SpO2       : {avg:.1f}%")

        # SpO2 range classification
        for val in spo2_values:
            if val >= 80:
                status = "Good"
            elif val >= 60:
                status = "Moderate — needs monitoring"
            else:
                status = "Critical — immediate attention"
            print(f"     SpO2 {val}% → {status}")
    else:
        print("  ⚠️  No SpO2 values found in report")

    return spo2_values

# ============================================================
# Step 4: Extract lung function
# ============================================================
def extract_lung_function(text):
    print("\nExtracting lung function values...")

    lung_data = {
        "fev1"          : None,
        "fvc"           : None,
        "fev1_fvc_ratio": None,
        "lung_findings" : []
    }

    # FEV1
    fev1_match = re.search(
        r'fev1\s*[:\-]?\s*(\d+\.?\d*)\s*(?:l|liters?|%)?', text
    )
    if fev1_match:
        lung_data["fev1"] = fev1_match.group(1)
        print(f"  ✅ FEV1 found: {lung_data['fev1']}")

    # FVC
    fvc_match = re.search(
        r'fvc\s*[:\-]?\s*(\d+\.?\d*)\s*(?:l|liters?|%)?', text
    )
    if fvc_match:
        lung_data["fvc"] = fvc_match.group(1)
        print(f"  ✅ FVC found: {lung_data['fvc']}")

    # FEV1/FVC
    ratio_match = re.search(
        r'fev1\s*[\/\s]*fvc\s*(?:ratio)?\s*[:\-]?\s*(\d+\.?\d*)',
        text
    )
    if ratio_match:
        lung_data["fev1_fvc_ratio"] = ratio_match.group(1)
        print(f"  ✅ FEV1/FVC ratio: {lung_data['fev1_fvc_ratio']}")

    # Lung findings — line by line, skip negated lines
    findings_to_check = [
        "pleural effusion", "pneumothorax", "atelectasis",
        "consolidation", "infiltration", "fibrosis",
        "cavity", "cavitation", "opacity", "haziness",
        "nodule", "effusion", "emphysema"
    ]

    for finding in findings_to_check:
        for line in text.split('\n'):
            if finding in line:
                if not is_negated_line(line):
                    if finding not in lung_data["lung_findings"]:
                        lung_data["lung_findings"].append(finding)

    if lung_data["lung_findings"]:
        print(f"  ✅ Lung findings: {lung_data['lung_findings']}")
    else:
        print("  ✅ No significant lung findings detected")

    return lung_data

# ============================================================
# Step 5: Detect test results
# ============================================================
def detect_test_results(text):
    print("\nDetecting test results...")

    results = {
        "sputum_test"  : {
            "found": False, "result": "Not found", "detail": ""
        },
        "bal_test"     : {
            "found": False, "result": "Not found", "detail": ""
        },
        "igra_test"    : {
            "found": False, "result": "Not found", "detail": ""
        },
        "mantoux_test" : {
            "found": False, "result": "Not found", "detail": ""
        },
        "lung_report"  : {
            "found": False, "result": "Not found", "detail": ""
        }
    }

    lines = text.split('\n')

    # ── Sputum Test ──────────────────────────────────────
    sputum_found = any(k in text for k in SPUTUM_KEYWORDS)
    if sputum_found:
        results["sputum_test"]["found"] = True
        for line in lines:
            if any(k in line for k in [
                "culture result", "afb smear", "sputum result",
                "smear result", "overall result"
            ]):
                if any(neg in line for neg in [
                    "no growth", "not detected",
                    "no mycobacterium", "no afb",
                    "negative"
                ]):
                    results["sputum_test"]["result"] = "Negative"
                    results["sputum_test"]["detail"] = \
                        "No AFB detected — No active TB"
                elif any(pos in line for pos in [
                    "positive", "detected", "growth observed",
                    "mycobacterium tuberculosis"
                ]):
                    results["sputum_test"]["result"] = "Positive"
                    results["sputum_test"]["detail"] = \
                        "AFB detected — Active TB confirmed"
        print(
            f"  ✅ Sputum test — "
            f"Result: {results['sputum_test']['result']}"
        )

    # ── BAL Test ─────────────────────────────────────────
    bal_found = any(k in text for k in BAL_KEYWORDS)
    if bal_found:
        results["bal_test"]["found"] = True
        for line in lines:
            if "bal" in line or "bronchoalveolar" in line:
                if any(neg in line for neg in [
                    "no growth", "negative", "not detected"
                ]):
                    results["bal_test"]["result"] = "Negative"
                    results["bal_test"]["detail"] = \
                        "No growth on BAL culture"
                elif any(pos in line for pos in [
                    "positive", "detected", "growth"
                ]):
                    results["bal_test"]["result"] = "Positive"
                    results["bal_test"]["detail"] = \
                        "Growth detected on BAL culture"
        print(
            f"  ✅ BAL test — "
            f"Result: {results['bal_test']['result']}"
        )

    # ── IGRA Test ─────────────────────────────────────────
    igra_found = any(k in text for k in IGRA_KEYWORDS)
    if igra_found:
        results["igra_test"]["found"] = True
        # Find the IGRA RESULT line specifically
        for line in lines:
            if "igra result" in line or "overall igra" in line:
                if "indeterminate" in line:
                    results["igra_test"]["result"] = "Indeterminate"
                    results["igra_test"]["detail"] = \
                        "Indeterminate — repeat test recommended"
                elif "negative" in line:
                    results["igra_test"]["result"] = "Negative"
                    results["igra_test"]["detail"] = \
                        "No TB infection detected"
                elif "positive" in line:
                    results["igra_test"]["result"] = "Positive"
                    results["igra_test"]["detail"] = \
                        "TB infection detected"
                break
        print(
            f"  ✅ IGRA test — "
            f"Result: {results['igra_test']['result']}"
        )

    # ── Mantoux Test ──────────────────────────────────────
    mantoux_found = any(k in text for k in MANTOUX_KEYWORDS)
    if mantoux_found:
        results["mantoux_test"]["found"] = True
        # Find induration value
        mm_match = re.search(
            r'induration\s*(?:diameter)?\s*[:\-]?\s*(\d+)\s*mm',
            text
        )
        if mm_match:
            mm_value = int(mm_match.group(1))
            if mm_value >= 10:
                results["mantoux_test"]["result"] = \
                    f"{mm_value}mm (Positive)"
                results["mantoux_test"]["detail"] = \
                    f"Induration {mm_value}mm — above 10mm threshold"
            else:
                results["mantoux_test"]["result"] = \
                    f"{mm_value}mm (Negative)"
                results["mantoux_test"]["detail"] = \
                    f"Induration {mm_value}mm — below 10mm threshold"
        print(
            f"  ✅ Mantoux test — "
            f"Result: {results['mantoux_test']['result']}"
        )

    # ── Lung Report ───────────────────────────────────────
    lung_found = any(k in text for k in LUNG_REPORT_KEYWORDS)
    if lung_found:
        results["lung_report"]["found"]  = True
        results["lung_report"]["result"] = "Found"

        # Check radiological impression line
        for line in lines:
            if "radiological impression" in line or \
               "impression" in line:
                if any(neg in line for neg in [
                    "normal", "no evidence", "clear"
                ]):
                    results["lung_report"]["detail"] = \
                        "Normal chest X-ray — no TB findings"
                elif any(pos in line for pos in [
                    "tuberculosis", "consolidation",
                    "infiltration", "cavit"
                ]):
                    results["lung_report"]["detail"] = \
                        "Abnormal — TB related findings present"
                break
        print(
            f"  ✅ Lung report found — "
            f"{results['lung_report']['detail']}"
        )

    return results

# ============================================================
# Step 6: Find medications
# ============================================================
def find_medications(text):
    print("\nFinding TB medications...")

    found_meds = []
    for med in MEDICATION_KEYWORDS:
        # Only match if not in a negated context
        for line in text.split('\n'):
            if med in line and not is_negated_line(line):
                if med not in found_meds:
                    found_meds.append(med)

    if found_meds:
        print(f"  ✅ Medications found: {found_meds}")
    else:
        print("  ⚠️  No TB medications found")

    return found_meds

# ============================================================
# Step 7: Detect severity
# ============================================================
def detect_severity(text):
    print("\nDetecting severity from report...")

    severity_scores = {
        "severe"  : 0,
        "moderate": 0,
        "mild"    : 0
    }

    # Check line by line — skip negated lines
    for line in text.split('\n'):
        if is_negated_line(line):
            continue
        for level, keywords in SEVERITY_KEYWORDS.items():
            for keyword in keywords:
                if keyword in line:
                    severity_scores[level] += 1

    if severity_scores["severe"] > 0:
        severity = "Severe"
    elif severity_scores["moderate"] > 0:
        severity = "Moderate"
    elif severity_scores["mild"] > 0:
        severity = "Mild"
    else:
        severity = "Not determined"

    print(f"  ✅ Severity detected: {severity}")
    return severity

# ============================================================
# Step 8: Calculate PDF risk score
# ============================================================
def calculate_pdf_score(
    test_results, medications,
    spo2_values, severity, lung_data
):
    print("\nCalculating PDF risk score...")

    score = 0.0

    # Test results — only count confirmed positives
    if test_results["sputum_test"]["result"] == "Positive":
        score += 0.30
        print("  + Sputum Positive     : +30%")

    if test_results["igra_test"]["result"] == "Positive":
        score += 0.25
        print("  + IGRA Positive       : +25%")

    if test_results["bal_test"]["result"] == "Positive":
        score += 0.20
        print("  + BAL Positive        : +20%")

    if "Positive" in str(
        test_results["mantoux_test"]["result"]
    ):
        score += 0.15
        print("  + Mantoux Positive    : +15%")

    # Medications — only TB specific drugs
    tb_specific_meds = [
        m for m in medications
        if m in [
            "isoniazid", "rifampicin", "rifampin",
            "pyrazinamide", "ethambutol", "streptomycin",
            "levofloxacin", "bedaquiline", "hrze", "hrz"
        ]
    ]
    if len(tb_specific_meds) >= 2:
        score += 0.20
        print(f"  + TB Medications ({len(tb_specific_meds)}) : +20%")
    elif len(tb_specific_meds) == 1:
        score += 0.10
        print(f"  + TB Medications (1)  : +10%")

    # SpO2
    if spo2_values:
        avg_spo2 = sum(spo2_values) / len(spo2_values)
        if avg_spo2 < 90:
            score += 0.20
            print(f"  + SpO2 {avg_spo2:.0f}% critical   : +20%")
        elif avg_spo2 < 94:
            score += 0.10
            print(f"  + SpO2 {avg_spo2:.0f}% low        : +10%")
        elif avg_spo2 < 97:
            score += 0.05
            print(f"  + SpO2 {avg_spo2:.0f}% borderline : +5%")

    # Severity
    if severity == "Severe":
        score += 0.15
        print("  + Severity Severe     : +15%")
    elif severity == "Moderate":
        score += 0.10
        print("  + Severity Moderate   : +10%")
    elif severity == "Mild":
        score += 0.05
        print("  + Severity Mild       : +5%")

    # Lung findings
    if len(lung_data["lung_findings"]) >= 3:
        score += 0.10
        print(
            f"  + Lung findings "
            f"({len(lung_data['lung_findings'])})   : +10%"
        )
    elif len(lung_data["lung_findings"]) >= 1:
        score += 0.05
        print(
            f"  + Lung findings "
            f"({len(lung_data['lung_findings'])})   : +5%"
        )

    final_score = min(score, 1.0)
    print(f"\n  ✅ Final PDF Risk Score: {final_score * 100:.1f}%")
    return round(final_score, 4)

# ============================================================
# Step 9: TB prediction from PDF
# ============================================================
def get_tb_prediction(pdf_score, test_results):
    positive_tests = sum([
        test_results["sputum_test"]["result"] == "Positive",
        test_results["igra_test"]["result"]   == "Positive",
        test_results["bal_test"]["result"]    == "Positive",
        "Positive" in str(
            test_results["mantoux_test"]["result"]
        )
    ])

    negative_tests = sum([
        test_results["sputum_test"]["result"] == "Negative",
        test_results["igra_test"]["result"]   == "Negative",
        test_results["bal_test"]["result"]    == "Negative",
        "Negative" in str(
            test_results["mantoux_test"]["result"]
        )
    ])

    if pdf_score >= 0.6 or positive_tests >= 2:
        return "TB Positive"
    elif pdf_score >= 0.3 or positive_tests == 1:
        return "TB Suspected"
    elif negative_tests >= 2 and pdf_score < 0.2:
        return "TB Negative"
    else:
        return "TB Negative"

# ============================================================
# Step 10: Main pipeline
# ============================================================
def analyze_pdf(pdf_path):
    print(f"\n{'='*55}")
    print(f"  PulseTrack TB — PDF Analysis Module")
    print(f"{'='*55}")

    text, pages = load_pdf(pdf_path)

    if not text:
        return {
            "error"        : "No text extracted from PDF",
            "pdf_score"    : 0.0,
            "tb_prediction": "Unknown"
        }

    patient_info  = extract_patient_info(text)
    spo2_values   = extract_spo2_values(text)
    lung_data     = extract_lung_function(text)
    test_results  = detect_test_results(text)
    medications   = find_medications(text)
    severity      = detect_severity(text)
    pdf_score     = calculate_pdf_score(
        test_results, medications,
        spo2_values, severity, lung_data
    )
    tb_prediction = get_tb_prediction(pdf_score, test_results)

    result = {
        "module"        : "pdf_analysis",
        "pdf_file"      : pdf_path,
        "pages"         : pages,
        "patient_info"  : patient_info,
        "spo2_values"   : spo2_values,
        "avg_spo2"      : round(
            sum(spo2_values) / len(spo2_values), 1
        ) if spo2_values else None,
        "lung_function" : lung_data,
        "test_results"  : test_results,
        "medications"   : medications,
        "severity"      : severity,
        "pdf_score"     : pdf_score,
        "risk_level"    : "High"   if pdf_score >= 0.6 else
                          "Medium" if pdf_score >= 0.3 else "Low",
        "tb_prediction" : tb_prediction
    }

    # ── Final Summary ──────────────────────────────────
    print(f"\n{'='*55}")
    print(f"  FINAL ANALYSIS SUMMARY")
    print(f"{'='*55}")
    print(f"  Patient Age    : {patient_info['age']}")
    print(f"  Gender         : {patient_info['gender']}")
    print(f"  Patient ID     : {patient_info['id']}")
    print(f"  Pages          : {pages}")
    print(f"  SpO2 Values    : {spo2_values}")
    print(f"  Avg SpO2       : {result['avg_spo2']}%")
    print(f"  FEV1           : {lung_data['fev1']}")
    print(f"  FVC            : {lung_data['fvc']}")
    print(f"  Lung Findings  : {lung_data['lung_findings']}")
    print(f"  Medications    : {medications}")
    print(f"  Severity       : {severity}")
    print(f"\n  Test Results:")
    for test, data in test_results.items():
        if data["found"]:
            print(
                f"    {test:<20}: "
                f"{data['result']}"
            )
            if data["detail"]:
                print(
                    f"    {'':20}  "
                    f"→ {data['detail']}"
                )
    print(f"\n{'='*55}")
    print(f"  PDF Risk Score : {pdf_score * 100:.1f}%")
    print(f"  Risk Level     : {result['risk_level']}")
    print(f"  TB PREDICTION  : {tb_prediction}")
    print(f"{'='*55}")
    print(f"\n  → PDF score feeds into TPS calculation")
    print(f"  → PDF contributes 10% weight to final TPS")

    return result

# ============================================================
# Run
# ============================================================
if len(sys.argv) > 1:
    pdf_path = sys.argv[1]
else:
    print("\n⚠️  No PDF provided!")
    print("Usage: python pdf_analysis.py your_report.pdf")
    sys.exit(0)

result = analyze_pdf(pdf_path)

os.makedirs("outputs", exist_ok=True)
with open("outputs/pdf_result.json", "w") as f:
    json.dump(result, f, indent=2)

print(f"\n✅ PDF Analysis Complete!")
print(f"   Result saved to outputs/pdf_result.json")
print(f"   Backend team can use this JSON directly!")