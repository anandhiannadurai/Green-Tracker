import 'package:flutter/material.dart';

class GuidanceModuleScreen extends StatefulWidget {
  final String cropName;

  const GuidanceModuleScreen({required this.cropName, super.key});

  @override
  State<GuidanceModuleScreen> createState() => _GuidanceModuleScreenState();
}

class _GuidanceModuleScreenState extends State<GuidanceModuleScreen> {
  List<String> steps = [
    'Prepare soil',
    'Add compost/fertilizer',
    'Plow field',
    'Sow seeds',
    'Water adequately',
    'Weed the area',
    'Check for pests',
    'Apply pesticides (if needed)',
    'Add manure',
    'Irrigate again',
    'Inspect growth',
    'Support plant stems',
    'Protect from animals',
    'Final weeding',
    'Harvest crop',
  ];

  List<bool> isStepDone = [];
  List<String?> reasons = [];
  List<String?> solutions = [];

  @override
  void initState() {
    super.initState();
    isStepDone = List.filled(steps.length, false);
    reasons = List.filled(steps.length, null);
    solutions = List.filled(steps.length, null);
  }

  void handleNotDoneReason(int index) async {
    final TextEditingController reasonController = TextEditingController();
    String? result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Why not done?'),
        content: TextField(
          controller: reasonController,
          decoration: const InputDecoration(hintText: 'Enter reason'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, null),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, reasonController.text),
            child: const Text('Submit'),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty) {
      String generatedSolution = generateSolution(widget.cropName, steps[index], result);

      setState(() {
        reasons[index] = result;
        solutions[index] = generatedSolution;
      });
    }
  }

  String generateSolution(String crop, String step, String reason) {
    // Simple dynamic rule-based mock solution generator
    if (reason.contains('insect')) {
      return 'Apply neem oil or organic pesticide to the $crop.';
    } else if (reason.contains('rain')) {
      return 'Delay $step until weather clears and drain excess water.';
    } else if (reason.contains('no water') || reason.contains('water')) {
      return 'Try alternative watering methods like drip irrigation.';
    } else {
      return 'Check with local agriculture officer for advice on "$reason".';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.cropName} - Guidance Steps'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: steps.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step ${index + 1}: ${steps[index]}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            isStepDone[index] = true;
                            reasons[index] = null;
                            solutions[index] = null;
                          });
                        },
                        icon: const Icon(Icons.check_circle),
                        label: const Text('Done'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            isStepDone[index] = false;
                          });
                          handleNotDoneReason(index);
                        },
                        icon: const Icon(Icons.cancel),
                        label: const Text('Not Done'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (reasons[index] != null)
                    Text('📝 Reason: ${reasons[index]}',
                        style: const TextStyle(color: Colors.black87)),
                  if (solutions[index] != null)
                    Text('💡 Solution: ${solutions[index]}',
                        style: const TextStyle(color: Colors.deepPurple)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
