import 'interaction.dart';
final List<Interaction> datainteraction = [
  Interaction(
    drugA: 'Warfarin',
    drugB: 'Ibuprofen',
    severity: 'MAJOR',
    description: 'Increased risk of severe internal bleeding. Consult your doctor immediately.',
  ),
  Interaction(
    drugA: 'Acetaminophen',
    drugB: 'Alcohol',
    severity: 'MAJOR',
    description: 'High risk of liver damage. Avoid combining these substances.',
  ),
  Interaction(
    drugA: 'SSRIs',
    drugB: 'Triptans',
    severity: 'MAJOR',
    description: 'Can cause Serotonin Syndrome — seek urgent medical help if symptoms occur.',
  ),
  Interaction(
    drugA: 'Tetracycline',
    drugB: 'Dairy',
    severity: 'MINOR',
    description: 'Dairy reduces antibiotic effectiveness by affecting absorption.',
  ),
  Interaction(
    drugA: 'Lisinopril',
    drugB: 'Cetirizine',
    severity: 'NONE',
    description: 'No known interactions found.',
  ),
];