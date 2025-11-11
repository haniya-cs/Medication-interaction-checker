import 'package:flutter/material.dart';
import 'interaction.dart';
import 'data.dart';
class InteractionChecker extends StatefulWidget {
  const InteractionChecker({super.key});

  @override
  State<InteractionChecker> createState() => _InteractionChecker();
}

class _InteractionChecker extends State<InteractionChecker> {
  final TextEditingController _drugAController = TextEditingController();
  final TextEditingController _drugBController = TextEditingController();

  String _resultText = 'Enter two medications to check for interactions.';
  Color _resultColor = Colors.grey.shade600;

  Color _colorForSeverity(String severity) {
    switch (severity.toUpperCase()) {
      case 'MAJOR':
        return Colors.red.shade600;
      case 'MINOR':
        return Colors.amber.shade700;
      default:
        return Colors.green.shade700;
    }
  }

  void _checkInteraction() {
    final drugA = _drugAController.text.trim();
    final drugB = _drugBController.text.trim();

    if (drugA.isEmpty || drugB.isEmpty) {
      setState(() {
        _resultText = '⚠️ Please enter both medication names.';
        _resultColor = Colors.orange.shade700;
      });
      return;
    }

    final match = datainteraction.firstWhere(
          (item) =>
      (item.drugA.toLowerCase() == drugA.toLowerCase() &&
          item.drugB.toLowerCase() == drugB.toLowerCase()) ||
          (item.drugA.toLowerCase() == drugB.toLowerCase() &&
              item.drugB.toLowerCase() == drugA.toLowerCase()),
      orElse: () => Interaction(
        drugA: '',
        drugB: '',
        severity: 'NONE',
        description: 'No known interactions found.',
      ),
    );

    setState(() {
      _resultColor = _colorForSeverity(match.severity);
      _resultText =
      '${match.severity == "NONE" ? "✅" : "⚠️"} ${match.severity} interaction: ${match.description}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('image.jpg', fit: BoxFit.cover),
          Container(color: Colors.white.withValues(alpha: 0.85)),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  children: [
                    Card(
                      color: Colors.white,
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: const [
                            Icon(Icons.local_hospital, size: 50, color: Colors.teal),
                            SizedBox(height: 16),
                            Text(
                              'Medication Interaction Checker',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Check for possible medication conflicts below.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    TextField(
                      controller: _drugAController,
                      decoration: InputDecoration(
                        labelText: 'Medication A',
                        prefixIcon: const Icon(Icons.medication_liquid),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextField(
                      controller: _drugBController,
                      decoration: InputDecoration(
                        labelText: 'Medication B',
                        prefixIcon: const Icon(Icons.medication),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            'Check Interaction',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 3,
                        ),
                        onPressed: _checkInteraction,
                      ),
                    ),
                    const SizedBox(height: 24),

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _resultColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _resultColor, width: 2),
                      ),
                      child: Text(
                        _resultText,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _resultColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}