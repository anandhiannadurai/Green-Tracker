class Crop {
  int? id;
  String name;
  String type;
  String date;
  int quantity;
  String notes;

  Crop({
    this.id,
    required this.name,
    required this.type,
    required this.date,
    required this.quantity,
    required this.notes,
  });

  // Convert object to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'date': date,
      'quantity': quantity,
      'notes': notes,
    };
  }

  // Convert Map from SQLite to object
  factory Crop.fromMap(Map<String, dynamic> map) {
    return Crop(
      id: map['id'],
      name: map['name'],
      type: map['type'],
      date: map['date'],
      quantity: map['quantity'],
      notes: map['notes'],
    );
  }
}
