// Generated Chatbot Nodes
// Total variations/states: 863

final Map<String, Map<String, dynamic>> chatbotNodes = {
  'start': {
    'msg': 'Hello! I am your Health Assistant. Please select the area of concern.',
    'opts': {'Head': 'bp_Head', 'Chest': 'bp_Chest', 'Abdomen': 'bp_Abdomen', 'Back': 'bp_Back', 'Arms': 'bp_Arms', 'More...': 'start_2'},
  },
  'start_2': {
    'msg': 'Please select the area of concern.',
    'opts': {'Legs': 'bp_Legs', 'Skin': 'bp_Skin', 'Joints': 'bp_Joints', 'Throat': 'bp_Throat', 'General': 'bp_General', 'Back': 'start'},
  },
  'bp_Head': {
    'msg': 'What specific symptom are you experiencing in your head?',
    'opts': {'Headache': 'symp_Head_Headache', 'Dizziness': 'symp_Head_Dizziness', 'Vision issues': 'symp_Head_Vision issues', 'Confusion': 'symp_Head_Confusion', 'Ringing in ears': 'symp_Head_Ringing in ears', 'Go back': 'start'},
  },
  'symp_Head_Headache': {
    'msg': 'How long have you been experiencing headache?',
    'opts': {'Less than 24h': 'dur_Head_Headache_Less than 24h', '1-3 days': 'dur_Head_Headache_1-3 days', '1 week': 'dur_Head_Headache_1 week', 'More than 1w': 'dur_Head_Headache_More than 1w', 'Go back': 'bp_Head'},
  },
  'dur_Head_Headache_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Headache_Less than 24h_Mild', 'Moderate': 'sev_Head_Headache_Less than 24h_Moderate', 'Severe': 'sev_Head_Headache_Less than 24h_Severe', 'Go back': 'symp_Head_Headache'},
  },
  'sev_Head_Headache_Less than 24h_Mild': {
    'msg': 'Based on your mild headache for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_Less than 24h_Moderate': {
    'msg': 'Based on your moderate headache for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_Less than 24h_Severe': {
    'msg': 'Based on your severe headache for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Headache_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Headache_1-3 days_Mild', 'Moderate': 'sev_Head_Headache_1-3 days_Moderate', 'Severe': 'sev_Head_Headache_1-3 days_Severe', 'Go back': 'symp_Head_Headache'},
  },
  'sev_Head_Headache_1-3 days_Mild': {
    'msg': 'Based on your mild headache for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_1-3 days_Moderate': {
    'msg': 'Based on your moderate headache for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_1-3 days_Severe': {
    'msg': 'Based on your severe headache for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Headache_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Headache_1 week_Mild', 'Moderate': 'sev_Head_Headache_1 week_Moderate', 'Severe': 'sev_Head_Headache_1 week_Severe', 'Go back': 'symp_Head_Headache'},
  },
  'sev_Head_Headache_1 week_Mild': {
    'msg': 'Based on your mild headache for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_1 week_Moderate': {
    'msg': 'Based on your moderate headache for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_1 week_Severe': {
    'msg': 'Based on your severe headache for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Headache_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Headache_More than 1w_Mild', 'Moderate': 'sev_Head_Headache_More than 1w_Moderate', 'Severe': 'sev_Head_Headache_More than 1w_Severe', 'Go back': 'symp_Head_Headache'},
  },
  'sev_Head_Headache_More than 1w_Mild': {
    'msg': 'Based on your mild headache for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_More than 1w_Moderate': {
    'msg': 'Based on your moderate headache for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Headache_More than 1w_Severe': {
    'msg': 'Based on your severe headache for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Head_Dizziness': {
    'msg': 'How long have you been experiencing dizziness?',
    'opts': {'Less than 24h': 'dur_Head_Dizziness_Less than 24h', '1-3 days': 'dur_Head_Dizziness_1-3 days', '1 week': 'dur_Head_Dizziness_1 week', 'More than 1w': 'dur_Head_Dizziness_More than 1w', 'Go back': 'bp_Head'},
  },
  'dur_Head_Dizziness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Dizziness_Less than 24h_Mild', 'Moderate': 'sev_Head_Dizziness_Less than 24h_Moderate', 'Severe': 'sev_Head_Dizziness_Less than 24h_Severe', 'Go back': 'symp_Head_Dizziness'},
  },
  'sev_Head_Dizziness_Less than 24h_Mild': {
    'msg': 'Based on your mild dizziness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate dizziness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_Less than 24h_Severe': {
    'msg': 'Based on your severe dizziness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Dizziness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Dizziness_1-3 days_Mild', 'Moderate': 'sev_Head_Dizziness_1-3 days_Moderate', 'Severe': 'sev_Head_Dizziness_1-3 days_Severe', 'Go back': 'symp_Head_Dizziness'},
  },
  'sev_Head_Dizziness_1-3 days_Mild': {
    'msg': 'Based on your mild dizziness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_1-3 days_Moderate': {
    'msg': 'Based on your moderate dizziness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_1-3 days_Severe': {
    'msg': 'Based on your severe dizziness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Dizziness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Dizziness_1 week_Mild', 'Moderate': 'sev_Head_Dizziness_1 week_Moderate', 'Severe': 'sev_Head_Dizziness_1 week_Severe', 'Go back': 'symp_Head_Dizziness'},
  },
  'sev_Head_Dizziness_1 week_Mild': {
    'msg': 'Based on your mild dizziness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_1 week_Moderate': {
    'msg': 'Based on your moderate dizziness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_1 week_Severe': {
    'msg': 'Based on your severe dizziness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Dizziness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Dizziness_More than 1w_Mild', 'Moderate': 'sev_Head_Dizziness_More than 1w_Moderate', 'Severe': 'sev_Head_Dizziness_More than 1w_Severe', 'Go back': 'symp_Head_Dizziness'},
  },
  'sev_Head_Dizziness_More than 1w_Mild': {
    'msg': 'Based on your mild dizziness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_More than 1w_Moderate': {
    'msg': 'Based on your moderate dizziness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Dizziness_More than 1w_Severe': {
    'msg': 'Based on your severe dizziness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Head_Vision issues': {
    'msg': 'How long have you been experiencing vision issues?',
    'opts': {'Less than 24h': 'dur_Head_Vision issues_Less than 24h', '1-3 days': 'dur_Head_Vision issues_1-3 days', '1 week': 'dur_Head_Vision issues_1 week', 'More than 1w': 'dur_Head_Vision issues_More than 1w', 'Go back': 'bp_Head'},
  },
  'dur_Head_Vision issues_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Vision issues_Less than 24h_Mild', 'Moderate': 'sev_Head_Vision issues_Less than 24h_Moderate', 'Severe': 'sev_Head_Vision issues_Less than 24h_Severe', 'Go back': 'symp_Head_Vision issues'},
  },
  'sev_Head_Vision issues_Less than 24h_Mild': {
    'msg': 'Based on your mild vision issues for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_Less than 24h_Moderate': {
    'msg': 'Based on your moderate vision issues for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_Less than 24h_Severe': {
    'msg': 'Based on your severe vision issues for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Vision issues_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Vision issues_1-3 days_Mild', 'Moderate': 'sev_Head_Vision issues_1-3 days_Moderate', 'Severe': 'sev_Head_Vision issues_1-3 days_Severe', 'Go back': 'symp_Head_Vision issues'},
  },
  'sev_Head_Vision issues_1-3 days_Mild': {
    'msg': 'Based on your mild vision issues for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_1-3 days_Moderate': {
    'msg': 'Based on your moderate vision issues for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_1-3 days_Severe': {
    'msg': 'Based on your severe vision issues for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Vision issues_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Vision issues_1 week_Mild', 'Moderate': 'sev_Head_Vision issues_1 week_Moderate', 'Severe': 'sev_Head_Vision issues_1 week_Severe', 'Go back': 'symp_Head_Vision issues'},
  },
  'sev_Head_Vision issues_1 week_Mild': {
    'msg': 'Based on your mild vision issues for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_1 week_Moderate': {
    'msg': 'Based on your moderate vision issues for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_1 week_Severe': {
    'msg': 'Based on your severe vision issues for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Vision issues_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Vision issues_More than 1w_Mild', 'Moderate': 'sev_Head_Vision issues_More than 1w_Moderate', 'Severe': 'sev_Head_Vision issues_More than 1w_Severe', 'Go back': 'symp_Head_Vision issues'},
  },
  'sev_Head_Vision issues_More than 1w_Mild': {
    'msg': 'Based on your mild vision issues for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_More than 1w_Moderate': {
    'msg': 'Based on your moderate vision issues for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Vision issues_More than 1w_Severe': {
    'msg': 'Based on your severe vision issues for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Head_Confusion': {
    'msg': 'How long have you been experiencing confusion?',
    'opts': {'Less than 24h': 'dur_Head_Confusion_Less than 24h', '1-3 days': 'dur_Head_Confusion_1-3 days', '1 week': 'dur_Head_Confusion_1 week', 'More than 1w': 'dur_Head_Confusion_More than 1w', 'Go back': 'bp_Head'},
  },
  'dur_Head_Confusion_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Confusion_Less than 24h_Mild', 'Moderate': 'sev_Head_Confusion_Less than 24h_Moderate', 'Severe': 'sev_Head_Confusion_Less than 24h_Severe', 'Go back': 'symp_Head_Confusion'},
  },
  'sev_Head_Confusion_Less than 24h_Mild': {
    'msg': 'Based on your mild confusion for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_Less than 24h_Moderate': {
    'msg': 'Based on your moderate confusion for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_Less than 24h_Severe': {
    'msg': 'Based on your severe confusion for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Confusion_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Confusion_1-3 days_Mild', 'Moderate': 'sev_Head_Confusion_1-3 days_Moderate', 'Severe': 'sev_Head_Confusion_1-3 days_Severe', 'Go back': 'symp_Head_Confusion'},
  },
  'sev_Head_Confusion_1-3 days_Mild': {
    'msg': 'Based on your mild confusion for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_1-3 days_Moderate': {
    'msg': 'Based on your moderate confusion for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_1-3 days_Severe': {
    'msg': 'Based on your severe confusion for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Confusion_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Confusion_1 week_Mild', 'Moderate': 'sev_Head_Confusion_1 week_Moderate', 'Severe': 'sev_Head_Confusion_1 week_Severe', 'Go back': 'symp_Head_Confusion'},
  },
  'sev_Head_Confusion_1 week_Mild': {
    'msg': 'Based on your mild confusion for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_1 week_Moderate': {
    'msg': 'Based on your moderate confusion for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_1 week_Severe': {
    'msg': 'Based on your severe confusion for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Confusion_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Confusion_More than 1w_Mild', 'Moderate': 'sev_Head_Confusion_More than 1w_Moderate', 'Severe': 'sev_Head_Confusion_More than 1w_Severe', 'Go back': 'symp_Head_Confusion'},
  },
  'sev_Head_Confusion_More than 1w_Mild': {
    'msg': 'Based on your mild confusion for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_More than 1w_Moderate': {
    'msg': 'Based on your moderate confusion for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Confusion_More than 1w_Severe': {
    'msg': 'Based on your severe confusion for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Head_Ringing in ears': {
    'msg': 'How long have you been experiencing ringing in ears?',
    'opts': {'Less than 24h': 'dur_Head_Ringing in ears_Less than 24h', '1-3 days': 'dur_Head_Ringing in ears_1-3 days', '1 week': 'dur_Head_Ringing in ears_1 week', 'More than 1w': 'dur_Head_Ringing in ears_More than 1w', 'Go back': 'bp_Head'},
  },
  'dur_Head_Ringing in ears_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Ringing in ears_Less than 24h_Mild', 'Moderate': 'sev_Head_Ringing in ears_Less than 24h_Moderate', 'Severe': 'sev_Head_Ringing in ears_Less than 24h_Severe', 'Go back': 'symp_Head_Ringing in ears'},
  },
  'sev_Head_Ringing in ears_Less than 24h_Mild': {
    'msg': 'Based on your mild ringing in ears for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_Less than 24h_Moderate': {
    'msg': 'Based on your moderate ringing in ears for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_Less than 24h_Severe': {
    'msg': 'Based on your severe ringing in ears for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Ringing in ears_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Ringing in ears_1-3 days_Mild', 'Moderate': 'sev_Head_Ringing in ears_1-3 days_Moderate', 'Severe': 'sev_Head_Ringing in ears_1-3 days_Severe', 'Go back': 'symp_Head_Ringing in ears'},
  },
  'sev_Head_Ringing in ears_1-3 days_Mild': {
    'msg': 'Based on your mild ringing in ears for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_1-3 days_Moderate': {
    'msg': 'Based on your moderate ringing in ears for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_1-3 days_Severe': {
    'msg': 'Based on your severe ringing in ears for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Ringing in ears_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Ringing in ears_1 week_Mild', 'Moderate': 'sev_Head_Ringing in ears_1 week_Moderate', 'Severe': 'sev_Head_Ringing in ears_1 week_Severe', 'Go back': 'symp_Head_Ringing in ears'},
  },
  'sev_Head_Ringing in ears_1 week_Mild': {
    'msg': 'Based on your mild ringing in ears for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_1 week_Moderate': {
    'msg': 'Based on your moderate ringing in ears for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_1 week_Severe': {
    'msg': 'Based on your severe ringing in ears for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Head_Ringing in ears_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Head_Ringing in ears_More than 1w_Mild', 'Moderate': 'sev_Head_Ringing in ears_More than 1w_Moderate', 'Severe': 'sev_Head_Ringing in ears_More than 1w_Severe', 'Go back': 'symp_Head_Ringing in ears'},
  },
  'sev_Head_Ringing in ears_More than 1w_Mild': {
    'msg': 'Based on your mild ringing in ears for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_More than 1w_Moderate': {
    'msg': 'Based on your moderate ringing in ears for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Head_Ringing in ears_More than 1w_Severe': {
    'msg': 'Based on your severe ringing in ears for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Chest': {
    'msg': 'What specific symptom are you experiencing in your chest?',
    'opts': {'Pain': 'symp_Chest_Pain', 'Palpitations': 'symp_Chest_Palpitations', 'Shortness of breath': 'symp_Chest_Shortness of breath', 'Pressure': 'symp_Chest_Pressure', 'Cough': 'symp_Chest_Cough', 'Go back': 'start'},
  },
  'symp_Chest_Pain': {
    'msg': 'How long have you been experiencing pain?',
    'opts': {'Less than 24h': 'dur_Chest_Pain_Less than 24h', '1-3 days': 'dur_Chest_Pain_1-3 days', '1 week': 'dur_Chest_Pain_1 week', 'More than 1w': 'dur_Chest_Pain_More than 1w', 'Go back': 'bp_Chest'},
  },
  'dur_Chest_Pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pain_Less than 24h_Mild', 'Moderate': 'sev_Chest_Pain_Less than 24h_Moderate', 'Severe': 'sev_Chest_Pain_Less than 24h_Severe', 'Go back': 'symp_Chest_Pain'},
  },
  'sev_Chest_Pain_Less than 24h_Mild': {
    'msg': 'Based on your mild pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_Less than 24h_Severe': {
    'msg': 'Based on your severe pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pain_1-3 days_Mild', 'Moderate': 'sev_Chest_Pain_1-3 days_Moderate', 'Severe': 'sev_Chest_Pain_1-3 days_Severe', 'Go back': 'symp_Chest_Pain'},
  },
  'sev_Chest_Pain_1-3 days_Mild': {
    'msg': 'Based on your mild pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_1-3 days_Severe': {
    'msg': 'Based on your severe pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pain_1 week_Mild', 'Moderate': 'sev_Chest_Pain_1 week_Moderate', 'Severe': 'sev_Chest_Pain_1 week_Severe', 'Go back': 'symp_Chest_Pain'},
  },
  'sev_Chest_Pain_1 week_Mild': {
    'msg': 'Based on your mild pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_1 week_Moderate': {
    'msg': 'Based on your moderate pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_1 week_Severe': {
    'msg': 'Based on your severe pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pain_More than 1w_Mild', 'Moderate': 'sev_Chest_Pain_More than 1w_Moderate', 'Severe': 'sev_Chest_Pain_More than 1w_Severe', 'Go back': 'symp_Chest_Pain'},
  },
  'sev_Chest_Pain_More than 1w_Mild': {
    'msg': 'Based on your mild pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pain_More than 1w_Severe': {
    'msg': 'Based on your severe pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Chest_Palpitations': {
    'msg': 'How long have you been experiencing palpitations?',
    'opts': {'Less than 24h': 'dur_Chest_Palpitations_Less than 24h', '1-3 days': 'dur_Chest_Palpitations_1-3 days', '1 week': 'dur_Chest_Palpitations_1 week', 'More than 1w': 'dur_Chest_Palpitations_More than 1w', 'Go back': 'bp_Chest'},
  },
  'dur_Chest_Palpitations_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Palpitations_Less than 24h_Mild', 'Moderate': 'sev_Chest_Palpitations_Less than 24h_Moderate', 'Severe': 'sev_Chest_Palpitations_Less than 24h_Severe', 'Go back': 'symp_Chest_Palpitations'},
  },
  'sev_Chest_Palpitations_Less than 24h_Mild': {
    'msg': 'Based on your mild palpitations for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_Less than 24h_Moderate': {
    'msg': 'Based on your moderate palpitations for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_Less than 24h_Severe': {
    'msg': 'Based on your severe palpitations for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Palpitations_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Palpitations_1-3 days_Mild', 'Moderate': 'sev_Chest_Palpitations_1-3 days_Moderate', 'Severe': 'sev_Chest_Palpitations_1-3 days_Severe', 'Go back': 'symp_Chest_Palpitations'},
  },
  'sev_Chest_Palpitations_1-3 days_Mild': {
    'msg': 'Based on your mild palpitations for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_1-3 days_Moderate': {
    'msg': 'Based on your moderate palpitations for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_1-3 days_Severe': {
    'msg': 'Based on your severe palpitations for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Palpitations_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Palpitations_1 week_Mild', 'Moderate': 'sev_Chest_Palpitations_1 week_Moderate', 'Severe': 'sev_Chest_Palpitations_1 week_Severe', 'Go back': 'symp_Chest_Palpitations'},
  },
  'sev_Chest_Palpitations_1 week_Mild': {
    'msg': 'Based on your mild palpitations for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_1 week_Moderate': {
    'msg': 'Based on your moderate palpitations for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_1 week_Severe': {
    'msg': 'Based on your severe palpitations for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Palpitations_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Palpitations_More than 1w_Mild', 'Moderate': 'sev_Chest_Palpitations_More than 1w_Moderate', 'Severe': 'sev_Chest_Palpitations_More than 1w_Severe', 'Go back': 'symp_Chest_Palpitations'},
  },
  'sev_Chest_Palpitations_More than 1w_Mild': {
    'msg': 'Based on your mild palpitations for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_More than 1w_Moderate': {
    'msg': 'Based on your moderate palpitations for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Palpitations_More than 1w_Severe': {
    'msg': 'Based on your severe palpitations for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Chest_Shortness of breath': {
    'msg': 'How long have you been experiencing shortness of breath?',
    'opts': {'Less than 24h': 'dur_Chest_Shortness of breath_Less than 24h', '1-3 days': 'dur_Chest_Shortness of breath_1-3 days', '1 week': 'dur_Chest_Shortness of breath_1 week', 'More than 1w': 'dur_Chest_Shortness of breath_More than 1w', 'Go back': 'bp_Chest'},
  },
  'dur_Chest_Shortness of breath_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Shortness of breath_Less than 24h_Mild', 'Moderate': 'sev_Chest_Shortness of breath_Less than 24h_Moderate', 'Severe': 'sev_Chest_Shortness of breath_Less than 24h_Severe', 'Go back': 'symp_Chest_Shortness of breath'},
  },
  'sev_Chest_Shortness of breath_Less than 24h_Mild': {
    'msg': 'Based on your mild shortness of breath for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_Less than 24h_Moderate': {
    'msg': 'Based on your moderate shortness of breath for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_Less than 24h_Severe': {
    'msg': 'Based on your severe shortness of breath for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Shortness of breath_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Shortness of breath_1-3 days_Mild', 'Moderate': 'sev_Chest_Shortness of breath_1-3 days_Moderate', 'Severe': 'sev_Chest_Shortness of breath_1-3 days_Severe', 'Go back': 'symp_Chest_Shortness of breath'},
  },
  'sev_Chest_Shortness of breath_1-3 days_Mild': {
    'msg': 'Based on your mild shortness of breath for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_1-3 days_Moderate': {
    'msg': 'Based on your moderate shortness of breath for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_1-3 days_Severe': {
    'msg': 'Based on your severe shortness of breath for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Shortness of breath_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Shortness of breath_1 week_Mild', 'Moderate': 'sev_Chest_Shortness of breath_1 week_Moderate', 'Severe': 'sev_Chest_Shortness of breath_1 week_Severe', 'Go back': 'symp_Chest_Shortness of breath'},
  },
  'sev_Chest_Shortness of breath_1 week_Mild': {
    'msg': 'Based on your mild shortness of breath for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_1 week_Moderate': {
    'msg': 'Based on your moderate shortness of breath for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_1 week_Severe': {
    'msg': 'Based on your severe shortness of breath for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Shortness of breath_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Shortness of breath_More than 1w_Mild', 'Moderate': 'sev_Chest_Shortness of breath_More than 1w_Moderate', 'Severe': 'sev_Chest_Shortness of breath_More than 1w_Severe', 'Go back': 'symp_Chest_Shortness of breath'},
  },
  'sev_Chest_Shortness of breath_More than 1w_Mild': {
    'msg': 'Based on your mild shortness of breath for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_More than 1w_Moderate': {
    'msg': 'Based on your moderate shortness of breath for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Shortness of breath_More than 1w_Severe': {
    'msg': 'Based on your severe shortness of breath for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Chest_Pressure': {
    'msg': 'How long have you been experiencing pressure?',
    'opts': {'Less than 24h': 'dur_Chest_Pressure_Less than 24h', '1-3 days': 'dur_Chest_Pressure_1-3 days', '1 week': 'dur_Chest_Pressure_1 week', 'More than 1w': 'dur_Chest_Pressure_More than 1w', 'Go back': 'bp_Chest'},
  },
  'dur_Chest_Pressure_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pressure_Less than 24h_Mild', 'Moderate': 'sev_Chest_Pressure_Less than 24h_Moderate', 'Severe': 'sev_Chest_Pressure_Less than 24h_Severe', 'Go back': 'symp_Chest_Pressure'},
  },
  'sev_Chest_Pressure_Less than 24h_Mild': {
    'msg': 'Based on your mild pressure for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pressure for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_Less than 24h_Severe': {
    'msg': 'Based on your severe pressure for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pressure_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pressure_1-3 days_Mild', 'Moderate': 'sev_Chest_Pressure_1-3 days_Moderate', 'Severe': 'sev_Chest_Pressure_1-3 days_Severe', 'Go back': 'symp_Chest_Pressure'},
  },
  'sev_Chest_Pressure_1-3 days_Mild': {
    'msg': 'Based on your mild pressure for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_1-3 days_Moderate': {
    'msg': 'Based on your moderate pressure for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_1-3 days_Severe': {
    'msg': 'Based on your severe pressure for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pressure_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pressure_1 week_Mild', 'Moderate': 'sev_Chest_Pressure_1 week_Moderate', 'Severe': 'sev_Chest_Pressure_1 week_Severe', 'Go back': 'symp_Chest_Pressure'},
  },
  'sev_Chest_Pressure_1 week_Mild': {
    'msg': 'Based on your mild pressure for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_1 week_Moderate': {
    'msg': 'Based on your moderate pressure for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_1 week_Severe': {
    'msg': 'Based on your severe pressure for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Pressure_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Pressure_More than 1w_Mild', 'Moderate': 'sev_Chest_Pressure_More than 1w_Moderate', 'Severe': 'sev_Chest_Pressure_More than 1w_Severe', 'Go back': 'symp_Chest_Pressure'},
  },
  'sev_Chest_Pressure_More than 1w_Mild': {
    'msg': 'Based on your mild pressure for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_More than 1w_Moderate': {
    'msg': 'Based on your moderate pressure for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Pressure_More than 1w_Severe': {
    'msg': 'Based on your severe pressure for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Chest_Cough': {
    'msg': 'How long have you been experiencing cough?',
    'opts': {'Less than 24h': 'dur_Chest_Cough_Less than 24h', '1-3 days': 'dur_Chest_Cough_1-3 days', '1 week': 'dur_Chest_Cough_1 week', 'More than 1w': 'dur_Chest_Cough_More than 1w', 'Go back': 'bp_Chest'},
  },
  'dur_Chest_Cough_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Cough_Less than 24h_Mild', 'Moderate': 'sev_Chest_Cough_Less than 24h_Moderate', 'Severe': 'sev_Chest_Cough_Less than 24h_Severe', 'Go back': 'symp_Chest_Cough'},
  },
  'sev_Chest_Cough_Less than 24h_Mild': {
    'msg': 'Based on your mild cough for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_Less than 24h_Moderate': {
    'msg': 'Based on your moderate cough for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_Less than 24h_Severe': {
    'msg': 'Based on your severe cough for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Cough_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Cough_1-3 days_Mild', 'Moderate': 'sev_Chest_Cough_1-3 days_Moderate', 'Severe': 'sev_Chest_Cough_1-3 days_Severe', 'Go back': 'symp_Chest_Cough'},
  },
  'sev_Chest_Cough_1-3 days_Mild': {
    'msg': 'Based on your mild cough for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_1-3 days_Moderate': {
    'msg': 'Based on your moderate cough for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_1-3 days_Severe': {
    'msg': 'Based on your severe cough for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Cough_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Cough_1 week_Mild', 'Moderate': 'sev_Chest_Cough_1 week_Moderate', 'Severe': 'sev_Chest_Cough_1 week_Severe', 'Go back': 'symp_Chest_Cough'},
  },
  'sev_Chest_Cough_1 week_Mild': {
    'msg': 'Based on your mild cough for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_1 week_Moderate': {
    'msg': 'Based on your moderate cough for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_1 week_Severe': {
    'msg': 'Based on your severe cough for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Chest_Cough_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Chest_Cough_More than 1w_Mild', 'Moderate': 'sev_Chest_Cough_More than 1w_Moderate', 'Severe': 'sev_Chest_Cough_More than 1w_Severe', 'Go back': 'symp_Chest_Cough'},
  },
  'sev_Chest_Cough_More than 1w_Mild': {
    'msg': 'Based on your mild cough for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_More than 1w_Moderate': {
    'msg': 'Based on your moderate cough for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Chest_Cough_More than 1w_Severe': {
    'msg': 'Based on your severe cough for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Abdomen': {
    'msg': 'What specific symptom are you experiencing in your abdomen?',
    'opts': {'Nausea': 'symp_Abdomen_Nausea', 'Pain': 'symp_Abdomen_Pain', 'Bloating': 'symp_Abdomen_Bloating', 'Cramps': 'symp_Abdomen_Cramps', 'Indigestion': 'symp_Abdomen_Indigestion', 'Go back': 'start'},
  },
  'symp_Abdomen_Nausea': {
    'msg': 'How long have you been experiencing nausea?',
    'opts': {'Less than 24h': 'dur_Abdomen_Nausea_Less than 24h', '1-3 days': 'dur_Abdomen_Nausea_1-3 days', '1 week': 'dur_Abdomen_Nausea_1 week', 'More than 1w': 'dur_Abdomen_Nausea_More than 1w', 'Go back': 'bp_Abdomen'},
  },
  'dur_Abdomen_Nausea_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Nausea_Less than 24h_Mild', 'Moderate': 'sev_Abdomen_Nausea_Less than 24h_Moderate', 'Severe': 'sev_Abdomen_Nausea_Less than 24h_Severe', 'Go back': 'symp_Abdomen_Nausea'},
  },
  'sev_Abdomen_Nausea_Less than 24h_Mild': {
    'msg': 'Based on your mild nausea for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_Less than 24h_Moderate': {
    'msg': 'Based on your moderate nausea for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_Less than 24h_Severe': {
    'msg': 'Based on your severe nausea for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Nausea_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Nausea_1-3 days_Mild', 'Moderate': 'sev_Abdomen_Nausea_1-3 days_Moderate', 'Severe': 'sev_Abdomen_Nausea_1-3 days_Severe', 'Go back': 'symp_Abdomen_Nausea'},
  },
  'sev_Abdomen_Nausea_1-3 days_Mild': {
    'msg': 'Based on your mild nausea for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_1-3 days_Moderate': {
    'msg': 'Based on your moderate nausea for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_1-3 days_Severe': {
    'msg': 'Based on your severe nausea for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Nausea_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Nausea_1 week_Mild', 'Moderate': 'sev_Abdomen_Nausea_1 week_Moderate', 'Severe': 'sev_Abdomen_Nausea_1 week_Severe', 'Go back': 'symp_Abdomen_Nausea'},
  },
  'sev_Abdomen_Nausea_1 week_Mild': {
    'msg': 'Based on your mild nausea for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_1 week_Moderate': {
    'msg': 'Based on your moderate nausea for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_1 week_Severe': {
    'msg': 'Based on your severe nausea for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Nausea_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Nausea_More than 1w_Mild', 'Moderate': 'sev_Abdomen_Nausea_More than 1w_Moderate', 'Severe': 'sev_Abdomen_Nausea_More than 1w_Severe', 'Go back': 'symp_Abdomen_Nausea'},
  },
  'sev_Abdomen_Nausea_More than 1w_Mild': {
    'msg': 'Based on your mild nausea for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_More than 1w_Moderate': {
    'msg': 'Based on your moderate nausea for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Nausea_More than 1w_Severe': {
    'msg': 'Based on your severe nausea for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Abdomen_Pain': {
    'msg': 'How long have you been experiencing pain?',
    'opts': {'Less than 24h': 'dur_Abdomen_Pain_Less than 24h', '1-3 days': 'dur_Abdomen_Pain_1-3 days', '1 week': 'dur_Abdomen_Pain_1 week', 'More than 1w': 'dur_Abdomen_Pain_More than 1w', 'Go back': 'bp_Abdomen'},
  },
  'dur_Abdomen_Pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Pain_Less than 24h_Mild', 'Moderate': 'sev_Abdomen_Pain_Less than 24h_Moderate', 'Severe': 'sev_Abdomen_Pain_Less than 24h_Severe', 'Go back': 'symp_Abdomen_Pain'},
  },
  'sev_Abdomen_Pain_Less than 24h_Mild': {
    'msg': 'Based on your mild pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_Less than 24h_Severe': {
    'msg': 'Based on your severe pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Pain_1-3 days_Mild', 'Moderate': 'sev_Abdomen_Pain_1-3 days_Moderate', 'Severe': 'sev_Abdomen_Pain_1-3 days_Severe', 'Go back': 'symp_Abdomen_Pain'},
  },
  'sev_Abdomen_Pain_1-3 days_Mild': {
    'msg': 'Based on your mild pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_1-3 days_Severe': {
    'msg': 'Based on your severe pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Pain_1 week_Mild', 'Moderate': 'sev_Abdomen_Pain_1 week_Moderate', 'Severe': 'sev_Abdomen_Pain_1 week_Severe', 'Go back': 'symp_Abdomen_Pain'},
  },
  'sev_Abdomen_Pain_1 week_Mild': {
    'msg': 'Based on your mild pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_1 week_Moderate': {
    'msg': 'Based on your moderate pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_1 week_Severe': {
    'msg': 'Based on your severe pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Pain_More than 1w_Mild', 'Moderate': 'sev_Abdomen_Pain_More than 1w_Moderate', 'Severe': 'sev_Abdomen_Pain_More than 1w_Severe', 'Go back': 'symp_Abdomen_Pain'},
  },
  'sev_Abdomen_Pain_More than 1w_Mild': {
    'msg': 'Based on your mild pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Pain_More than 1w_Severe': {
    'msg': 'Based on your severe pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Abdomen_Bloating': {
    'msg': 'How long have you been experiencing bloating?',
    'opts': {'Less than 24h': 'dur_Abdomen_Bloating_Less than 24h', '1-3 days': 'dur_Abdomen_Bloating_1-3 days', '1 week': 'dur_Abdomen_Bloating_1 week', 'More than 1w': 'dur_Abdomen_Bloating_More than 1w', 'Go back': 'bp_Abdomen'},
  },
  'dur_Abdomen_Bloating_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Bloating_Less than 24h_Mild', 'Moderate': 'sev_Abdomen_Bloating_Less than 24h_Moderate', 'Severe': 'sev_Abdomen_Bloating_Less than 24h_Severe', 'Go back': 'symp_Abdomen_Bloating'},
  },
  'sev_Abdomen_Bloating_Less than 24h_Mild': {
    'msg': 'Based on your mild bloating for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_Less than 24h_Moderate': {
    'msg': 'Based on your moderate bloating for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_Less than 24h_Severe': {
    'msg': 'Based on your severe bloating for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Bloating_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Bloating_1-3 days_Mild', 'Moderate': 'sev_Abdomen_Bloating_1-3 days_Moderate', 'Severe': 'sev_Abdomen_Bloating_1-3 days_Severe', 'Go back': 'symp_Abdomen_Bloating'},
  },
  'sev_Abdomen_Bloating_1-3 days_Mild': {
    'msg': 'Based on your mild bloating for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_1-3 days_Moderate': {
    'msg': 'Based on your moderate bloating for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_1-3 days_Severe': {
    'msg': 'Based on your severe bloating for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Bloating_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Bloating_1 week_Mild', 'Moderate': 'sev_Abdomen_Bloating_1 week_Moderate', 'Severe': 'sev_Abdomen_Bloating_1 week_Severe', 'Go back': 'symp_Abdomen_Bloating'},
  },
  'sev_Abdomen_Bloating_1 week_Mild': {
    'msg': 'Based on your mild bloating for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_1 week_Moderate': {
    'msg': 'Based on your moderate bloating for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_1 week_Severe': {
    'msg': 'Based on your severe bloating for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Bloating_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Bloating_More than 1w_Mild', 'Moderate': 'sev_Abdomen_Bloating_More than 1w_Moderate', 'Severe': 'sev_Abdomen_Bloating_More than 1w_Severe', 'Go back': 'symp_Abdomen_Bloating'},
  },
  'sev_Abdomen_Bloating_More than 1w_Mild': {
    'msg': 'Based on your mild bloating for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_More than 1w_Moderate': {
    'msg': 'Based on your moderate bloating for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Bloating_More than 1w_Severe': {
    'msg': 'Based on your severe bloating for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Abdomen_Cramps': {
    'msg': 'How long have you been experiencing cramps?',
    'opts': {'Less than 24h': 'dur_Abdomen_Cramps_Less than 24h', '1-3 days': 'dur_Abdomen_Cramps_1-3 days', '1 week': 'dur_Abdomen_Cramps_1 week', 'More than 1w': 'dur_Abdomen_Cramps_More than 1w', 'Go back': 'bp_Abdomen'},
  },
  'dur_Abdomen_Cramps_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Cramps_Less than 24h_Mild', 'Moderate': 'sev_Abdomen_Cramps_Less than 24h_Moderate', 'Severe': 'sev_Abdomen_Cramps_Less than 24h_Severe', 'Go back': 'symp_Abdomen_Cramps'},
  },
  'sev_Abdomen_Cramps_Less than 24h_Mild': {
    'msg': 'Based on your mild cramps for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_Less than 24h_Moderate': {
    'msg': 'Based on your moderate cramps for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_Less than 24h_Severe': {
    'msg': 'Based on your severe cramps for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Cramps_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Cramps_1-3 days_Mild', 'Moderate': 'sev_Abdomen_Cramps_1-3 days_Moderate', 'Severe': 'sev_Abdomen_Cramps_1-3 days_Severe', 'Go back': 'symp_Abdomen_Cramps'},
  },
  'sev_Abdomen_Cramps_1-3 days_Mild': {
    'msg': 'Based on your mild cramps for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_1-3 days_Moderate': {
    'msg': 'Based on your moderate cramps for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_1-3 days_Severe': {
    'msg': 'Based on your severe cramps for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Cramps_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Cramps_1 week_Mild', 'Moderate': 'sev_Abdomen_Cramps_1 week_Moderate', 'Severe': 'sev_Abdomen_Cramps_1 week_Severe', 'Go back': 'symp_Abdomen_Cramps'},
  },
  'sev_Abdomen_Cramps_1 week_Mild': {
    'msg': 'Based on your mild cramps for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_1 week_Moderate': {
    'msg': 'Based on your moderate cramps for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_1 week_Severe': {
    'msg': 'Based on your severe cramps for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Cramps_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Cramps_More than 1w_Mild', 'Moderate': 'sev_Abdomen_Cramps_More than 1w_Moderate', 'Severe': 'sev_Abdomen_Cramps_More than 1w_Severe', 'Go back': 'symp_Abdomen_Cramps'},
  },
  'sev_Abdomen_Cramps_More than 1w_Mild': {
    'msg': 'Based on your mild cramps for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_More than 1w_Moderate': {
    'msg': 'Based on your moderate cramps for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Cramps_More than 1w_Severe': {
    'msg': 'Based on your severe cramps for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Abdomen_Indigestion': {
    'msg': 'How long have you been experiencing indigestion?',
    'opts': {'Less than 24h': 'dur_Abdomen_Indigestion_Less than 24h', '1-3 days': 'dur_Abdomen_Indigestion_1-3 days', '1 week': 'dur_Abdomen_Indigestion_1 week', 'More than 1w': 'dur_Abdomen_Indigestion_More than 1w', 'Go back': 'bp_Abdomen'},
  },
  'dur_Abdomen_Indigestion_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Indigestion_Less than 24h_Mild', 'Moderate': 'sev_Abdomen_Indigestion_Less than 24h_Moderate', 'Severe': 'sev_Abdomen_Indigestion_Less than 24h_Severe', 'Go back': 'symp_Abdomen_Indigestion'},
  },
  'sev_Abdomen_Indigestion_Less than 24h_Mild': {
    'msg': 'Based on your mild indigestion for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_Less than 24h_Moderate': {
    'msg': 'Based on your moderate indigestion for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_Less than 24h_Severe': {
    'msg': 'Based on your severe indigestion for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Indigestion_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Indigestion_1-3 days_Mild', 'Moderate': 'sev_Abdomen_Indigestion_1-3 days_Moderate', 'Severe': 'sev_Abdomen_Indigestion_1-3 days_Severe', 'Go back': 'symp_Abdomen_Indigestion'},
  },
  'sev_Abdomen_Indigestion_1-3 days_Mild': {
    'msg': 'Based on your mild indigestion for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_1-3 days_Moderate': {
    'msg': 'Based on your moderate indigestion for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_1-3 days_Severe': {
    'msg': 'Based on your severe indigestion for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Indigestion_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Indigestion_1 week_Mild', 'Moderate': 'sev_Abdomen_Indigestion_1 week_Moderate', 'Severe': 'sev_Abdomen_Indigestion_1 week_Severe', 'Go back': 'symp_Abdomen_Indigestion'},
  },
  'sev_Abdomen_Indigestion_1 week_Mild': {
    'msg': 'Based on your mild indigestion for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_1 week_Moderate': {
    'msg': 'Based on your moderate indigestion for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_1 week_Severe': {
    'msg': 'Based on your severe indigestion for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Abdomen_Indigestion_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Abdomen_Indigestion_More than 1w_Mild', 'Moderate': 'sev_Abdomen_Indigestion_More than 1w_Moderate', 'Severe': 'sev_Abdomen_Indigestion_More than 1w_Severe', 'Go back': 'symp_Abdomen_Indigestion'},
  },
  'sev_Abdomen_Indigestion_More than 1w_Mild': {
    'msg': 'Based on your mild indigestion for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_More than 1w_Moderate': {
    'msg': 'Based on your moderate indigestion for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Abdomen_Indigestion_More than 1w_Severe': {
    'msg': 'Based on your severe indigestion for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Back': {
    'msg': 'What specific symptom are you experiencing in your back?',
    'opts': {'Lower back pain': 'symp_Back_Lower back pain', 'Upper back pain': 'symp_Back_Upper back pain', 'Stiffness': 'symp_Back_Stiffness', 'Numbness': 'symp_Back_Numbness', 'Spasms': 'symp_Back_Spasms', 'Go back': 'start'},
  },
  'symp_Back_Lower back pain': {
    'msg': 'How long have you been experiencing lower back pain?',
    'opts': {'Less than 24h': 'dur_Back_Lower back pain_Less than 24h', '1-3 days': 'dur_Back_Lower back pain_1-3 days', '1 week': 'dur_Back_Lower back pain_1 week', 'More than 1w': 'dur_Back_Lower back pain_More than 1w', 'Go back': 'bp_Back'},
  },
  'dur_Back_Lower back pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Lower back pain_Less than 24h_Mild', 'Moderate': 'sev_Back_Lower back pain_Less than 24h_Moderate', 'Severe': 'sev_Back_Lower back pain_Less than 24h_Severe', 'Go back': 'symp_Back_Lower back pain'},
  },
  'sev_Back_Lower back pain_Less than 24h_Mild': {
    'msg': 'Based on your mild lower back pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate lower back pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_Less than 24h_Severe': {
    'msg': 'Based on your severe lower back pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Lower back pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Lower back pain_1-3 days_Mild', 'Moderate': 'sev_Back_Lower back pain_1-3 days_Moderate', 'Severe': 'sev_Back_Lower back pain_1-3 days_Severe', 'Go back': 'symp_Back_Lower back pain'},
  },
  'sev_Back_Lower back pain_1-3 days_Mild': {
    'msg': 'Based on your mild lower back pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate lower back pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_1-3 days_Severe': {
    'msg': 'Based on your severe lower back pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Lower back pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Lower back pain_1 week_Mild', 'Moderate': 'sev_Back_Lower back pain_1 week_Moderate', 'Severe': 'sev_Back_Lower back pain_1 week_Severe', 'Go back': 'symp_Back_Lower back pain'},
  },
  'sev_Back_Lower back pain_1 week_Mild': {
    'msg': 'Based on your mild lower back pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_1 week_Moderate': {
    'msg': 'Based on your moderate lower back pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_1 week_Severe': {
    'msg': 'Based on your severe lower back pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Lower back pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Lower back pain_More than 1w_Mild', 'Moderate': 'sev_Back_Lower back pain_More than 1w_Moderate', 'Severe': 'sev_Back_Lower back pain_More than 1w_Severe', 'Go back': 'symp_Back_Lower back pain'},
  },
  'sev_Back_Lower back pain_More than 1w_Mild': {
    'msg': 'Based on your mild lower back pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate lower back pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Lower back pain_More than 1w_Severe': {
    'msg': 'Based on your severe lower back pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Back_Upper back pain': {
    'msg': 'How long have you been experiencing upper back pain?',
    'opts': {'Less than 24h': 'dur_Back_Upper back pain_Less than 24h', '1-3 days': 'dur_Back_Upper back pain_1-3 days', '1 week': 'dur_Back_Upper back pain_1 week', 'More than 1w': 'dur_Back_Upper back pain_More than 1w', 'Go back': 'bp_Back'},
  },
  'dur_Back_Upper back pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Upper back pain_Less than 24h_Mild', 'Moderate': 'sev_Back_Upper back pain_Less than 24h_Moderate', 'Severe': 'sev_Back_Upper back pain_Less than 24h_Severe', 'Go back': 'symp_Back_Upper back pain'},
  },
  'sev_Back_Upper back pain_Less than 24h_Mild': {
    'msg': 'Based on your mild upper back pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate upper back pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_Less than 24h_Severe': {
    'msg': 'Based on your severe upper back pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Upper back pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Upper back pain_1-3 days_Mild', 'Moderate': 'sev_Back_Upper back pain_1-3 days_Moderate', 'Severe': 'sev_Back_Upper back pain_1-3 days_Severe', 'Go back': 'symp_Back_Upper back pain'},
  },
  'sev_Back_Upper back pain_1-3 days_Mild': {
    'msg': 'Based on your mild upper back pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate upper back pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_1-3 days_Severe': {
    'msg': 'Based on your severe upper back pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Upper back pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Upper back pain_1 week_Mild', 'Moderate': 'sev_Back_Upper back pain_1 week_Moderate', 'Severe': 'sev_Back_Upper back pain_1 week_Severe', 'Go back': 'symp_Back_Upper back pain'},
  },
  'sev_Back_Upper back pain_1 week_Mild': {
    'msg': 'Based on your mild upper back pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_1 week_Moderate': {
    'msg': 'Based on your moderate upper back pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_1 week_Severe': {
    'msg': 'Based on your severe upper back pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Upper back pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Upper back pain_More than 1w_Mild', 'Moderate': 'sev_Back_Upper back pain_More than 1w_Moderate', 'Severe': 'sev_Back_Upper back pain_More than 1w_Severe', 'Go back': 'symp_Back_Upper back pain'},
  },
  'sev_Back_Upper back pain_More than 1w_Mild': {
    'msg': 'Based on your mild upper back pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate upper back pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Upper back pain_More than 1w_Severe': {
    'msg': 'Based on your severe upper back pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Back_Stiffness': {
    'msg': 'How long have you been experiencing stiffness?',
    'opts': {'Less than 24h': 'dur_Back_Stiffness_Less than 24h', '1-3 days': 'dur_Back_Stiffness_1-3 days', '1 week': 'dur_Back_Stiffness_1 week', 'More than 1w': 'dur_Back_Stiffness_More than 1w', 'Go back': 'bp_Back'},
  },
  'dur_Back_Stiffness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Stiffness_Less than 24h_Mild', 'Moderate': 'sev_Back_Stiffness_Less than 24h_Moderate', 'Severe': 'sev_Back_Stiffness_Less than 24h_Severe', 'Go back': 'symp_Back_Stiffness'},
  },
  'sev_Back_Stiffness_Less than 24h_Mild': {
    'msg': 'Based on your mild stiffness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate stiffness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_Less than 24h_Severe': {
    'msg': 'Based on your severe stiffness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Stiffness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Stiffness_1-3 days_Mild', 'Moderate': 'sev_Back_Stiffness_1-3 days_Moderate', 'Severe': 'sev_Back_Stiffness_1-3 days_Severe', 'Go back': 'symp_Back_Stiffness'},
  },
  'sev_Back_Stiffness_1-3 days_Mild': {
    'msg': 'Based on your mild stiffness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_1-3 days_Moderate': {
    'msg': 'Based on your moderate stiffness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_1-3 days_Severe': {
    'msg': 'Based on your severe stiffness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Stiffness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Stiffness_1 week_Mild', 'Moderate': 'sev_Back_Stiffness_1 week_Moderate', 'Severe': 'sev_Back_Stiffness_1 week_Severe', 'Go back': 'symp_Back_Stiffness'},
  },
  'sev_Back_Stiffness_1 week_Mild': {
    'msg': 'Based on your mild stiffness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_1 week_Moderate': {
    'msg': 'Based on your moderate stiffness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_1 week_Severe': {
    'msg': 'Based on your severe stiffness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Stiffness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Stiffness_More than 1w_Mild', 'Moderate': 'sev_Back_Stiffness_More than 1w_Moderate', 'Severe': 'sev_Back_Stiffness_More than 1w_Severe', 'Go back': 'symp_Back_Stiffness'},
  },
  'sev_Back_Stiffness_More than 1w_Mild': {
    'msg': 'Based on your mild stiffness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_More than 1w_Moderate': {
    'msg': 'Based on your moderate stiffness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Stiffness_More than 1w_Severe': {
    'msg': 'Based on your severe stiffness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Back_Numbness': {
    'msg': 'How long have you been experiencing numbness?',
    'opts': {'Less than 24h': 'dur_Back_Numbness_Less than 24h', '1-3 days': 'dur_Back_Numbness_1-3 days', '1 week': 'dur_Back_Numbness_1 week', 'More than 1w': 'dur_Back_Numbness_More than 1w', 'Go back': 'bp_Back'},
  },
  'dur_Back_Numbness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Numbness_Less than 24h_Mild', 'Moderate': 'sev_Back_Numbness_Less than 24h_Moderate', 'Severe': 'sev_Back_Numbness_Less than 24h_Severe', 'Go back': 'symp_Back_Numbness'},
  },
  'sev_Back_Numbness_Less than 24h_Mild': {
    'msg': 'Based on your mild numbness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate numbness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_Less than 24h_Severe': {
    'msg': 'Based on your severe numbness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Numbness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Numbness_1-3 days_Mild', 'Moderate': 'sev_Back_Numbness_1-3 days_Moderate', 'Severe': 'sev_Back_Numbness_1-3 days_Severe', 'Go back': 'symp_Back_Numbness'},
  },
  'sev_Back_Numbness_1-3 days_Mild': {
    'msg': 'Based on your mild numbness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_1-3 days_Moderate': {
    'msg': 'Based on your moderate numbness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_1-3 days_Severe': {
    'msg': 'Based on your severe numbness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Numbness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Numbness_1 week_Mild', 'Moderate': 'sev_Back_Numbness_1 week_Moderate', 'Severe': 'sev_Back_Numbness_1 week_Severe', 'Go back': 'symp_Back_Numbness'},
  },
  'sev_Back_Numbness_1 week_Mild': {
    'msg': 'Based on your mild numbness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_1 week_Moderate': {
    'msg': 'Based on your moderate numbness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_1 week_Severe': {
    'msg': 'Based on your severe numbness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Numbness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Numbness_More than 1w_Mild', 'Moderate': 'sev_Back_Numbness_More than 1w_Moderate', 'Severe': 'sev_Back_Numbness_More than 1w_Severe', 'Go back': 'symp_Back_Numbness'},
  },
  'sev_Back_Numbness_More than 1w_Mild': {
    'msg': 'Based on your mild numbness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_More than 1w_Moderate': {
    'msg': 'Based on your moderate numbness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Numbness_More than 1w_Severe': {
    'msg': 'Based on your severe numbness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Back_Spasms': {
    'msg': 'How long have you been experiencing spasms?',
    'opts': {'Less than 24h': 'dur_Back_Spasms_Less than 24h', '1-3 days': 'dur_Back_Spasms_1-3 days', '1 week': 'dur_Back_Spasms_1 week', 'More than 1w': 'dur_Back_Spasms_More than 1w', 'Go back': 'bp_Back'},
  },
  'dur_Back_Spasms_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Spasms_Less than 24h_Mild', 'Moderate': 'sev_Back_Spasms_Less than 24h_Moderate', 'Severe': 'sev_Back_Spasms_Less than 24h_Severe', 'Go back': 'symp_Back_Spasms'},
  },
  'sev_Back_Spasms_Less than 24h_Mild': {
    'msg': 'Based on your mild spasms for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_Less than 24h_Moderate': {
    'msg': 'Based on your moderate spasms for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_Less than 24h_Severe': {
    'msg': 'Based on your severe spasms for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Spasms_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Spasms_1-3 days_Mild', 'Moderate': 'sev_Back_Spasms_1-3 days_Moderate', 'Severe': 'sev_Back_Spasms_1-3 days_Severe', 'Go back': 'symp_Back_Spasms'},
  },
  'sev_Back_Spasms_1-3 days_Mild': {
    'msg': 'Based on your mild spasms for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_1-3 days_Moderate': {
    'msg': 'Based on your moderate spasms for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_1-3 days_Severe': {
    'msg': 'Based on your severe spasms for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Spasms_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Spasms_1 week_Mild', 'Moderate': 'sev_Back_Spasms_1 week_Moderate', 'Severe': 'sev_Back_Spasms_1 week_Severe', 'Go back': 'symp_Back_Spasms'},
  },
  'sev_Back_Spasms_1 week_Mild': {
    'msg': 'Based on your mild spasms for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_1 week_Moderate': {
    'msg': 'Based on your moderate spasms for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_1 week_Severe': {
    'msg': 'Based on your severe spasms for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Back_Spasms_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Back_Spasms_More than 1w_Mild', 'Moderate': 'sev_Back_Spasms_More than 1w_Moderate', 'Severe': 'sev_Back_Spasms_More than 1w_Severe', 'Go back': 'symp_Back_Spasms'},
  },
  'sev_Back_Spasms_More than 1w_Mild': {
    'msg': 'Based on your mild spasms for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_More than 1w_Moderate': {
    'msg': 'Based on your moderate spasms for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Back_Spasms_More than 1w_Severe': {
    'msg': 'Based on your severe spasms for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Arms': {
    'msg': 'What specific symptom are you experiencing in your arms?',
    'opts': {'Weakness': 'symp_Arms_Weakness', 'Tingling': 'symp_Arms_Tingling', 'Pain': 'symp_Arms_Pain', 'Swelling': 'symp_Arms_Swelling', 'Limited mobility': 'symp_Arms_Limited mobility', 'Go back': 'start'},
  },
  'symp_Arms_Weakness': {
    'msg': 'How long have you been experiencing weakness?',
    'opts': {'Less than 24h': 'dur_Arms_Weakness_Less than 24h', '1-3 days': 'dur_Arms_Weakness_1-3 days', '1 week': 'dur_Arms_Weakness_1 week', 'More than 1w': 'dur_Arms_Weakness_More than 1w', 'Go back': 'bp_Arms'},
  },
  'dur_Arms_Weakness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Weakness_Less than 24h_Mild', 'Moderate': 'sev_Arms_Weakness_Less than 24h_Moderate', 'Severe': 'sev_Arms_Weakness_Less than 24h_Severe', 'Go back': 'symp_Arms_Weakness'},
  },
  'sev_Arms_Weakness_Less than 24h_Mild': {
    'msg': 'Based on your mild weakness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate weakness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_Less than 24h_Severe': {
    'msg': 'Based on your severe weakness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Weakness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Weakness_1-3 days_Mild', 'Moderate': 'sev_Arms_Weakness_1-3 days_Moderate', 'Severe': 'sev_Arms_Weakness_1-3 days_Severe', 'Go back': 'symp_Arms_Weakness'},
  },
  'sev_Arms_Weakness_1-3 days_Mild': {
    'msg': 'Based on your mild weakness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_1-3 days_Moderate': {
    'msg': 'Based on your moderate weakness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_1-3 days_Severe': {
    'msg': 'Based on your severe weakness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Weakness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Weakness_1 week_Mild', 'Moderate': 'sev_Arms_Weakness_1 week_Moderate', 'Severe': 'sev_Arms_Weakness_1 week_Severe', 'Go back': 'symp_Arms_Weakness'},
  },
  'sev_Arms_Weakness_1 week_Mild': {
    'msg': 'Based on your mild weakness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_1 week_Moderate': {
    'msg': 'Based on your moderate weakness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_1 week_Severe': {
    'msg': 'Based on your severe weakness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Weakness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Weakness_More than 1w_Mild', 'Moderate': 'sev_Arms_Weakness_More than 1w_Moderate', 'Severe': 'sev_Arms_Weakness_More than 1w_Severe', 'Go back': 'symp_Arms_Weakness'},
  },
  'sev_Arms_Weakness_More than 1w_Mild': {
    'msg': 'Based on your mild weakness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_More than 1w_Moderate': {
    'msg': 'Based on your moderate weakness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Weakness_More than 1w_Severe': {
    'msg': 'Based on your severe weakness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Arms_Tingling': {
    'msg': 'How long have you been experiencing tingling?',
    'opts': {'Less than 24h': 'dur_Arms_Tingling_Less than 24h', '1-3 days': 'dur_Arms_Tingling_1-3 days', '1 week': 'dur_Arms_Tingling_1 week', 'More than 1w': 'dur_Arms_Tingling_More than 1w', 'Go back': 'bp_Arms'},
  },
  'dur_Arms_Tingling_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Tingling_Less than 24h_Mild', 'Moderate': 'sev_Arms_Tingling_Less than 24h_Moderate', 'Severe': 'sev_Arms_Tingling_Less than 24h_Severe', 'Go back': 'symp_Arms_Tingling'},
  },
  'sev_Arms_Tingling_Less than 24h_Mild': {
    'msg': 'Based on your mild tingling for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_Less than 24h_Moderate': {
    'msg': 'Based on your moderate tingling for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_Less than 24h_Severe': {
    'msg': 'Based on your severe tingling for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Tingling_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Tingling_1-3 days_Mild', 'Moderate': 'sev_Arms_Tingling_1-3 days_Moderate', 'Severe': 'sev_Arms_Tingling_1-3 days_Severe', 'Go back': 'symp_Arms_Tingling'},
  },
  'sev_Arms_Tingling_1-3 days_Mild': {
    'msg': 'Based on your mild tingling for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_1-3 days_Moderate': {
    'msg': 'Based on your moderate tingling for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_1-3 days_Severe': {
    'msg': 'Based on your severe tingling for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Tingling_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Tingling_1 week_Mild', 'Moderate': 'sev_Arms_Tingling_1 week_Moderate', 'Severe': 'sev_Arms_Tingling_1 week_Severe', 'Go back': 'symp_Arms_Tingling'},
  },
  'sev_Arms_Tingling_1 week_Mild': {
    'msg': 'Based on your mild tingling for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_1 week_Moderate': {
    'msg': 'Based on your moderate tingling for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_1 week_Severe': {
    'msg': 'Based on your severe tingling for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Tingling_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Tingling_More than 1w_Mild', 'Moderate': 'sev_Arms_Tingling_More than 1w_Moderate', 'Severe': 'sev_Arms_Tingling_More than 1w_Severe', 'Go back': 'symp_Arms_Tingling'},
  },
  'sev_Arms_Tingling_More than 1w_Mild': {
    'msg': 'Based on your mild tingling for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_More than 1w_Moderate': {
    'msg': 'Based on your moderate tingling for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Tingling_More than 1w_Severe': {
    'msg': 'Based on your severe tingling for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Arms_Pain': {
    'msg': 'How long have you been experiencing pain?',
    'opts': {'Less than 24h': 'dur_Arms_Pain_Less than 24h', '1-3 days': 'dur_Arms_Pain_1-3 days', '1 week': 'dur_Arms_Pain_1 week', 'More than 1w': 'dur_Arms_Pain_More than 1w', 'Go back': 'bp_Arms'},
  },
  'dur_Arms_Pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Pain_Less than 24h_Mild', 'Moderate': 'sev_Arms_Pain_Less than 24h_Moderate', 'Severe': 'sev_Arms_Pain_Less than 24h_Severe', 'Go back': 'symp_Arms_Pain'},
  },
  'sev_Arms_Pain_Less than 24h_Mild': {
    'msg': 'Based on your mild pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_Less than 24h_Severe': {
    'msg': 'Based on your severe pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Pain_1-3 days_Mild', 'Moderate': 'sev_Arms_Pain_1-3 days_Moderate', 'Severe': 'sev_Arms_Pain_1-3 days_Severe', 'Go back': 'symp_Arms_Pain'},
  },
  'sev_Arms_Pain_1-3 days_Mild': {
    'msg': 'Based on your mild pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_1-3 days_Severe': {
    'msg': 'Based on your severe pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Pain_1 week_Mild', 'Moderate': 'sev_Arms_Pain_1 week_Moderate', 'Severe': 'sev_Arms_Pain_1 week_Severe', 'Go back': 'symp_Arms_Pain'},
  },
  'sev_Arms_Pain_1 week_Mild': {
    'msg': 'Based on your mild pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_1 week_Moderate': {
    'msg': 'Based on your moderate pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_1 week_Severe': {
    'msg': 'Based on your severe pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Pain_More than 1w_Mild', 'Moderate': 'sev_Arms_Pain_More than 1w_Moderate', 'Severe': 'sev_Arms_Pain_More than 1w_Severe', 'Go back': 'symp_Arms_Pain'},
  },
  'sev_Arms_Pain_More than 1w_Mild': {
    'msg': 'Based on your mild pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Pain_More than 1w_Severe': {
    'msg': 'Based on your severe pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Arms_Swelling': {
    'msg': 'How long have you been experiencing swelling?',
    'opts': {'Less than 24h': 'dur_Arms_Swelling_Less than 24h', '1-3 days': 'dur_Arms_Swelling_1-3 days', '1 week': 'dur_Arms_Swelling_1 week', 'More than 1w': 'dur_Arms_Swelling_More than 1w', 'Go back': 'bp_Arms'},
  },
  'dur_Arms_Swelling_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Swelling_Less than 24h_Mild', 'Moderate': 'sev_Arms_Swelling_Less than 24h_Moderate', 'Severe': 'sev_Arms_Swelling_Less than 24h_Severe', 'Go back': 'symp_Arms_Swelling'},
  },
  'sev_Arms_Swelling_Less than 24h_Mild': {
    'msg': 'Based on your mild swelling for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_Less than 24h_Moderate': {
    'msg': 'Based on your moderate swelling for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_Less than 24h_Severe': {
    'msg': 'Based on your severe swelling for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Swelling_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Swelling_1-3 days_Mild', 'Moderate': 'sev_Arms_Swelling_1-3 days_Moderate', 'Severe': 'sev_Arms_Swelling_1-3 days_Severe', 'Go back': 'symp_Arms_Swelling'},
  },
  'sev_Arms_Swelling_1-3 days_Mild': {
    'msg': 'Based on your mild swelling for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_1-3 days_Moderate': {
    'msg': 'Based on your moderate swelling for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_1-3 days_Severe': {
    'msg': 'Based on your severe swelling for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Swelling_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Swelling_1 week_Mild', 'Moderate': 'sev_Arms_Swelling_1 week_Moderate', 'Severe': 'sev_Arms_Swelling_1 week_Severe', 'Go back': 'symp_Arms_Swelling'},
  },
  'sev_Arms_Swelling_1 week_Mild': {
    'msg': 'Based on your mild swelling for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_1 week_Moderate': {
    'msg': 'Based on your moderate swelling for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_1 week_Severe': {
    'msg': 'Based on your severe swelling for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Swelling_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Swelling_More than 1w_Mild', 'Moderate': 'sev_Arms_Swelling_More than 1w_Moderate', 'Severe': 'sev_Arms_Swelling_More than 1w_Severe', 'Go back': 'symp_Arms_Swelling'},
  },
  'sev_Arms_Swelling_More than 1w_Mild': {
    'msg': 'Based on your mild swelling for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_More than 1w_Moderate': {
    'msg': 'Based on your moderate swelling for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Swelling_More than 1w_Severe': {
    'msg': 'Based on your severe swelling for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Arms_Limited mobility': {
    'msg': 'How long have you been experiencing limited mobility?',
    'opts': {'Less than 24h': 'dur_Arms_Limited mobility_Less than 24h', '1-3 days': 'dur_Arms_Limited mobility_1-3 days', '1 week': 'dur_Arms_Limited mobility_1 week', 'More than 1w': 'dur_Arms_Limited mobility_More than 1w', 'Go back': 'bp_Arms'},
  },
  'dur_Arms_Limited mobility_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Limited mobility_Less than 24h_Mild', 'Moderate': 'sev_Arms_Limited mobility_Less than 24h_Moderate', 'Severe': 'sev_Arms_Limited mobility_Less than 24h_Severe', 'Go back': 'symp_Arms_Limited mobility'},
  },
  'sev_Arms_Limited mobility_Less than 24h_Mild': {
    'msg': 'Based on your mild limited mobility for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_Less than 24h_Moderate': {
    'msg': 'Based on your moderate limited mobility for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_Less than 24h_Severe': {
    'msg': 'Based on your severe limited mobility for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Limited mobility_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Limited mobility_1-3 days_Mild', 'Moderate': 'sev_Arms_Limited mobility_1-3 days_Moderate', 'Severe': 'sev_Arms_Limited mobility_1-3 days_Severe', 'Go back': 'symp_Arms_Limited mobility'},
  },
  'sev_Arms_Limited mobility_1-3 days_Mild': {
    'msg': 'Based on your mild limited mobility for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_1-3 days_Moderate': {
    'msg': 'Based on your moderate limited mobility for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_1-3 days_Severe': {
    'msg': 'Based on your severe limited mobility for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Limited mobility_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Limited mobility_1 week_Mild', 'Moderate': 'sev_Arms_Limited mobility_1 week_Moderate', 'Severe': 'sev_Arms_Limited mobility_1 week_Severe', 'Go back': 'symp_Arms_Limited mobility'},
  },
  'sev_Arms_Limited mobility_1 week_Mild': {
    'msg': 'Based on your mild limited mobility for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_1 week_Moderate': {
    'msg': 'Based on your moderate limited mobility for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_1 week_Severe': {
    'msg': 'Based on your severe limited mobility for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Arms_Limited mobility_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Arms_Limited mobility_More than 1w_Mild', 'Moderate': 'sev_Arms_Limited mobility_More than 1w_Moderate', 'Severe': 'sev_Arms_Limited mobility_More than 1w_Severe', 'Go back': 'symp_Arms_Limited mobility'},
  },
  'sev_Arms_Limited mobility_More than 1w_Mild': {
    'msg': 'Based on your mild limited mobility for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_More than 1w_Moderate': {
    'msg': 'Based on your moderate limited mobility for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Arms_Limited mobility_More than 1w_Severe': {
    'msg': 'Based on your severe limited mobility for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Legs': {
    'msg': 'What specific symptom are you experiencing in your legs?',
    'opts': {'Swelling': 'symp_Legs_Swelling', 'Pain': 'symp_Legs_Pain', 'Weakness': 'symp_Legs_Weakness', 'Cramping': 'symp_Legs_Cramping', 'Restlessness': 'symp_Legs_Restlessness', 'Go back': 'start'},
  },
  'symp_Legs_Swelling': {
    'msg': 'How long have you been experiencing swelling?',
    'opts': {'Less than 24h': 'dur_Legs_Swelling_Less than 24h', '1-3 days': 'dur_Legs_Swelling_1-3 days', '1 week': 'dur_Legs_Swelling_1 week', 'More than 1w': 'dur_Legs_Swelling_More than 1w', 'Go back': 'bp_Legs'},
  },
  'dur_Legs_Swelling_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Swelling_Less than 24h_Mild', 'Moderate': 'sev_Legs_Swelling_Less than 24h_Moderate', 'Severe': 'sev_Legs_Swelling_Less than 24h_Severe', 'Go back': 'symp_Legs_Swelling'},
  },
  'sev_Legs_Swelling_Less than 24h_Mild': {
    'msg': 'Based on your mild swelling for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_Less than 24h_Moderate': {
    'msg': 'Based on your moderate swelling for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_Less than 24h_Severe': {
    'msg': 'Based on your severe swelling for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Swelling_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Swelling_1-3 days_Mild', 'Moderate': 'sev_Legs_Swelling_1-3 days_Moderate', 'Severe': 'sev_Legs_Swelling_1-3 days_Severe', 'Go back': 'symp_Legs_Swelling'},
  },
  'sev_Legs_Swelling_1-3 days_Mild': {
    'msg': 'Based on your mild swelling for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_1-3 days_Moderate': {
    'msg': 'Based on your moderate swelling for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_1-3 days_Severe': {
    'msg': 'Based on your severe swelling for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Swelling_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Swelling_1 week_Mild', 'Moderate': 'sev_Legs_Swelling_1 week_Moderate', 'Severe': 'sev_Legs_Swelling_1 week_Severe', 'Go back': 'symp_Legs_Swelling'},
  },
  'sev_Legs_Swelling_1 week_Mild': {
    'msg': 'Based on your mild swelling for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_1 week_Moderate': {
    'msg': 'Based on your moderate swelling for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_1 week_Severe': {
    'msg': 'Based on your severe swelling for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Swelling_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Swelling_More than 1w_Mild', 'Moderate': 'sev_Legs_Swelling_More than 1w_Moderate', 'Severe': 'sev_Legs_Swelling_More than 1w_Severe', 'Go back': 'symp_Legs_Swelling'},
  },
  'sev_Legs_Swelling_More than 1w_Mild': {
    'msg': 'Based on your mild swelling for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_More than 1w_Moderate': {
    'msg': 'Based on your moderate swelling for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Swelling_More than 1w_Severe': {
    'msg': 'Based on your severe swelling for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Legs_Pain': {
    'msg': 'How long have you been experiencing pain?',
    'opts': {'Less than 24h': 'dur_Legs_Pain_Less than 24h', '1-3 days': 'dur_Legs_Pain_1-3 days', '1 week': 'dur_Legs_Pain_1 week', 'More than 1w': 'dur_Legs_Pain_More than 1w', 'Go back': 'bp_Legs'},
  },
  'dur_Legs_Pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Pain_Less than 24h_Mild', 'Moderate': 'sev_Legs_Pain_Less than 24h_Moderate', 'Severe': 'sev_Legs_Pain_Less than 24h_Severe', 'Go back': 'symp_Legs_Pain'},
  },
  'sev_Legs_Pain_Less than 24h_Mild': {
    'msg': 'Based on your mild pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_Less than 24h_Severe': {
    'msg': 'Based on your severe pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Pain_1-3 days_Mild', 'Moderate': 'sev_Legs_Pain_1-3 days_Moderate', 'Severe': 'sev_Legs_Pain_1-3 days_Severe', 'Go back': 'symp_Legs_Pain'},
  },
  'sev_Legs_Pain_1-3 days_Mild': {
    'msg': 'Based on your mild pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_1-3 days_Severe': {
    'msg': 'Based on your severe pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Pain_1 week_Mild', 'Moderate': 'sev_Legs_Pain_1 week_Moderate', 'Severe': 'sev_Legs_Pain_1 week_Severe', 'Go back': 'symp_Legs_Pain'},
  },
  'sev_Legs_Pain_1 week_Mild': {
    'msg': 'Based on your mild pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_1 week_Moderate': {
    'msg': 'Based on your moderate pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_1 week_Severe': {
    'msg': 'Based on your severe pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Pain_More than 1w_Mild', 'Moderate': 'sev_Legs_Pain_More than 1w_Moderate', 'Severe': 'sev_Legs_Pain_More than 1w_Severe', 'Go back': 'symp_Legs_Pain'},
  },
  'sev_Legs_Pain_More than 1w_Mild': {
    'msg': 'Based on your mild pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Pain_More than 1w_Severe': {
    'msg': 'Based on your severe pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Legs_Weakness': {
    'msg': 'How long have you been experiencing weakness?',
    'opts': {'Less than 24h': 'dur_Legs_Weakness_Less than 24h', '1-3 days': 'dur_Legs_Weakness_1-3 days', '1 week': 'dur_Legs_Weakness_1 week', 'More than 1w': 'dur_Legs_Weakness_More than 1w', 'Go back': 'bp_Legs'},
  },
  'dur_Legs_Weakness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Weakness_Less than 24h_Mild', 'Moderate': 'sev_Legs_Weakness_Less than 24h_Moderate', 'Severe': 'sev_Legs_Weakness_Less than 24h_Severe', 'Go back': 'symp_Legs_Weakness'},
  },
  'sev_Legs_Weakness_Less than 24h_Mild': {
    'msg': 'Based on your mild weakness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate weakness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_Less than 24h_Severe': {
    'msg': 'Based on your severe weakness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Weakness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Weakness_1-3 days_Mild', 'Moderate': 'sev_Legs_Weakness_1-3 days_Moderate', 'Severe': 'sev_Legs_Weakness_1-3 days_Severe', 'Go back': 'symp_Legs_Weakness'},
  },
  'sev_Legs_Weakness_1-3 days_Mild': {
    'msg': 'Based on your mild weakness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_1-3 days_Moderate': {
    'msg': 'Based on your moderate weakness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_1-3 days_Severe': {
    'msg': 'Based on your severe weakness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Weakness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Weakness_1 week_Mild', 'Moderate': 'sev_Legs_Weakness_1 week_Moderate', 'Severe': 'sev_Legs_Weakness_1 week_Severe', 'Go back': 'symp_Legs_Weakness'},
  },
  'sev_Legs_Weakness_1 week_Mild': {
    'msg': 'Based on your mild weakness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_1 week_Moderate': {
    'msg': 'Based on your moderate weakness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_1 week_Severe': {
    'msg': 'Based on your severe weakness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Weakness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Weakness_More than 1w_Mild', 'Moderate': 'sev_Legs_Weakness_More than 1w_Moderate', 'Severe': 'sev_Legs_Weakness_More than 1w_Severe', 'Go back': 'symp_Legs_Weakness'},
  },
  'sev_Legs_Weakness_More than 1w_Mild': {
    'msg': 'Based on your mild weakness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_More than 1w_Moderate': {
    'msg': 'Based on your moderate weakness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Weakness_More than 1w_Severe': {
    'msg': 'Based on your severe weakness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Legs_Cramping': {
    'msg': 'How long have you been experiencing cramping?',
    'opts': {'Less than 24h': 'dur_Legs_Cramping_Less than 24h', '1-3 days': 'dur_Legs_Cramping_1-3 days', '1 week': 'dur_Legs_Cramping_1 week', 'More than 1w': 'dur_Legs_Cramping_More than 1w', 'Go back': 'bp_Legs'},
  },
  'dur_Legs_Cramping_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Cramping_Less than 24h_Mild', 'Moderate': 'sev_Legs_Cramping_Less than 24h_Moderate', 'Severe': 'sev_Legs_Cramping_Less than 24h_Severe', 'Go back': 'symp_Legs_Cramping'},
  },
  'sev_Legs_Cramping_Less than 24h_Mild': {
    'msg': 'Based on your mild cramping for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_Less than 24h_Moderate': {
    'msg': 'Based on your moderate cramping for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_Less than 24h_Severe': {
    'msg': 'Based on your severe cramping for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Cramping_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Cramping_1-3 days_Mild', 'Moderate': 'sev_Legs_Cramping_1-3 days_Moderate', 'Severe': 'sev_Legs_Cramping_1-3 days_Severe', 'Go back': 'symp_Legs_Cramping'},
  },
  'sev_Legs_Cramping_1-3 days_Mild': {
    'msg': 'Based on your mild cramping for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_1-3 days_Moderate': {
    'msg': 'Based on your moderate cramping for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_1-3 days_Severe': {
    'msg': 'Based on your severe cramping for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Cramping_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Cramping_1 week_Mild', 'Moderate': 'sev_Legs_Cramping_1 week_Moderate', 'Severe': 'sev_Legs_Cramping_1 week_Severe', 'Go back': 'symp_Legs_Cramping'},
  },
  'sev_Legs_Cramping_1 week_Mild': {
    'msg': 'Based on your mild cramping for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_1 week_Moderate': {
    'msg': 'Based on your moderate cramping for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_1 week_Severe': {
    'msg': 'Based on your severe cramping for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Cramping_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Cramping_More than 1w_Mild', 'Moderate': 'sev_Legs_Cramping_More than 1w_Moderate', 'Severe': 'sev_Legs_Cramping_More than 1w_Severe', 'Go back': 'symp_Legs_Cramping'},
  },
  'sev_Legs_Cramping_More than 1w_Mild': {
    'msg': 'Based on your mild cramping for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_More than 1w_Moderate': {
    'msg': 'Based on your moderate cramping for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Cramping_More than 1w_Severe': {
    'msg': 'Based on your severe cramping for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Legs_Restlessness': {
    'msg': 'How long have you been experiencing restlessness?',
    'opts': {'Less than 24h': 'dur_Legs_Restlessness_Less than 24h', '1-3 days': 'dur_Legs_Restlessness_1-3 days', '1 week': 'dur_Legs_Restlessness_1 week', 'More than 1w': 'dur_Legs_Restlessness_More than 1w', 'Go back': 'bp_Legs'},
  },
  'dur_Legs_Restlessness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Restlessness_Less than 24h_Mild', 'Moderate': 'sev_Legs_Restlessness_Less than 24h_Moderate', 'Severe': 'sev_Legs_Restlessness_Less than 24h_Severe', 'Go back': 'symp_Legs_Restlessness'},
  },
  'sev_Legs_Restlessness_Less than 24h_Mild': {
    'msg': 'Based on your mild restlessness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate restlessness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_Less than 24h_Severe': {
    'msg': 'Based on your severe restlessness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Restlessness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Restlessness_1-3 days_Mild', 'Moderate': 'sev_Legs_Restlessness_1-3 days_Moderate', 'Severe': 'sev_Legs_Restlessness_1-3 days_Severe', 'Go back': 'symp_Legs_Restlessness'},
  },
  'sev_Legs_Restlessness_1-3 days_Mild': {
    'msg': 'Based on your mild restlessness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_1-3 days_Moderate': {
    'msg': 'Based on your moderate restlessness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_1-3 days_Severe': {
    'msg': 'Based on your severe restlessness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Restlessness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Restlessness_1 week_Mild', 'Moderate': 'sev_Legs_Restlessness_1 week_Moderate', 'Severe': 'sev_Legs_Restlessness_1 week_Severe', 'Go back': 'symp_Legs_Restlessness'},
  },
  'sev_Legs_Restlessness_1 week_Mild': {
    'msg': 'Based on your mild restlessness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_1 week_Moderate': {
    'msg': 'Based on your moderate restlessness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_1 week_Severe': {
    'msg': 'Based on your severe restlessness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Legs_Restlessness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Legs_Restlessness_More than 1w_Mild', 'Moderate': 'sev_Legs_Restlessness_More than 1w_Moderate', 'Severe': 'sev_Legs_Restlessness_More than 1w_Severe', 'Go back': 'symp_Legs_Restlessness'},
  },
  'sev_Legs_Restlessness_More than 1w_Mild': {
    'msg': 'Based on your mild restlessness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_More than 1w_Moderate': {
    'msg': 'Based on your moderate restlessness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Legs_Restlessness_More than 1w_Severe': {
    'msg': 'Based on your severe restlessness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Skin': {
    'msg': 'What specific symptom are you experiencing in your skin?',
    'opts': {'Rash': 'symp_Skin_Rash', 'Itching': 'symp_Skin_Itching', 'Discoloration': 'symp_Skin_Discoloration', 'Dryness': 'symp_Skin_Dryness', 'Lumps': 'symp_Skin_Lumps', 'Go back': 'start'},
  },
  'symp_Skin_Rash': {
    'msg': 'How long have you been experiencing rash?',
    'opts': {'Less than 24h': 'dur_Skin_Rash_Less than 24h', '1-3 days': 'dur_Skin_Rash_1-3 days', '1 week': 'dur_Skin_Rash_1 week', 'More than 1w': 'dur_Skin_Rash_More than 1w', 'Go back': 'bp_Skin'},
  },
  'dur_Skin_Rash_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Rash_Less than 24h_Mild', 'Moderate': 'sev_Skin_Rash_Less than 24h_Moderate', 'Severe': 'sev_Skin_Rash_Less than 24h_Severe', 'Go back': 'symp_Skin_Rash'},
  },
  'sev_Skin_Rash_Less than 24h_Mild': {
    'msg': 'Based on your mild rash for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_Less than 24h_Moderate': {
    'msg': 'Based on your moderate rash for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_Less than 24h_Severe': {
    'msg': 'Based on your severe rash for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Rash_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Rash_1-3 days_Mild', 'Moderate': 'sev_Skin_Rash_1-3 days_Moderate', 'Severe': 'sev_Skin_Rash_1-3 days_Severe', 'Go back': 'symp_Skin_Rash'},
  },
  'sev_Skin_Rash_1-3 days_Mild': {
    'msg': 'Based on your mild rash for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_1-3 days_Moderate': {
    'msg': 'Based on your moderate rash for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_1-3 days_Severe': {
    'msg': 'Based on your severe rash for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Rash_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Rash_1 week_Mild', 'Moderate': 'sev_Skin_Rash_1 week_Moderate', 'Severe': 'sev_Skin_Rash_1 week_Severe', 'Go back': 'symp_Skin_Rash'},
  },
  'sev_Skin_Rash_1 week_Mild': {
    'msg': 'Based on your mild rash for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_1 week_Moderate': {
    'msg': 'Based on your moderate rash for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_1 week_Severe': {
    'msg': 'Based on your severe rash for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Rash_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Rash_More than 1w_Mild', 'Moderate': 'sev_Skin_Rash_More than 1w_Moderate', 'Severe': 'sev_Skin_Rash_More than 1w_Severe', 'Go back': 'symp_Skin_Rash'},
  },
  'sev_Skin_Rash_More than 1w_Mild': {
    'msg': 'Based on your mild rash for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_More than 1w_Moderate': {
    'msg': 'Based on your moderate rash for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Rash_More than 1w_Severe': {
    'msg': 'Based on your severe rash for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Skin_Itching': {
    'msg': 'How long have you been experiencing itching?',
    'opts': {'Less than 24h': 'dur_Skin_Itching_Less than 24h', '1-3 days': 'dur_Skin_Itching_1-3 days', '1 week': 'dur_Skin_Itching_1 week', 'More than 1w': 'dur_Skin_Itching_More than 1w', 'Go back': 'bp_Skin'},
  },
  'dur_Skin_Itching_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Itching_Less than 24h_Mild', 'Moderate': 'sev_Skin_Itching_Less than 24h_Moderate', 'Severe': 'sev_Skin_Itching_Less than 24h_Severe', 'Go back': 'symp_Skin_Itching'},
  },
  'sev_Skin_Itching_Less than 24h_Mild': {
    'msg': 'Based on your mild itching for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_Less than 24h_Moderate': {
    'msg': 'Based on your moderate itching for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_Less than 24h_Severe': {
    'msg': 'Based on your severe itching for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Itching_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Itching_1-3 days_Mild', 'Moderate': 'sev_Skin_Itching_1-3 days_Moderate', 'Severe': 'sev_Skin_Itching_1-3 days_Severe', 'Go back': 'symp_Skin_Itching'},
  },
  'sev_Skin_Itching_1-3 days_Mild': {
    'msg': 'Based on your mild itching for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_1-3 days_Moderate': {
    'msg': 'Based on your moderate itching for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_1-3 days_Severe': {
    'msg': 'Based on your severe itching for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Itching_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Itching_1 week_Mild', 'Moderate': 'sev_Skin_Itching_1 week_Moderate', 'Severe': 'sev_Skin_Itching_1 week_Severe', 'Go back': 'symp_Skin_Itching'},
  },
  'sev_Skin_Itching_1 week_Mild': {
    'msg': 'Based on your mild itching for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_1 week_Moderate': {
    'msg': 'Based on your moderate itching for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_1 week_Severe': {
    'msg': 'Based on your severe itching for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Itching_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Itching_More than 1w_Mild', 'Moderate': 'sev_Skin_Itching_More than 1w_Moderate', 'Severe': 'sev_Skin_Itching_More than 1w_Severe', 'Go back': 'symp_Skin_Itching'},
  },
  'sev_Skin_Itching_More than 1w_Mild': {
    'msg': 'Based on your mild itching for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_More than 1w_Moderate': {
    'msg': 'Based on your moderate itching for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Itching_More than 1w_Severe': {
    'msg': 'Based on your severe itching for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Skin_Discoloration': {
    'msg': 'How long have you been experiencing discoloration?',
    'opts': {'Less than 24h': 'dur_Skin_Discoloration_Less than 24h', '1-3 days': 'dur_Skin_Discoloration_1-3 days', '1 week': 'dur_Skin_Discoloration_1 week', 'More than 1w': 'dur_Skin_Discoloration_More than 1w', 'Go back': 'bp_Skin'},
  },
  'dur_Skin_Discoloration_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Discoloration_Less than 24h_Mild', 'Moderate': 'sev_Skin_Discoloration_Less than 24h_Moderate', 'Severe': 'sev_Skin_Discoloration_Less than 24h_Severe', 'Go back': 'symp_Skin_Discoloration'},
  },
  'sev_Skin_Discoloration_Less than 24h_Mild': {
    'msg': 'Based on your mild discoloration for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_Less than 24h_Moderate': {
    'msg': 'Based on your moderate discoloration for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_Less than 24h_Severe': {
    'msg': 'Based on your severe discoloration for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Discoloration_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Discoloration_1-3 days_Mild', 'Moderate': 'sev_Skin_Discoloration_1-3 days_Moderate', 'Severe': 'sev_Skin_Discoloration_1-3 days_Severe', 'Go back': 'symp_Skin_Discoloration'},
  },
  'sev_Skin_Discoloration_1-3 days_Mild': {
    'msg': 'Based on your mild discoloration for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_1-3 days_Moderate': {
    'msg': 'Based on your moderate discoloration for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_1-3 days_Severe': {
    'msg': 'Based on your severe discoloration for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Discoloration_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Discoloration_1 week_Mild', 'Moderate': 'sev_Skin_Discoloration_1 week_Moderate', 'Severe': 'sev_Skin_Discoloration_1 week_Severe', 'Go back': 'symp_Skin_Discoloration'},
  },
  'sev_Skin_Discoloration_1 week_Mild': {
    'msg': 'Based on your mild discoloration for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_1 week_Moderate': {
    'msg': 'Based on your moderate discoloration for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_1 week_Severe': {
    'msg': 'Based on your severe discoloration for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Discoloration_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Discoloration_More than 1w_Mild', 'Moderate': 'sev_Skin_Discoloration_More than 1w_Moderate', 'Severe': 'sev_Skin_Discoloration_More than 1w_Severe', 'Go back': 'symp_Skin_Discoloration'},
  },
  'sev_Skin_Discoloration_More than 1w_Mild': {
    'msg': 'Based on your mild discoloration for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_More than 1w_Moderate': {
    'msg': 'Based on your moderate discoloration for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Discoloration_More than 1w_Severe': {
    'msg': 'Based on your severe discoloration for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Skin_Dryness': {
    'msg': 'How long have you been experiencing dryness?',
    'opts': {'Less than 24h': 'dur_Skin_Dryness_Less than 24h', '1-3 days': 'dur_Skin_Dryness_1-3 days', '1 week': 'dur_Skin_Dryness_1 week', 'More than 1w': 'dur_Skin_Dryness_More than 1w', 'Go back': 'bp_Skin'},
  },
  'dur_Skin_Dryness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Dryness_Less than 24h_Mild', 'Moderate': 'sev_Skin_Dryness_Less than 24h_Moderate', 'Severe': 'sev_Skin_Dryness_Less than 24h_Severe', 'Go back': 'symp_Skin_Dryness'},
  },
  'sev_Skin_Dryness_Less than 24h_Mild': {
    'msg': 'Based on your mild dryness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate dryness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_Less than 24h_Severe': {
    'msg': 'Based on your severe dryness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Dryness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Dryness_1-3 days_Mild', 'Moderate': 'sev_Skin_Dryness_1-3 days_Moderate', 'Severe': 'sev_Skin_Dryness_1-3 days_Severe', 'Go back': 'symp_Skin_Dryness'},
  },
  'sev_Skin_Dryness_1-3 days_Mild': {
    'msg': 'Based on your mild dryness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_1-3 days_Moderate': {
    'msg': 'Based on your moderate dryness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_1-3 days_Severe': {
    'msg': 'Based on your severe dryness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Dryness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Dryness_1 week_Mild', 'Moderate': 'sev_Skin_Dryness_1 week_Moderate', 'Severe': 'sev_Skin_Dryness_1 week_Severe', 'Go back': 'symp_Skin_Dryness'},
  },
  'sev_Skin_Dryness_1 week_Mild': {
    'msg': 'Based on your mild dryness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_1 week_Moderate': {
    'msg': 'Based on your moderate dryness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_1 week_Severe': {
    'msg': 'Based on your severe dryness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Dryness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Dryness_More than 1w_Mild', 'Moderate': 'sev_Skin_Dryness_More than 1w_Moderate', 'Severe': 'sev_Skin_Dryness_More than 1w_Severe', 'Go back': 'symp_Skin_Dryness'},
  },
  'sev_Skin_Dryness_More than 1w_Mild': {
    'msg': 'Based on your mild dryness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_More than 1w_Moderate': {
    'msg': 'Based on your moderate dryness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Dryness_More than 1w_Severe': {
    'msg': 'Based on your severe dryness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Skin_Lumps': {
    'msg': 'How long have you been experiencing lumps?',
    'opts': {'Less than 24h': 'dur_Skin_Lumps_Less than 24h', '1-3 days': 'dur_Skin_Lumps_1-3 days', '1 week': 'dur_Skin_Lumps_1 week', 'More than 1w': 'dur_Skin_Lumps_More than 1w', 'Go back': 'bp_Skin'},
  },
  'dur_Skin_Lumps_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Lumps_Less than 24h_Mild', 'Moderate': 'sev_Skin_Lumps_Less than 24h_Moderate', 'Severe': 'sev_Skin_Lumps_Less than 24h_Severe', 'Go back': 'symp_Skin_Lumps'},
  },
  'sev_Skin_Lumps_Less than 24h_Mild': {
    'msg': 'Based on your mild lumps for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_Less than 24h_Moderate': {
    'msg': 'Based on your moderate lumps for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_Less than 24h_Severe': {
    'msg': 'Based on your severe lumps for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Lumps_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Lumps_1-3 days_Mild', 'Moderate': 'sev_Skin_Lumps_1-3 days_Moderate', 'Severe': 'sev_Skin_Lumps_1-3 days_Severe', 'Go back': 'symp_Skin_Lumps'},
  },
  'sev_Skin_Lumps_1-3 days_Mild': {
    'msg': 'Based on your mild lumps for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_1-3 days_Moderate': {
    'msg': 'Based on your moderate lumps for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_1-3 days_Severe': {
    'msg': 'Based on your severe lumps for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Lumps_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Lumps_1 week_Mild', 'Moderate': 'sev_Skin_Lumps_1 week_Moderate', 'Severe': 'sev_Skin_Lumps_1 week_Severe', 'Go back': 'symp_Skin_Lumps'},
  },
  'sev_Skin_Lumps_1 week_Mild': {
    'msg': 'Based on your mild lumps for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_1 week_Moderate': {
    'msg': 'Based on your moderate lumps for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_1 week_Severe': {
    'msg': 'Based on your severe lumps for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Skin_Lumps_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Skin_Lumps_More than 1w_Mild', 'Moderate': 'sev_Skin_Lumps_More than 1w_Moderate', 'Severe': 'sev_Skin_Lumps_More than 1w_Severe', 'Go back': 'symp_Skin_Lumps'},
  },
  'sev_Skin_Lumps_More than 1w_Mild': {
    'msg': 'Based on your mild lumps for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_More than 1w_Moderate': {
    'msg': 'Based on your moderate lumps for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Skin_Lumps_More than 1w_Severe': {
    'msg': 'Based on your severe lumps for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Joints': {
    'msg': 'What specific symptom are you experiencing in your joints?',
    'opts': {'Pain': 'symp_Joints_Pain', 'Swelling': 'symp_Joints_Swelling', 'Stiffness': 'symp_Joints_Stiffness', 'Redness': 'symp_Joints_Redness', 'Warmth': 'symp_Joints_Warmth', 'Go back': 'start'},
  },
  'symp_Joints_Pain': {
    'msg': 'How long have you been experiencing pain?',
    'opts': {'Less than 24h': 'dur_Joints_Pain_Less than 24h', '1-3 days': 'dur_Joints_Pain_1-3 days', '1 week': 'dur_Joints_Pain_1 week', 'More than 1w': 'dur_Joints_Pain_More than 1w', 'Go back': 'bp_Joints'},
  },
  'dur_Joints_Pain_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Pain_Less than 24h_Mild', 'Moderate': 'sev_Joints_Pain_Less than 24h_Moderate', 'Severe': 'sev_Joints_Pain_Less than 24h_Severe', 'Go back': 'symp_Joints_Pain'},
  },
  'sev_Joints_Pain_Less than 24h_Mild': {
    'msg': 'Based on your mild pain for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_Less than 24h_Moderate': {
    'msg': 'Based on your moderate pain for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_Less than 24h_Severe': {
    'msg': 'Based on your severe pain for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Pain_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Pain_1-3 days_Mild', 'Moderate': 'sev_Joints_Pain_1-3 days_Moderate', 'Severe': 'sev_Joints_Pain_1-3 days_Severe', 'Go back': 'symp_Joints_Pain'},
  },
  'sev_Joints_Pain_1-3 days_Mild': {
    'msg': 'Based on your mild pain for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_1-3 days_Moderate': {
    'msg': 'Based on your moderate pain for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_1-3 days_Severe': {
    'msg': 'Based on your severe pain for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Pain_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Pain_1 week_Mild', 'Moderate': 'sev_Joints_Pain_1 week_Moderate', 'Severe': 'sev_Joints_Pain_1 week_Severe', 'Go back': 'symp_Joints_Pain'},
  },
  'sev_Joints_Pain_1 week_Mild': {
    'msg': 'Based on your mild pain for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_1 week_Moderate': {
    'msg': 'Based on your moderate pain for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_1 week_Severe': {
    'msg': 'Based on your severe pain for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Pain_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Pain_More than 1w_Mild', 'Moderate': 'sev_Joints_Pain_More than 1w_Moderate', 'Severe': 'sev_Joints_Pain_More than 1w_Severe', 'Go back': 'symp_Joints_Pain'},
  },
  'sev_Joints_Pain_More than 1w_Mild': {
    'msg': 'Based on your mild pain for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_More than 1w_Moderate': {
    'msg': 'Based on your moderate pain for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Pain_More than 1w_Severe': {
    'msg': 'Based on your severe pain for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Joints_Swelling': {
    'msg': 'How long have you been experiencing swelling?',
    'opts': {'Less than 24h': 'dur_Joints_Swelling_Less than 24h', '1-3 days': 'dur_Joints_Swelling_1-3 days', '1 week': 'dur_Joints_Swelling_1 week', 'More than 1w': 'dur_Joints_Swelling_More than 1w', 'Go back': 'bp_Joints'},
  },
  'dur_Joints_Swelling_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Swelling_Less than 24h_Mild', 'Moderate': 'sev_Joints_Swelling_Less than 24h_Moderate', 'Severe': 'sev_Joints_Swelling_Less than 24h_Severe', 'Go back': 'symp_Joints_Swelling'},
  },
  'sev_Joints_Swelling_Less than 24h_Mild': {
    'msg': 'Based on your mild swelling for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_Less than 24h_Moderate': {
    'msg': 'Based on your moderate swelling for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_Less than 24h_Severe': {
    'msg': 'Based on your severe swelling for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Swelling_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Swelling_1-3 days_Mild', 'Moderate': 'sev_Joints_Swelling_1-3 days_Moderate', 'Severe': 'sev_Joints_Swelling_1-3 days_Severe', 'Go back': 'symp_Joints_Swelling'},
  },
  'sev_Joints_Swelling_1-3 days_Mild': {
    'msg': 'Based on your mild swelling for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_1-3 days_Moderate': {
    'msg': 'Based on your moderate swelling for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_1-3 days_Severe': {
    'msg': 'Based on your severe swelling for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Swelling_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Swelling_1 week_Mild', 'Moderate': 'sev_Joints_Swelling_1 week_Moderate', 'Severe': 'sev_Joints_Swelling_1 week_Severe', 'Go back': 'symp_Joints_Swelling'},
  },
  'sev_Joints_Swelling_1 week_Mild': {
    'msg': 'Based on your mild swelling for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_1 week_Moderate': {
    'msg': 'Based on your moderate swelling for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_1 week_Severe': {
    'msg': 'Based on your severe swelling for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Swelling_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Swelling_More than 1w_Mild', 'Moderate': 'sev_Joints_Swelling_More than 1w_Moderate', 'Severe': 'sev_Joints_Swelling_More than 1w_Severe', 'Go back': 'symp_Joints_Swelling'},
  },
  'sev_Joints_Swelling_More than 1w_Mild': {
    'msg': 'Based on your mild swelling for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_More than 1w_Moderate': {
    'msg': 'Based on your moderate swelling for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Swelling_More than 1w_Severe': {
    'msg': 'Based on your severe swelling for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Joints_Stiffness': {
    'msg': 'How long have you been experiencing stiffness?',
    'opts': {'Less than 24h': 'dur_Joints_Stiffness_Less than 24h', '1-3 days': 'dur_Joints_Stiffness_1-3 days', '1 week': 'dur_Joints_Stiffness_1 week', 'More than 1w': 'dur_Joints_Stiffness_More than 1w', 'Go back': 'bp_Joints'},
  },
  'dur_Joints_Stiffness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Stiffness_Less than 24h_Mild', 'Moderate': 'sev_Joints_Stiffness_Less than 24h_Moderate', 'Severe': 'sev_Joints_Stiffness_Less than 24h_Severe', 'Go back': 'symp_Joints_Stiffness'},
  },
  'sev_Joints_Stiffness_Less than 24h_Mild': {
    'msg': 'Based on your mild stiffness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate stiffness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_Less than 24h_Severe': {
    'msg': 'Based on your severe stiffness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Stiffness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Stiffness_1-3 days_Mild', 'Moderate': 'sev_Joints_Stiffness_1-3 days_Moderate', 'Severe': 'sev_Joints_Stiffness_1-3 days_Severe', 'Go back': 'symp_Joints_Stiffness'},
  },
  'sev_Joints_Stiffness_1-3 days_Mild': {
    'msg': 'Based on your mild stiffness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_1-3 days_Moderate': {
    'msg': 'Based on your moderate stiffness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_1-3 days_Severe': {
    'msg': 'Based on your severe stiffness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Stiffness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Stiffness_1 week_Mild', 'Moderate': 'sev_Joints_Stiffness_1 week_Moderate', 'Severe': 'sev_Joints_Stiffness_1 week_Severe', 'Go back': 'symp_Joints_Stiffness'},
  },
  'sev_Joints_Stiffness_1 week_Mild': {
    'msg': 'Based on your mild stiffness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_1 week_Moderate': {
    'msg': 'Based on your moderate stiffness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_1 week_Severe': {
    'msg': 'Based on your severe stiffness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Stiffness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Stiffness_More than 1w_Mild', 'Moderate': 'sev_Joints_Stiffness_More than 1w_Moderate', 'Severe': 'sev_Joints_Stiffness_More than 1w_Severe', 'Go back': 'symp_Joints_Stiffness'},
  },
  'sev_Joints_Stiffness_More than 1w_Mild': {
    'msg': 'Based on your mild stiffness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_More than 1w_Moderate': {
    'msg': 'Based on your moderate stiffness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Stiffness_More than 1w_Severe': {
    'msg': 'Based on your severe stiffness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Joints_Redness': {
    'msg': 'How long have you been experiencing redness?',
    'opts': {'Less than 24h': 'dur_Joints_Redness_Less than 24h', '1-3 days': 'dur_Joints_Redness_1-3 days', '1 week': 'dur_Joints_Redness_1 week', 'More than 1w': 'dur_Joints_Redness_More than 1w', 'Go back': 'bp_Joints'},
  },
  'dur_Joints_Redness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Redness_Less than 24h_Mild', 'Moderate': 'sev_Joints_Redness_Less than 24h_Moderate', 'Severe': 'sev_Joints_Redness_Less than 24h_Severe', 'Go back': 'symp_Joints_Redness'},
  },
  'sev_Joints_Redness_Less than 24h_Mild': {
    'msg': 'Based on your mild redness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate redness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_Less than 24h_Severe': {
    'msg': 'Based on your severe redness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Redness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Redness_1-3 days_Mild', 'Moderate': 'sev_Joints_Redness_1-3 days_Moderate', 'Severe': 'sev_Joints_Redness_1-3 days_Severe', 'Go back': 'symp_Joints_Redness'},
  },
  'sev_Joints_Redness_1-3 days_Mild': {
    'msg': 'Based on your mild redness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_1-3 days_Moderate': {
    'msg': 'Based on your moderate redness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_1-3 days_Severe': {
    'msg': 'Based on your severe redness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Redness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Redness_1 week_Mild', 'Moderate': 'sev_Joints_Redness_1 week_Moderate', 'Severe': 'sev_Joints_Redness_1 week_Severe', 'Go back': 'symp_Joints_Redness'},
  },
  'sev_Joints_Redness_1 week_Mild': {
    'msg': 'Based on your mild redness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_1 week_Moderate': {
    'msg': 'Based on your moderate redness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_1 week_Severe': {
    'msg': 'Based on your severe redness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Redness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Redness_More than 1w_Mild', 'Moderate': 'sev_Joints_Redness_More than 1w_Moderate', 'Severe': 'sev_Joints_Redness_More than 1w_Severe', 'Go back': 'symp_Joints_Redness'},
  },
  'sev_Joints_Redness_More than 1w_Mild': {
    'msg': 'Based on your mild redness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_More than 1w_Moderate': {
    'msg': 'Based on your moderate redness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Redness_More than 1w_Severe': {
    'msg': 'Based on your severe redness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Joints_Warmth': {
    'msg': 'How long have you been experiencing warmth?',
    'opts': {'Less than 24h': 'dur_Joints_Warmth_Less than 24h', '1-3 days': 'dur_Joints_Warmth_1-3 days', '1 week': 'dur_Joints_Warmth_1 week', 'More than 1w': 'dur_Joints_Warmth_More than 1w', 'Go back': 'bp_Joints'},
  },
  'dur_Joints_Warmth_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Warmth_Less than 24h_Mild', 'Moderate': 'sev_Joints_Warmth_Less than 24h_Moderate', 'Severe': 'sev_Joints_Warmth_Less than 24h_Severe', 'Go back': 'symp_Joints_Warmth'},
  },
  'sev_Joints_Warmth_Less than 24h_Mild': {
    'msg': 'Based on your mild warmth for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_Less than 24h_Moderate': {
    'msg': 'Based on your moderate warmth for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_Less than 24h_Severe': {
    'msg': 'Based on your severe warmth for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Warmth_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Warmth_1-3 days_Mild', 'Moderate': 'sev_Joints_Warmth_1-3 days_Moderate', 'Severe': 'sev_Joints_Warmth_1-3 days_Severe', 'Go back': 'symp_Joints_Warmth'},
  },
  'sev_Joints_Warmth_1-3 days_Mild': {
    'msg': 'Based on your mild warmth for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_1-3 days_Moderate': {
    'msg': 'Based on your moderate warmth for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_1-3 days_Severe': {
    'msg': 'Based on your severe warmth for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Warmth_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Warmth_1 week_Mild', 'Moderate': 'sev_Joints_Warmth_1 week_Moderate', 'Severe': 'sev_Joints_Warmth_1 week_Severe', 'Go back': 'symp_Joints_Warmth'},
  },
  'sev_Joints_Warmth_1 week_Mild': {
    'msg': 'Based on your mild warmth for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_1 week_Moderate': {
    'msg': 'Based on your moderate warmth for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_1 week_Severe': {
    'msg': 'Based on your severe warmth for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Joints_Warmth_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Joints_Warmth_More than 1w_Mild', 'Moderate': 'sev_Joints_Warmth_More than 1w_Moderate', 'Severe': 'sev_Joints_Warmth_More than 1w_Severe', 'Go back': 'symp_Joints_Warmth'},
  },
  'sev_Joints_Warmth_More than 1w_Mild': {
    'msg': 'Based on your mild warmth for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_More than 1w_Moderate': {
    'msg': 'Based on your moderate warmth for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Joints_Warmth_More than 1w_Severe': {
    'msg': 'Based on your severe warmth for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_Throat': {
    'msg': 'What specific symptom are you experiencing in your throat?',
    'opts': {'Soreness': 'symp_Throat_Soreness', 'Difficulty swallowing': 'symp_Throat_Difficulty swallowing', 'Hoarseness': 'symp_Throat_Hoarseness', 'Dryness': 'symp_Throat_Dryness', 'Swelling': 'symp_Throat_Swelling', 'Go back': 'start'},
  },
  'symp_Throat_Soreness': {
    'msg': 'How long have you been experiencing soreness?',
    'opts': {'Less than 24h': 'dur_Throat_Soreness_Less than 24h', '1-3 days': 'dur_Throat_Soreness_1-3 days', '1 week': 'dur_Throat_Soreness_1 week', 'More than 1w': 'dur_Throat_Soreness_More than 1w', 'Go back': 'bp_Throat'},
  },
  'dur_Throat_Soreness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Soreness_Less than 24h_Mild', 'Moderate': 'sev_Throat_Soreness_Less than 24h_Moderate', 'Severe': 'sev_Throat_Soreness_Less than 24h_Severe', 'Go back': 'symp_Throat_Soreness'},
  },
  'sev_Throat_Soreness_Less than 24h_Mild': {
    'msg': 'Based on your mild soreness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate soreness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_Less than 24h_Severe': {
    'msg': 'Based on your severe soreness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Soreness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Soreness_1-3 days_Mild', 'Moderate': 'sev_Throat_Soreness_1-3 days_Moderate', 'Severe': 'sev_Throat_Soreness_1-3 days_Severe', 'Go back': 'symp_Throat_Soreness'},
  },
  'sev_Throat_Soreness_1-3 days_Mild': {
    'msg': 'Based on your mild soreness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_1-3 days_Moderate': {
    'msg': 'Based on your moderate soreness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_1-3 days_Severe': {
    'msg': 'Based on your severe soreness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Soreness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Soreness_1 week_Mild', 'Moderate': 'sev_Throat_Soreness_1 week_Moderate', 'Severe': 'sev_Throat_Soreness_1 week_Severe', 'Go back': 'symp_Throat_Soreness'},
  },
  'sev_Throat_Soreness_1 week_Mild': {
    'msg': 'Based on your mild soreness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_1 week_Moderate': {
    'msg': 'Based on your moderate soreness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_1 week_Severe': {
    'msg': 'Based on your severe soreness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Soreness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Soreness_More than 1w_Mild', 'Moderate': 'sev_Throat_Soreness_More than 1w_Moderate', 'Severe': 'sev_Throat_Soreness_More than 1w_Severe', 'Go back': 'symp_Throat_Soreness'},
  },
  'sev_Throat_Soreness_More than 1w_Mild': {
    'msg': 'Based on your mild soreness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_More than 1w_Moderate': {
    'msg': 'Based on your moderate soreness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Soreness_More than 1w_Severe': {
    'msg': 'Based on your severe soreness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Throat_Difficulty swallowing': {
    'msg': 'How long have you been experiencing difficulty swallowing?',
    'opts': {'Less than 24h': 'dur_Throat_Difficulty swallowing_Less than 24h', '1-3 days': 'dur_Throat_Difficulty swallowing_1-3 days', '1 week': 'dur_Throat_Difficulty swallowing_1 week', 'More than 1w': 'dur_Throat_Difficulty swallowing_More than 1w', 'Go back': 'bp_Throat'},
  },
  'dur_Throat_Difficulty swallowing_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Difficulty swallowing_Less than 24h_Mild', 'Moderate': 'sev_Throat_Difficulty swallowing_Less than 24h_Moderate', 'Severe': 'sev_Throat_Difficulty swallowing_Less than 24h_Severe', 'Go back': 'symp_Throat_Difficulty swallowing'},
  },
  'sev_Throat_Difficulty swallowing_Less than 24h_Mild': {
    'msg': 'Based on your mild difficulty swallowing for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_Less than 24h_Moderate': {
    'msg': 'Based on your moderate difficulty swallowing for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_Less than 24h_Severe': {
    'msg': 'Based on your severe difficulty swallowing for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Difficulty swallowing_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Difficulty swallowing_1-3 days_Mild', 'Moderate': 'sev_Throat_Difficulty swallowing_1-3 days_Moderate', 'Severe': 'sev_Throat_Difficulty swallowing_1-3 days_Severe', 'Go back': 'symp_Throat_Difficulty swallowing'},
  },
  'sev_Throat_Difficulty swallowing_1-3 days_Mild': {
    'msg': 'Based on your mild difficulty swallowing for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_1-3 days_Moderate': {
    'msg': 'Based on your moderate difficulty swallowing for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_1-3 days_Severe': {
    'msg': 'Based on your severe difficulty swallowing for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Difficulty swallowing_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Difficulty swallowing_1 week_Mild', 'Moderate': 'sev_Throat_Difficulty swallowing_1 week_Moderate', 'Severe': 'sev_Throat_Difficulty swallowing_1 week_Severe', 'Go back': 'symp_Throat_Difficulty swallowing'},
  },
  'sev_Throat_Difficulty swallowing_1 week_Mild': {
    'msg': 'Based on your mild difficulty swallowing for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_1 week_Moderate': {
    'msg': 'Based on your moderate difficulty swallowing for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_1 week_Severe': {
    'msg': 'Based on your severe difficulty swallowing for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Difficulty swallowing_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Difficulty swallowing_More than 1w_Mild', 'Moderate': 'sev_Throat_Difficulty swallowing_More than 1w_Moderate', 'Severe': 'sev_Throat_Difficulty swallowing_More than 1w_Severe', 'Go back': 'symp_Throat_Difficulty swallowing'},
  },
  'sev_Throat_Difficulty swallowing_More than 1w_Mild': {
    'msg': 'Based on your mild difficulty swallowing for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_More than 1w_Moderate': {
    'msg': 'Based on your moderate difficulty swallowing for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Difficulty swallowing_More than 1w_Severe': {
    'msg': 'Based on your severe difficulty swallowing for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Throat_Hoarseness': {
    'msg': 'How long have you been experiencing hoarseness?',
    'opts': {'Less than 24h': 'dur_Throat_Hoarseness_Less than 24h', '1-3 days': 'dur_Throat_Hoarseness_1-3 days', '1 week': 'dur_Throat_Hoarseness_1 week', 'More than 1w': 'dur_Throat_Hoarseness_More than 1w', 'Go back': 'bp_Throat'},
  },
  'dur_Throat_Hoarseness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Hoarseness_Less than 24h_Mild', 'Moderate': 'sev_Throat_Hoarseness_Less than 24h_Moderate', 'Severe': 'sev_Throat_Hoarseness_Less than 24h_Severe', 'Go back': 'symp_Throat_Hoarseness'},
  },
  'sev_Throat_Hoarseness_Less than 24h_Mild': {
    'msg': 'Based on your mild hoarseness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate hoarseness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_Less than 24h_Severe': {
    'msg': 'Based on your severe hoarseness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Hoarseness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Hoarseness_1-3 days_Mild', 'Moderate': 'sev_Throat_Hoarseness_1-3 days_Moderate', 'Severe': 'sev_Throat_Hoarseness_1-3 days_Severe', 'Go back': 'symp_Throat_Hoarseness'},
  },
  'sev_Throat_Hoarseness_1-3 days_Mild': {
    'msg': 'Based on your mild hoarseness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_1-3 days_Moderate': {
    'msg': 'Based on your moderate hoarseness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_1-3 days_Severe': {
    'msg': 'Based on your severe hoarseness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Hoarseness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Hoarseness_1 week_Mild', 'Moderate': 'sev_Throat_Hoarseness_1 week_Moderate', 'Severe': 'sev_Throat_Hoarseness_1 week_Severe', 'Go back': 'symp_Throat_Hoarseness'},
  },
  'sev_Throat_Hoarseness_1 week_Mild': {
    'msg': 'Based on your mild hoarseness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_1 week_Moderate': {
    'msg': 'Based on your moderate hoarseness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_1 week_Severe': {
    'msg': 'Based on your severe hoarseness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Hoarseness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Hoarseness_More than 1w_Mild', 'Moderate': 'sev_Throat_Hoarseness_More than 1w_Moderate', 'Severe': 'sev_Throat_Hoarseness_More than 1w_Severe', 'Go back': 'symp_Throat_Hoarseness'},
  },
  'sev_Throat_Hoarseness_More than 1w_Mild': {
    'msg': 'Based on your mild hoarseness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_More than 1w_Moderate': {
    'msg': 'Based on your moderate hoarseness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Hoarseness_More than 1w_Severe': {
    'msg': 'Based on your severe hoarseness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Throat_Dryness': {
    'msg': 'How long have you been experiencing dryness?',
    'opts': {'Less than 24h': 'dur_Throat_Dryness_Less than 24h', '1-3 days': 'dur_Throat_Dryness_1-3 days', '1 week': 'dur_Throat_Dryness_1 week', 'More than 1w': 'dur_Throat_Dryness_More than 1w', 'Go back': 'bp_Throat'},
  },
  'dur_Throat_Dryness_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Dryness_Less than 24h_Mild', 'Moderate': 'sev_Throat_Dryness_Less than 24h_Moderate', 'Severe': 'sev_Throat_Dryness_Less than 24h_Severe', 'Go back': 'symp_Throat_Dryness'},
  },
  'sev_Throat_Dryness_Less than 24h_Mild': {
    'msg': 'Based on your mild dryness for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_Less than 24h_Moderate': {
    'msg': 'Based on your moderate dryness for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_Less than 24h_Severe': {
    'msg': 'Based on your severe dryness for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Dryness_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Dryness_1-3 days_Mild', 'Moderate': 'sev_Throat_Dryness_1-3 days_Moderate', 'Severe': 'sev_Throat_Dryness_1-3 days_Severe', 'Go back': 'symp_Throat_Dryness'},
  },
  'sev_Throat_Dryness_1-3 days_Mild': {
    'msg': 'Based on your mild dryness for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_1-3 days_Moderate': {
    'msg': 'Based on your moderate dryness for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_1-3 days_Severe': {
    'msg': 'Based on your severe dryness for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Dryness_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Dryness_1 week_Mild', 'Moderate': 'sev_Throat_Dryness_1 week_Moderate', 'Severe': 'sev_Throat_Dryness_1 week_Severe', 'Go back': 'symp_Throat_Dryness'},
  },
  'sev_Throat_Dryness_1 week_Mild': {
    'msg': 'Based on your mild dryness for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_1 week_Moderate': {
    'msg': 'Based on your moderate dryness for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_1 week_Severe': {
    'msg': 'Based on your severe dryness for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Dryness_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Dryness_More than 1w_Mild', 'Moderate': 'sev_Throat_Dryness_More than 1w_Moderate', 'Severe': 'sev_Throat_Dryness_More than 1w_Severe', 'Go back': 'symp_Throat_Dryness'},
  },
  'sev_Throat_Dryness_More than 1w_Mild': {
    'msg': 'Based on your mild dryness for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_More than 1w_Moderate': {
    'msg': 'Based on your moderate dryness for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Dryness_More than 1w_Severe': {
    'msg': 'Based on your severe dryness for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_Throat_Swelling': {
    'msg': 'How long have you been experiencing swelling?',
    'opts': {'Less than 24h': 'dur_Throat_Swelling_Less than 24h', '1-3 days': 'dur_Throat_Swelling_1-3 days', '1 week': 'dur_Throat_Swelling_1 week', 'More than 1w': 'dur_Throat_Swelling_More than 1w', 'Go back': 'bp_Throat'},
  },
  'dur_Throat_Swelling_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Swelling_Less than 24h_Mild', 'Moderate': 'sev_Throat_Swelling_Less than 24h_Moderate', 'Severe': 'sev_Throat_Swelling_Less than 24h_Severe', 'Go back': 'symp_Throat_Swelling'},
  },
  'sev_Throat_Swelling_Less than 24h_Mild': {
    'msg': 'Based on your mild swelling for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_Less than 24h_Moderate': {
    'msg': 'Based on your moderate swelling for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_Less than 24h_Severe': {
    'msg': 'Based on your severe swelling for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Swelling_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Swelling_1-3 days_Mild', 'Moderate': 'sev_Throat_Swelling_1-3 days_Moderate', 'Severe': 'sev_Throat_Swelling_1-3 days_Severe', 'Go back': 'symp_Throat_Swelling'},
  },
  'sev_Throat_Swelling_1-3 days_Mild': {
    'msg': 'Based on your mild swelling for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_1-3 days_Moderate': {
    'msg': 'Based on your moderate swelling for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_1-3 days_Severe': {
    'msg': 'Based on your severe swelling for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Swelling_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Swelling_1 week_Mild', 'Moderate': 'sev_Throat_Swelling_1 week_Moderate', 'Severe': 'sev_Throat_Swelling_1 week_Severe', 'Go back': 'symp_Throat_Swelling'},
  },
  'sev_Throat_Swelling_1 week_Mild': {
    'msg': 'Based on your mild swelling for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_1 week_Moderate': {
    'msg': 'Based on your moderate swelling for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_1 week_Severe': {
    'msg': 'Based on your severe swelling for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_Throat_Swelling_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_Throat_Swelling_More than 1w_Mild', 'Moderate': 'sev_Throat_Swelling_More than 1w_Moderate', 'Severe': 'sev_Throat_Swelling_More than 1w_Severe', 'Go back': 'symp_Throat_Swelling'},
  },
  'sev_Throat_Swelling_More than 1w_Mild': {
    'msg': 'Based on your mild swelling for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_More than 1w_Moderate': {
    'msg': 'Based on your moderate swelling for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_Throat_Swelling_More than 1w_Severe': {
    'msg': 'Based on your severe swelling for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'bp_General': {
    'msg': 'What specific symptom are you experiencing in your general?',
    'opts': {'Fatigue': 'symp_General_Fatigue', 'Fever': 'symp_General_Fever', 'Chills': 'symp_General_Chills', 'Weight loss': 'symp_General_Weight loss', 'Night sweats': 'symp_General_Night sweats', 'Go back': 'start'},
  },
  'symp_General_Fatigue': {
    'msg': 'How long have you been experiencing fatigue?',
    'opts': {'Less than 24h': 'dur_General_Fatigue_Less than 24h', '1-3 days': 'dur_General_Fatigue_1-3 days', '1 week': 'dur_General_Fatigue_1 week', 'More than 1w': 'dur_General_Fatigue_More than 1w', 'Go back': 'bp_General'},
  },
  'dur_General_Fatigue_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fatigue_Less than 24h_Mild', 'Moderate': 'sev_General_Fatigue_Less than 24h_Moderate', 'Severe': 'sev_General_Fatigue_Less than 24h_Severe', 'Go back': 'symp_General_Fatigue'},
  },
  'sev_General_Fatigue_Less than 24h_Mild': {
    'msg': 'Based on your mild fatigue for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_Less than 24h_Moderate': {
    'msg': 'Based on your moderate fatigue for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_Less than 24h_Severe': {
    'msg': 'Based on your severe fatigue for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fatigue_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fatigue_1-3 days_Mild', 'Moderate': 'sev_General_Fatigue_1-3 days_Moderate', 'Severe': 'sev_General_Fatigue_1-3 days_Severe', 'Go back': 'symp_General_Fatigue'},
  },
  'sev_General_Fatigue_1-3 days_Mild': {
    'msg': 'Based on your mild fatigue for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_1-3 days_Moderate': {
    'msg': 'Based on your moderate fatigue for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_1-3 days_Severe': {
    'msg': 'Based on your severe fatigue for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fatigue_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fatigue_1 week_Mild', 'Moderate': 'sev_General_Fatigue_1 week_Moderate', 'Severe': 'sev_General_Fatigue_1 week_Severe', 'Go back': 'symp_General_Fatigue'},
  },
  'sev_General_Fatigue_1 week_Mild': {
    'msg': 'Based on your mild fatigue for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_1 week_Moderate': {
    'msg': 'Based on your moderate fatigue for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_1 week_Severe': {
    'msg': 'Based on your severe fatigue for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fatigue_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fatigue_More than 1w_Mild', 'Moderate': 'sev_General_Fatigue_More than 1w_Moderate', 'Severe': 'sev_General_Fatigue_More than 1w_Severe', 'Go back': 'symp_General_Fatigue'},
  },
  'sev_General_Fatigue_More than 1w_Mild': {
    'msg': 'Based on your mild fatigue for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_More than 1w_Moderate': {
    'msg': 'Based on your moderate fatigue for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fatigue_More than 1w_Severe': {
    'msg': 'Based on your severe fatigue for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_General_Fever': {
    'msg': 'How long have you been experiencing fever?',
    'opts': {'Less than 24h': 'dur_General_Fever_Less than 24h', '1-3 days': 'dur_General_Fever_1-3 days', '1 week': 'dur_General_Fever_1 week', 'More than 1w': 'dur_General_Fever_More than 1w', 'Go back': 'bp_General'},
  },
  'dur_General_Fever_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fever_Less than 24h_Mild', 'Moderate': 'sev_General_Fever_Less than 24h_Moderate', 'Severe': 'sev_General_Fever_Less than 24h_Severe', 'Go back': 'symp_General_Fever'},
  },
  'sev_General_Fever_Less than 24h_Mild': {
    'msg': 'Based on your mild fever for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_Less than 24h_Moderate': {
    'msg': 'Based on your moderate fever for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_Less than 24h_Severe': {
    'msg': 'Based on your severe fever for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fever_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fever_1-3 days_Mild', 'Moderate': 'sev_General_Fever_1-3 days_Moderate', 'Severe': 'sev_General_Fever_1-3 days_Severe', 'Go back': 'symp_General_Fever'},
  },
  'sev_General_Fever_1-3 days_Mild': {
    'msg': 'Based on your mild fever for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_1-3 days_Moderate': {
    'msg': 'Based on your moderate fever for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_1-3 days_Severe': {
    'msg': 'Based on your severe fever for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fever_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fever_1 week_Mild', 'Moderate': 'sev_General_Fever_1 week_Moderate', 'Severe': 'sev_General_Fever_1 week_Severe', 'Go back': 'symp_General_Fever'},
  },
  'sev_General_Fever_1 week_Mild': {
    'msg': 'Based on your mild fever for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_1 week_Moderate': {
    'msg': 'Based on your moderate fever for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_1 week_Severe': {
    'msg': 'Based on your severe fever for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Fever_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Fever_More than 1w_Mild', 'Moderate': 'sev_General_Fever_More than 1w_Moderate', 'Severe': 'sev_General_Fever_More than 1w_Severe', 'Go back': 'symp_General_Fever'},
  },
  'sev_General_Fever_More than 1w_Mild': {
    'msg': 'Based on your mild fever for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_More than 1w_Moderate': {
    'msg': 'Based on your moderate fever for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Fever_More than 1w_Severe': {
    'msg': 'Based on your severe fever for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_General_Chills': {
    'msg': 'How long have you been experiencing chills?',
    'opts': {'Less than 24h': 'dur_General_Chills_Less than 24h', '1-3 days': 'dur_General_Chills_1-3 days', '1 week': 'dur_General_Chills_1 week', 'More than 1w': 'dur_General_Chills_More than 1w', 'Go back': 'bp_General'},
  },
  'dur_General_Chills_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Chills_Less than 24h_Mild', 'Moderate': 'sev_General_Chills_Less than 24h_Moderate', 'Severe': 'sev_General_Chills_Less than 24h_Severe', 'Go back': 'symp_General_Chills'},
  },
  'sev_General_Chills_Less than 24h_Mild': {
    'msg': 'Based on your mild chills for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_Less than 24h_Moderate': {
    'msg': 'Based on your moderate chills for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_Less than 24h_Severe': {
    'msg': 'Based on your severe chills for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Chills_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Chills_1-3 days_Mild', 'Moderate': 'sev_General_Chills_1-3 days_Moderate', 'Severe': 'sev_General_Chills_1-3 days_Severe', 'Go back': 'symp_General_Chills'},
  },
  'sev_General_Chills_1-3 days_Mild': {
    'msg': 'Based on your mild chills for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_1-3 days_Moderate': {
    'msg': 'Based on your moderate chills for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_1-3 days_Severe': {
    'msg': 'Based on your severe chills for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Chills_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Chills_1 week_Mild', 'Moderate': 'sev_General_Chills_1 week_Moderate', 'Severe': 'sev_General_Chills_1 week_Severe', 'Go back': 'symp_General_Chills'},
  },
  'sev_General_Chills_1 week_Mild': {
    'msg': 'Based on your mild chills for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_1 week_Moderate': {
    'msg': 'Based on your moderate chills for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_1 week_Severe': {
    'msg': 'Based on your severe chills for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Chills_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Chills_More than 1w_Mild', 'Moderate': 'sev_General_Chills_More than 1w_Moderate', 'Severe': 'sev_General_Chills_More than 1w_Severe', 'Go back': 'symp_General_Chills'},
  },
  'sev_General_Chills_More than 1w_Mild': {
    'msg': 'Based on your mild chills for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_More than 1w_Moderate': {
    'msg': 'Based on your moderate chills for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Chills_More than 1w_Severe': {
    'msg': 'Based on your severe chills for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_General_Weight loss': {
    'msg': 'How long have you been experiencing weight loss?',
    'opts': {'Less than 24h': 'dur_General_Weight loss_Less than 24h', '1-3 days': 'dur_General_Weight loss_1-3 days', '1 week': 'dur_General_Weight loss_1 week', 'More than 1w': 'dur_General_Weight loss_More than 1w', 'Go back': 'bp_General'},
  },
  'dur_General_Weight loss_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Weight loss_Less than 24h_Mild', 'Moderate': 'sev_General_Weight loss_Less than 24h_Moderate', 'Severe': 'sev_General_Weight loss_Less than 24h_Severe', 'Go back': 'symp_General_Weight loss'},
  },
  'sev_General_Weight loss_Less than 24h_Mild': {
    'msg': 'Based on your mild weight loss for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_Less than 24h_Moderate': {
    'msg': 'Based on your moderate weight loss for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_Less than 24h_Severe': {
    'msg': 'Based on your severe weight loss for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Weight loss_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Weight loss_1-3 days_Mild', 'Moderate': 'sev_General_Weight loss_1-3 days_Moderate', 'Severe': 'sev_General_Weight loss_1-3 days_Severe', 'Go back': 'symp_General_Weight loss'},
  },
  'sev_General_Weight loss_1-3 days_Mild': {
    'msg': 'Based on your mild weight loss for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_1-3 days_Moderate': {
    'msg': 'Based on your moderate weight loss for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_1-3 days_Severe': {
    'msg': 'Based on your severe weight loss for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Weight loss_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Weight loss_1 week_Mild', 'Moderate': 'sev_General_Weight loss_1 week_Moderate', 'Severe': 'sev_General_Weight loss_1 week_Severe', 'Go back': 'symp_General_Weight loss'},
  },
  'sev_General_Weight loss_1 week_Mild': {
    'msg': 'Based on your mild weight loss for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_1 week_Moderate': {
    'msg': 'Based on your moderate weight loss for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_1 week_Severe': {
    'msg': 'Based on your severe weight loss for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Weight loss_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Weight loss_More than 1w_Mild', 'Moderate': 'sev_General_Weight loss_More than 1w_Moderate', 'Severe': 'sev_General_Weight loss_More than 1w_Severe', 'Go back': 'symp_General_Weight loss'},
  },
  'sev_General_Weight loss_More than 1w_Mild': {
    'msg': 'Based on your mild weight loss for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_More than 1w_Moderate': {
    'msg': 'Based on your moderate weight loss for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Weight loss_More than 1w_Severe': {
    'msg': 'Based on your severe weight loss for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'symp_General_Night sweats': {
    'msg': 'How long have you been experiencing night sweats?',
    'opts': {'Less than 24h': 'dur_General_Night sweats_Less than 24h', '1-3 days': 'dur_General_Night sweats_1-3 days', '1 week': 'dur_General_Night sweats_1 week', 'More than 1w': 'dur_General_Night sweats_More than 1w', 'Go back': 'bp_General'},
  },
  'dur_General_Night sweats_Less than 24h': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Night sweats_Less than 24h_Mild', 'Moderate': 'sev_General_Night sweats_Less than 24h_Moderate', 'Severe': 'sev_General_Night sweats_Less than 24h_Severe', 'Go back': 'symp_General_Night sweats'},
  },
  'sev_General_Night sweats_Less than 24h_Mild': {
    'msg': 'Based on your mild night sweats for less than 24h:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_Less than 24h_Moderate': {
    'msg': 'Based on your moderate night sweats for less than 24h:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_Less than 24h_Severe': {
    'msg': 'Based on your severe night sweats for less than 24h:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Night sweats_1-3 days': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Night sweats_1-3 days_Mild', 'Moderate': 'sev_General_Night sweats_1-3 days_Moderate', 'Severe': 'sev_General_Night sweats_1-3 days_Severe', 'Go back': 'symp_General_Night sweats'},
  },
  'sev_General_Night sweats_1-3 days_Mild': {
    'msg': 'Based on your mild night sweats for 1-3 days:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_1-3 days_Moderate': {
    'msg': 'Based on your moderate night sweats for 1-3 days:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_1-3 days_Severe': {
    'msg': 'Based on your severe night sweats for 1-3 days:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Night sweats_1 week': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Night sweats_1 week_Mild', 'Moderate': 'sev_General_Night sweats_1 week_Moderate', 'Severe': 'sev_General_Night sweats_1 week_Severe', 'Go back': 'symp_General_Night sweats'},
  },
  'sev_General_Night sweats_1 week_Mild': {
    'msg': 'Based on your mild night sweats for 1 week:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_1 week_Moderate': {
    'msg': 'Based on your moderate night sweats for 1 week:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_1 week_Severe': {
    'msg': 'Based on your severe night sweats for 1 week:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'dur_General_Night sweats_More than 1w': {
    'msg': 'How would you describe the severity?',
    'opts': {'Mild': 'sev_General_Night sweats_More than 1w_Mild', 'Moderate': 'sev_General_Night sweats_More than 1w_Moderate', 'Severe': 'sev_General_Night sweats_More than 1w_Severe', 'Go back': 'symp_General_Night sweats'},
  },
  'sev_General_Night sweats_More than 1w_Mild': {
    'msg': 'Based on your mild night sweats for more than 1w:\nMonitor your symptoms, rest, and stay hydrated.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_More than 1w_Moderate': {
    'msg': 'Based on your moderate night sweats for more than 1w:\nConsider scheduling an appointment with a doctor soon.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'sev_General_Night sweats_More than 1w_Severe': {
    'msg': 'Based on your severe night sweats for more than 1w:\nPlease seek emergency care immediately at the nearest facility.',
    'opts': {'Start over': 'start', 'End Chat': 'end'},
  },
  'end': {
    'msg': 'Thank you for using the health assistant. Take care!',
    'opts': {'Restart': 'start'},
  },
};
