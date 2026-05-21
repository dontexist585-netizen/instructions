import 'package:instructions/data/local/models/disease.dart';

class DiseaseStore {
  DiseaseStore._();

  static const List<Disease> _diseases = [
    Disease(
      id: '1',
      name: 'Common Cold',
      symptoms: [
        'Runny nose',
        'Sneezing',
        'Sore throat',
        'Mild fever',
      ],
      treatments: [
        'Drink plenty of fluids',
        'Take adequate rest',
        'Use saline nasal spray',
        'Take paracetamol for fever',
        'Use warm steam inhalation',
      ],
    ),
    Disease(
      id: '2',
      name: 'Influenza',
      symptoms: [
        'High fever',
        'Body aches',
        'Dry cough',
        'Fatigue',
      ],
      treatments: [
        'Get bed rest',
        'Drink warm fluids',
        'Take antiviral medication if prescribed',
        'Use fever reducers',
        'Monitor breathing symptoms',
      ],
    ),
    Disease(
      id: '3',
      name: 'Diabetes',
      symptoms: [
        'Frequent urination',
        'Increased thirst',
        'Blurred vision',
        'Fatigue',
      ],
      treatments: [
        'Monitor blood sugar levels',
        'Follow a balanced diet',
        'Exercise regularly',
        'Take insulin or medication',
        'Attend regular medical checkups',
      ],
    ),
    Disease(
      id: '4',
      name: 'Hypertension',
      symptoms: [
        'Headache',
        'Dizziness',
        'Chest pain',
        'Shortness of breath',
      ],
      treatments: [
        'Reduce salt intake',
        'Exercise daily',
        'Take prescribed medications',
        'Manage stress',
        'Monitor blood pressure regularly',
      ],
    ),
    Disease(
      id: '5',
      name: 'Asthma',
      symptoms: [
        'Wheezing',
        'Shortness of breath',
        'Chest tightness',
        'Persistent cough',
      ],
      treatments: [
        'Use inhalers as prescribed',
        'Avoid allergens',
        'Practice breathing exercises',
        'Take controller medications',
        'Seek emergency care during severe attacks',
      ],
    ),
    Disease(
      id: '6',
      name: 'Migraine',
      symptoms: [
        'Severe headache',
        'Nausea',
        'Sensitivity to light',
        'Blurred vision',
      ],
      treatments: [
        'Rest in a dark room',
        'Stay hydrated',
        'Take pain relievers',
        'Avoid trigger foods',
        'Maintain proper sleep schedule',
      ],
    ),
    Disease(
      id: '7',
      name: 'Pneumonia',
      symptoms: [
        'Chest pain',
        'Cough with mucus',
        'Fever',
        'Difficulty breathing',
      ],
      treatments: [
        'Take antibiotics if prescribed',
        'Get enough rest',
        'Drink warm fluids',
        'Use fever reducers',
        'Monitor oxygen levels',
      ],
    ),
    Disease(
      id: '8',
      name: 'Tuberculosis',
      symptoms: [
        'Persistent cough',
        'Night sweats',
        'Weight loss',
        'Fever',
      ],
      treatments: [
        'Take prescribed TB medications',
        'Complete full treatment course',
        'Maintain proper nutrition',
        'Get regular medical follow-ups',
        'Avoid close contact during active infection',
      ],
    ),
    Disease(
      id: '9',
      name: 'Chickenpox',
      symptoms: [
        'Itchy rash',
        'Fever',
        'Fatigue',
        'Loss of appetite',
      ],
      treatments: [
        'Apply calamine lotion',
        'Take antihistamines',
        'Keep skin clean',
        'Trim fingernails to avoid scratching',
        'Get adequate rest',
      ],
    ),
    Disease(
      id: '10',
      name: 'COVID-19',
      symptoms: [
        'Fever',
        'Dry cough',
        'Loss of taste or smell',
        'Breathing difficulty',
      ],
      treatments: [
        'Isolate from others',
        'Stay hydrated',
        'Monitor oxygen levels',
        'Take prescribed medications',
        'Seek medical care if symptoms worsen',
      ],
    ),
    Disease(
      id: '11',
      name: 'Dengue Fever',
      symptoms: [
        'High fever',
        'Joint pain',
        'Skin rash',
        'Headache',
      ],
      treatments: [
        'Drink oral rehydration fluids',
        'Take paracetamol',
        'Avoid NSAID medications',
        'Get enough rest',
        'Monitor platelet count',
      ],
    ),
    Disease(
      id: '12',
      name: 'Malaria',
      symptoms: [
        'Chills',
        'Fever',
        'Sweating',
        'Nausea',
      ],
      treatments: [
        'Take antimalarial medication',
        'Drink plenty of fluids',
        'Get bed rest',
        'Monitor temperature regularly',
        'Seek hospital care if severe',
      ],
    ),
    Disease(
      id: '13',
      name: 'Arthritis',
      symptoms: [
        'Joint pain',
        'Swelling',
        'Stiffness',
        'Reduced movement',
      ],
      treatments: [
        'Perform light exercises',
        'Use pain relief medication',
        'Apply hot or cold packs',
        'Maintain healthy weight',
        'Attend physical therapy sessions',
      ],
    ),
    Disease(
      id: '14',
      name: 'Gastritis',
      symptoms: [
        'Stomach pain',
        'Nausea',
        'Bloating',
        'Indigestion',
      ],
      treatments: [
        'Avoid spicy foods',
        'Take antacid medications',
        'Eat smaller meals',
        'Reduce alcohol intake',
        'Manage stress levels',
      ],
    ),
    Disease(
      id: '15',
      name: 'Anemia',
      symptoms: [
        'Fatigue',
        'Pale skin',
        'Shortness of breath',
        'Dizziness',
      ],
      treatments: [
        'Take iron supplements',
        'Eat iron-rich foods',
        'Increase vitamin C intake',
        'Get regular blood tests',
        'Follow doctor recommendations',
      ],
    ),
  ];

  static List<Disease> get diseases => _diseases;
}