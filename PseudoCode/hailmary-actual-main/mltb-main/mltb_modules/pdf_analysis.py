from __future__ import annotations

import re
from pathlib import Path

pdfplumber = None


MEDICATIONS = [
    "isoniazid", "inh", "rifampicin", "rifampin", "pyrazinamide",
    "ethambutol", "streptomycin", "levofloxacin", "moxifloxacin",
    "bedaquiline", "delamanid", "linezolid", "clofazimine", "hrze", "hrz",
]

NEGATIONS = ["no ", "not ", "absent", "without", "negative", "not detected", "no growth"]


def _extract_text(pdf_path: str) -> tuple[str, int]:
    global pdfplumber
    if pdfplumber is None:
        import pdfplumber as pdfplumber_module
        pdfplumber = pdfplumber_module
    path = Path(pdf_path)
    if not path.exists():
        raise FileNotFoundError(f"PDF file not found: {pdf_path}")
    text = ""
    with pdfplumber.open(str(path)) as pdf:
        for page in pdf.pages:
            text += (page.extract_text() or "") + "\n"
        return text, len(pdf.pages)


def _is_negated(line: str) -> bool:
    return any(term in line for term in NEGATIONS)


def _extract_medicines(text: str) -> list[dict]:
    medicines = []
    for line in text.splitlines():
        lower = line.lower()
        if _is_negated(lower):
            continue
        for med in MEDICATIONS:
            if med in lower:
                dosage_match = re.search(rf"{re.escape(med)}[^\n,;]*?(\d+(?:\.\d+)?\s*(?:mg|g|ml|tablet|tab)s?)", lower)
                timing = []
                for token in ["morning", "afternoon", "night", "evening", "daily", "weekly", "od", "bd", "tds"]:
                    if token in lower:
                        timing.append(token)
                item = {
                    "name": "isoniazid" if med == "inh" else med,
                    "dosage": dosage_match.group(1) if dosage_match else None,
                    "timing": "/".join(timing) if timing else None,
                }
                if item not in medicines:
                    medicines.append(item)
    return medicines


def _extract_values(text: str) -> dict:
    values = {}
    spo2 = [int(v) for v in re.findall(r"(?:spo2|oxygen saturation|o2 sat|saturation)\s*[:\-]?\s*(\d{2,3})\s*%?", text)]
    values["spo2_values"] = [v for v in sorted(set(spo2), reverse=True) if 50 <= v <= 100]
    values["avg_spo2"] = round(sum(values["spo2_values"]) / len(values["spo2_values"]), 1) if values["spo2_values"] else None

    for key, pattern in {
        "fev1": r"fev1\s*[:\-]?\s*(\d+\.?\d*)",
        "fvc": r"fvc\s*[:\-]?\s*(\d+\.?\d*)",
        "fev1_fvc_ratio": r"fev1\s*[\/\s]*fvc\s*(?:ratio)?\s*[:\-]?\s*(\d+\.?\d*)",
        "mantoux_mm": r"induration\s*(?:diameter)?\s*[:\-]?\s*(\d+)\s*mm",
    }.items():
        match = re.search(pattern, text)
        values[key] = float(match.group(1)) if match else None
    return values


def _extract_patient_info(text: str) -> dict:
    age = re.search(r"age\s*[:\-]?\s*(\d{1,3})", text)
    patient_id = re.search(r"(?:patient id|nikshay id)\s*[:\-]?\s*([a-z0-9\-]+)", text)
    gender = None
    if re.search(r"\b(female|woman|mrs)\b", text):
        gender = "Female"
    elif re.search(r"\b(male|man|mr)\b", text):
        gender = "Male"
    return {
        "age": int(age.group(1)) if age else None,
        "gender": gender,
        "external_id": patient_id.group(1).upper() if patient_id else None,
    }


def _test_result(text: str, name: str, keywords: list[str]) -> dict:
    found = any(keyword in text for keyword in keywords)
    result = None
    if found:
        relevant = "\n".join(line for line in text.splitlines() if any(keyword in line for keyword in keywords))
        if any(term in relevant for term in ["positive", "detected", "growth observed"]):
            result = "Positive"
        elif any(term in relevant for term in ["negative", "not detected", "no growth", "no afb"]):
            result = "Negative"
    return {"name": name, "found": found, "result": result}


def _severity(text: str) -> str | None:
    if any(term in text for term in ["severe", "advanced", "extensive", "cavitary", "mdr", "xdr"]):
        return "Severe"
    if any(term in text for term in ["moderate", "multiple lesions", "bilateral consolidation", "bilateral infiltration"]):
        return "Moderate"
    if any(term in text for term in ["mild", "minimal", "early stage", "limited", "unilateral"]):
        return "Mild"
    return None


def _score(test_results: dict, medicines: list[dict], values: dict, severity: str | None, text: str) -> float:
    score = 0.0
    positives = sum(1 for item in test_results.values() if item["result"] == "Positive")
    score += min(positives * 0.22, 0.55)
    if len(medicines) >= 2:
        score += 0.20
    elif medicines:
        score += 0.10
    avg_spo2 = values.get("avg_spo2")
    if avg_spo2 is not None and avg_spo2 < 90:
        score += 0.20
    elif avg_spo2 is not None and avg_spo2 < 94:
        score += 0.10
    if values.get("mantoux_mm") is not None and values["mantoux_mm"] >= 10:
        score += 0.15
    if severity == "Severe":
        score += 0.15
    elif severity == "Moderate":
        score += 0.10
    elif severity == "Mild":
        score += 0.05
    if any(term in text for term in ["consolidation", "infiltration", "cavitation", "opacity", "fibrosis"]):
        score += 0.08
    return round(min(score, 1.0) * 100, 2)


def analyze_pdf(pdf_path: str) -> dict:
    raw_text, pages = _extract_text(pdf_path)
    text = raw_text.lower()
    patient_info = _extract_patient_info(text)
    medicines = _extract_medicines(text)
    values = _extract_values(text)
    test_results = {
        "sputum": _test_result(text, "sputum", ["sputum", "afb", "acid fast bacilli", "mycobacterium"]),
        "bal": _test_result(text, "bal", ["bal", "bronchoalveolar", "lavage"]),
        "igra": _test_result(text, "igra", ["igra", "quantiferon", "interferon gamma"]),
        "mantoux": _test_result(text, "mantoux", ["mantoux", "tuberculin", "induration"]),
    }
    severity = _severity(text)
    report_score = _score(test_results, medicines, values, severity, text)
    positive_tests = sum(1 for item in test_results.values() if item["result"] == "Positive")
    prediction = "TB Positive" if report_score >= 60 or positive_tests >= 2 else "TB Suspected" if report_score >= 30 else "TB Negative"
    return {
        "pages": pages,
        "extracted_text": raw_text,
        "patient_info": patient_info,
        "medicines": medicines,
        "key_values": values,
        "test_results": test_results,
        "severity": severity,
        "report_score": report_score,
        "tb_prediction": prediction,
    }
