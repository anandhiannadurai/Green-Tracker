import 'package:flutter/material.dart';

class MarketPriceScreen extends StatelessWidget {
  const MarketPriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Sample real-time like data (can be replaced later with API)
    final List<Map<String, String>> prices = [
      {"crop": "Tomato", "price": "₹30 / Kg"},
      {"crop": "Potato", "price": "₹25 / Kg"},
      {"crop": "Onion", "price": "₹28 / Kg"},
      {"crop": "Rice", "price": "₹50 / Kg"},
      {"crop": "Wheat", "price": "₹45 / Kg"},
      {"crop": "Sugarcane", "price": "₹3000 / Ton"},
      {"crop": "Banana", "price": "₹60 / Dozen"},
      {"crop": "Groundnut", "price": "₹70 / Kg"},
      {"crop": "Cotton", "price": "₹6500 / Quintal"},
      {"crop": "Maize", "price": "₹22 / Kg"},
      {"crop": "Soybean", "price": "₹55 / Kg"},
      {"crop": "Chilli", "price": "₹120 / Kg"},
      {"crop": "Mango", "price": "₹80 / Kg"},
      {"crop": "Coconut", "price": "₹12 / Piece"},
      {"crop": "Turmeric", "price": "₹150 / Kg"},
      {"crop": "Grapes", "price": "₹90 / Kg"},
      {"crop": "Apple", "price": "₹180 / Kg"},
      {"crop": "Tea", "price": "₹250 / Kg"},
      {"crop": "Coffee", "price": "₹400 / Kg"},
      {"crop": "Paddy", "price": "₹2000 / Quintal"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("📊 Market Prices"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: prices.length,
        itemBuilder: (context, index) {
          final item = prices[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.agriculture, color: Colors.green, size: 30),
              title: Text(item["crop"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Current Price"),
              trailing: Text(
                item["price"]!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
