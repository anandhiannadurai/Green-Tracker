import 'dart:async';
import 'package:flutter/material.dart';
import '../data/crop_guidance_data.dart';
import 'package:farm_tracker_update/utils/notification_service.dart';

class GuidanceModuleScreen extends StatefulWidget {
  final String cropName;

  const GuidanceModuleScreen({required this.cropName, Key? key}) : super(key: key);

  @override
  _GuidanceModuleScreenState createState() => _GuidanceModuleScreenState();
}

class _GuidanceModuleScreenState extends State<GuidanceModuleScreen> {
  int currentStepIndex = 0;
  int currentRepeatDay = 0;
  String? selectedReason;
  Timer? _notificationTimer;

  @override
  void initState() {
    super.initState();
    _scheduleNotification(); // ✅ first notification on screen open
  }

  @override
  void dispose() {
    _notificationTimer?.cancel();
    super.dispose();
  }

  /// ✅ Common 5-second test notification for each step
  void _scheduleNotification() {
    _notificationTimer?.cancel();
    _notificationTimer = Timer(const Duration(seconds: 5), () {
      NotificationService.instance.showNotification(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        title: "Task Reminder",
        body: "Please complete the task as per the given time.\n"
            "Once done mark it as Done, or select Not Done and give a reason.",
      );
    });
  }

  void _goToNextStep(int repeatDuration) {
    setState(() {
      selectedReason = null;
      if (repeatDuration > 0 && currentRepeatDay < repeatDuration - 1) {
        currentRepeatDay++;
      } else {
        currentRepeatDay = 0;
        currentStepIndex++;
      }
    });
    _scheduleNotification(); // ✅ schedule notification for next step
  }

  @override
  Widget build(BuildContext context) {
    final steps = cropGuidanceSteps[widget.cropName] ?? [];
    final currentStep = steps.isNotEmpty && currentStepIndex < steps.length
        ? steps[currentStepIndex]
        : null;
    final repeatDuration = currentStep?['repeatDuration'] ?? 0;
    double progress = steps.isNotEmpty ? currentStepIndex / steps.length : 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.cropName} Guidance'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: currentStepIndex < steps.length
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: progress,
              color: Colors.green,
              backgroundColor: Colors.grey[300],
              minHeight: 8,
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step ${currentStepIndex + 1} of ${steps.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      currentStep?['step'] ?? '',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (repeatDuration > 0)
                      Text(
                        "Repeat Day ${currentRepeatDay + 1} of $repeatDuration",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.orange.shade700,
                        ),
                      ),
                    const SizedBox(height: 30),
                    Text(
                      "Did you complete this step?",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton.icon(
                          icon: const Icon(Icons.check_circle, color: Colors.white),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () => _goToNextStep(repeatDuration),
                          label: const Text("Done",
                              style: TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.cancel, color: Colors.white),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                title: const Text('🛠 Why Not Done?'),
                                content: DropdownButtonFormField<String>(
                                  decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: 'Select a reason',
                                  ),
                                  value: selectedReason,
                                  items: commonReasons
                                      .map((reason) => DropdownMenuItem(
                                    value: reason,
                                    child: Text(reason),
                                  ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedReason = value;
                                    });
                                  },
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("Cancel"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (selectedReason != null) {
                                        Navigator.pop(context);
                                        showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                            ),
                                            content: Text(reasonSolutions[
                                            selectedReason!] ??
                                                'No solution available.'),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(context),
                                                child: const Text("OK"),
                                              )
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blueAccent,
                                    ),
                                    child: const Text("Get Solution"),
                                  ),
                                ],
                              ),
                            );
                          },
                          label: const Text("Not Done",
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        )
            : Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.celebration,
                  size: 60, color: Colors.green),
              const SizedBox(height: 16),
              Text(
                "🎉 All steps for ${widget.cropName} completed!",
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
