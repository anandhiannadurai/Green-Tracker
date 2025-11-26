class GuidanceStep {
  int? id;
  String cropName;
  int stepNumber;
  String stepDescription;
  String status; // 'Done' or 'Not Done'
  String? reason;
  String timestamp;

  GuidanceStep({
    this.id,
    required this.cropName,
    required this.stepNumber,
    required this.stepDescription,
    required this.status,
    this.reason,
    required this.timestamp,
  });

  // Convert a GuidanceStep to a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'cropName': cropName,
      'stepNumber': stepNumber,
      'stepDescription': stepDescription,
      'status': status,
      'reason': reason,
      'timestamp': timestamp,
    };
  }

  // Convert a Map to a GuidanceStep
  factory GuidanceStep.fromMap(Map<String, dynamic> map) {
    return GuidanceStep(
      id: map['id'],
      cropName: map['cropName'],
      stepNumber: map['stepNumber'],
      stepDescription: map['stepDescription'],
      status: map['status'],
      reason: map['reason'],
      timestamp: map['timestamp'],
    );
  }
}
