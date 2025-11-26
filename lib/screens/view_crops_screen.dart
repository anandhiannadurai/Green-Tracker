import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../database/crop_model.dart';

class ViewCropsScreen extends StatefulWidget {
  const ViewCropsScreen({super.key});

  @override
  State<ViewCropsScreen> createState() => _ViewCropsScreenState();
}

class _ViewCropsScreenState extends State<ViewCropsScreen> {
  List<Crop> _cropList = [];

  Future<void> _loadCrops() async {
    final crops = await DBHelper().getCrops();
    setState(() {
      _cropList = crops;
    });
  }

  Future<void> _deleteCrop(int id) async {
    await DBHelper().deleteCrop(id);
    _loadCrops();
  }

  @override
  void initState() {
    super.initState();
    _loadCrops();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Crops'),
        backgroundColor: Colors.green,
      ),
      body: _cropList.isEmpty
          ? const Center(child: Text('No crops found'))
          : ListView.builder(
        itemCount: _cropList.length,
        itemBuilder: (context, index) {
          final crop = _cropList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(crop.name),
              subtitle: Text('Type: ${crop.type}\nDate: ${crop.date}\nQuantity: ${crop.quantity} kg\nNotes: ${crop.notes}'),
              isThreeLine: true,
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteCrop(crop.id!),
              ),
            ),
          );
        },
      ),
    );
  }
}
