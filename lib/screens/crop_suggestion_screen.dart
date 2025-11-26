import 'package:flutter/material.dart';
import '../screens/guidance_module_screen.dart';

class CropSuggestionScreen extends StatefulWidget {
  const CropSuggestionScreen({super.key});

  @override
  _CropSuggestionScreenState createState() => _CropSuggestionScreenState();
}

class _CropSuggestionScreenState extends State<CropSuggestionScreen> {
  final List<String> districts = [
    'Chennai', 'Coimbatore', 'Madurai', 'Trichy', 'Salem',
    'Erode', 'Thanjavur', 'Tirunelveli', 'Vellore', 'Tiruppur'
  ];

  final List<String> soilTypes = [
    'Loamy', 'Clay', 'Sandy', 'Red Soil', 'Black Soil'
  ];

  final List<String> seasons = ['Summer', 'Rainy', 'Winter'];

  final List<Map<String, String>> cropData = [
    {'name': 'Tomato', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Potato', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Wheat', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Long-Term'},
    {'name': 'Rice', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
    {'name': 'Maize', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Sugarcane', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
    {'name': 'Cotton', 'soil': 'Black Soil', 'season': 'Summer', 'type': 'Long-Term'},
    {'name': 'Brinjal', 'soil': 'Loamy', 'season': 'Rainy', 'type': 'Short-Term'},
    {'name': 'Carrot', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Groundnut', 'soil': 'Red Soil', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Chilli', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Onion', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Sunflower', 'soil': 'Loamy', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Turmeric', 'soil': 'Clay', 'season': 'Rainy', 'type': 'Long-Term'},
    {'name': 'Garlic', 'soil': 'Sandy', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Bajra', 'soil': 'Sandy', 'season': 'Summer', 'type': 'Short-Term'},
    {'name': 'Mustard', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Soybean', 'soil': 'Black Soil', 'season': 'Rainy', 'type': 'Short-Term'},
    {'name': 'Cabbage', 'soil': 'Loamy', 'season': 'Winter', 'type': 'Short-Term'},
    {'name': 'Peas', 'soil': 'Clay', 'season': 'Winter', 'type': 'Short-Term'},
  ];

  String? selectedDistrict;
  String? selectedSoil;
  String? selectedSeason;

  List<Map<String, String>> getSuggestedCrops() {
    return cropData.where((crop) {
      return crop['soil'] == selectedSoil && crop['season'] == selectedSeason;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = getSuggestedCrops();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crop Suggestion'),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F5F5), Color(0xFFE8F5E9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 🌾 District Dropdown
              DropdownButtonFormField<String>(
                value: selectedDistrict,
                decoration: const InputDecoration(
                  labelText: 'Select District',
                  border: OutlineInputBorder(),
                ),
                items: districts.map((district) {
                  return DropdownMenuItem(
                    value: district,
                    child: Text(district),
                  );
                }).toList(),
                onChanged: (value) => setState(() => selectedDistrict = value),
              ),
              const SizedBox(height: 12),

              // 🧪 Soil Dropdown
              DropdownButtonFormField<String>(
                value: selectedSoil,
                decoration: const InputDecoration(
                  labelText: 'Select Soil Type',
                  border: OutlineInputBorder(),
                ),
                items: soilTypes.map((soil) {
                  return DropdownMenuItem(
                    value: soil,
                    child: Text(soil),
                  );
                }).toList(),
                onChanged: (value) => setState(() => selectedSoil = value),
              ),
              const SizedBox(height: 12),

              // 🌦️ Season Dropdown
              DropdownButtonFormField<String>(
                value: selectedSeason,
                decoration: const InputDecoration(
                  labelText: 'Select Season',
                  border: OutlineInputBorder(),
                ),
                items: seasons.map((season) {
                  return DropdownMenuItem(
                    value: season,
                    child: Text(season),
                  );
                }).toList(),
                onChanged: (value) => setState(() => selectedSeason = value),
              ),
              const SizedBox(height: 20),

              // 🔍 Results
              if (selectedSoil != null && selectedSeason != null)
                Expanded(
                  child: suggestions.isEmpty
                      ? const Center(child: Text('No suitable crops found.'))
                      : ListView.builder(
                    itemCount: suggestions.length,
                    itemBuilder: (context, index) {
                      final crop = suggestions[index];
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                crop['name']!,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text('Soil: ${crop['soil']}'),
                              Text('Season: ${crop['season']}'),
                              Text('Type: ${crop['type']}'),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.agriculture_outlined),
                                  label: const Text('View Guidance'),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => GuidanceModuleScreen(
                                          cropName: crop['name']!,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
