import 'package:flutter/material.dart';

class FertilizerTipsScreen extends StatelessWidget {
  const FertilizerTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Basic crop → fertilizer tips (can expand later)
    final Map<String, String> tips = {
      "Rice": "Use Urea + DAP at early stage, apply Potash before flowering.",
      "Wheat": "Nitrogen in split doses, Phosphorus at sowing.",
      "Tomato": "Apply NPK 20:20:20 weekly, add organic compost.",
      "Potato": "Nitrogen before tuber initiation, Potash during bulking.",
      "Onion": "DAP at sowing, Potash before bulb formation.",
      "Sugarcane": "Apply Nitrogen frequently, Potash before grand growth stage.",
      "Maize": "Apply Nitrogen at 3 stages, Zinc sulphate at sowing.",
      "Cotton": "NPK balanced dose, apply Potash before flowering.",
      "Banana": "Organic manure + Urea every month, Potash for fruiting.",
      "Groundnut": "Gypsum at pegging stage, Phosphorus at sowing.",
      "Soybean": "Phosphorus at sowing, Potash before pod formation.",
      "Chili": "NPK weekly sprays, add compost for soil health.",
      "Brinjal": "Nitrogen split dose, Potash before flowering.",
      "Sunflower": "Phosphorus at sowing, Nitrogen in 3 splits.",
      "Mustard": "Balanced NPK dose, Sulphur improves oil content.",
      "Pulses (Lentil)": "DAP at sowing, minimal Nitrogen required.",
      "Tea": "Regular Nitrogen application, organic mulch recommended.",
      "Coffee": "Balanced NPK, Potash during berry formation.",
      "Apple": "Farmyard manure + NPK during dormant stage.",
      "Mango": "Organic compost, Potash before flowering stage."
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌱 Fertilizer Tips"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: tips.entries.map((entry) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.grass, color: Colors.green),
              title: Text(entry.key),
              subtitle: Text(entry.value),
            ),
          );
        }).toList(),
      ),
    );
  }
}
