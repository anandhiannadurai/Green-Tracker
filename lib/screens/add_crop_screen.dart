import 'package:flutter/material.dart';
import '../database/crop_model.dart';
import '../database/db_helper.dart';

class AddCropScreen extends StatefulWidget {
  const AddCropScreen({super.key});

  @override
  State<AddCropScreen> createState() => _AddCropScreenState();
}

class _AddCropScreenState extends State<AddCropScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String? _selectedCropType;

  final List<String> _cropTypes = [
    'Vegetable',
    'Fruit',
    'Grain',
    'Pulse',
    'Oilseed',
    'Spice',
    'Other'
  ];

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _dateController.text =
        "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
      });
    }
  }

  Future<void> _saveCrop() async {
    if (_formKey.currentState!.validate()) {
      Crop crop = Crop(
        name: _nameController.text,
        type: _selectedCropType ?? 'Other',
        date: _dateController.text,
        quantity: int.parse(_quantityController.text),
        notes: _notesController.text,
      );

      await DBHelper().insertCrop(crop);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Crop added successfully')),
      );

      Navigator.pop(context); // Go back to home or view crops
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Crop'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Crop Name'),
                validator: (value) =>
                value!.isEmpty ? 'Enter crop name' : null,
              ),
              const SizedBox(height: 10),

              // 🔽 Dropdown for Crop Type
              DropdownButtonFormField<String>(
                value: _selectedCropType,
                decoration: const InputDecoration(labelText: 'Crop Type'),
                items: _cropTypes
                    .map((type) => DropdownMenuItem(
                  value: type,
                  child: Text(type),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCropType = value;
                  });
                },
                validator: (value) =>
                value == null ? 'Select crop type' : null,
              ),
              const SizedBox(height: 10),

              // 📅 Date Picker for Planted Date
              TextFormField(
                controller: _dateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Date Planted',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: _pickDate,
                validator: (value) =>
                value!.isEmpty ? 'Pick a date' : null,
              ),
              const SizedBox(height: 10),

              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity (kg)'),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'Notes'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveCrop,
                style:
                ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text('Save Crop'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
