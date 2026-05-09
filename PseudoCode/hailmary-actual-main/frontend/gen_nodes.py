import json

nodes = {}

body_parts = ['Head', 'Chest', 'Abdomen', 'Back', 'Arms', 'Legs', 'Skin', 'Joints', 'Throat', 'General']
symptoms = {
    'Head': ['Headache', 'Dizziness', 'Vision issues', 'Confusion', 'Ringing in ears'],
    'Chest': ['Pain', 'Palpitations', 'Shortness of breath', 'Pressure', 'Cough'],
    'Abdomen': ['Nausea', 'Pain', 'Bloating', 'Cramps', 'Indigestion'],
    'Back': ['Lower back pain', 'Upper back pain', 'Stiffness', 'Numbness', 'Spasms'],
    'Arms': ['Weakness', 'Tingling', 'Pain', 'Swelling', 'Limited mobility'],
    'Legs': ['Swelling', 'Pain', 'Weakness', 'Cramping', 'Restlessness'],
    'Skin': ['Rash', 'Itching', 'Discoloration', 'Dryness', 'Lumps'],
    'Joints': ['Pain', 'Swelling', 'Stiffness', 'Redness', 'Warmth'],
    'Throat': ['Soreness', 'Difficulty swallowing', 'Hoarseness', 'Dryness', 'Swelling'],
    'General': ['Fatigue', 'Fever', 'Chills', 'Weight loss', 'Night sweats']
}

durations = ['Less than 24h', '1-3 days', '1 week', 'More than 1w']
severities = ['Mild', 'Moderate', 'Severe']

nodes['start'] = {
    'msg': 'Hello! I am your Health Assistant. Please select the area of concern.',
    'opts': {bp: f'bp_{bp}' for bp in body_parts[:5]}
}
nodes['start']['opts']['More...'] = 'start_2'

nodes['start_2'] = {
    'msg': 'Please select the area of concern.',
    'opts': {bp: f'bp_{bp}' for bp in body_parts[5:]}
}
nodes['start_2']['opts']['Back'] = 'start'

for bp in body_parts:
    symp_opts = {symp: f'symp_{bp}_{symp}' for symp in symptoms[bp]}
    symp_opts['Go back'] = 'start'
    nodes[f'bp_{bp}'] = {
        'msg': f'What specific symptom are you experiencing in your {bp.lower()}?',
        'opts': symp_opts
    }
    
    for symp in symptoms[bp]:
        dur_opts = {d: f'dur_{bp}_{symp}_{d}' for d in durations}
        dur_opts['Go back'] = f'bp_{bp}'
        nodes[f'symp_{bp}_{symp}'] = {
            'msg': f'How long have you been experiencing {symp.lower()}?',
            'opts': dur_opts
        }
        
        for d in durations:
            sev_opts = {s: f'sev_{bp}_{symp}_{d}_{s}' for s in severities}
            sev_opts['Go back'] = f'symp_{bp}_{symp}'
            nodes[f'dur_{bp}_{symp}_{d}'] = {
                'msg': f'How would you describe the severity?',
                'opts': sev_opts
            }
            
            for s in severities:
                if s == 'Severe':
                    action = 'Please seek emergency care immediately at the nearest facility.'
                elif s == 'Moderate':
                    action = 'Consider scheduling an appointment with a doctor soon.'
                else:
                    action = 'Monitor your symptoms, rest, and stay hydrated.'
                    
                nodes[f'sev_{bp}_{symp}_{d}_{s}'] = {
                    'msg': f'Based on your {s.lower()} {symp.lower()} for {d.lower()}:\\n{action}',
                    'opts': {'Start over': 'start', 'End Chat': 'end'}
                }

nodes['end'] = {
    'msg': 'Thank you for using the health assistant. Take care!',
    'opts': {'Restart': 'start'}
}

# Generate Dart file
dart_code = "// Generated Chatbot Nodes\n"
dart_code += f"// Total variations/states: {len(nodes)}\n\n"
dart_code += "final Map<String, Map<String, dynamic>> chatbotNodes = {\n"

for k, v in nodes.items():
    opts_str = ", ".join([f"'{ok}': '{ov}'" for ok, ov in v['opts'].items()])
    dart_code += f"  '{k}': {{\n"
    dart_code += f"    'msg': '{v['msg']}',\n"
    dart_code += f"    'opts': {{{opts_str}}},\n"
    dart_code += f"  }},\n"

dart_code += "};\n"

with open('lib/data/chatbot_data.dart', 'w', encoding='utf-8') as f:
    f.write(dart_code)

print(f"Generated {len(nodes)} nodes inside lib/data/chatbot_data.dart")
