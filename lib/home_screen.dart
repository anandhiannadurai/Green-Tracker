import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> options = [
      {
        "title": "Add Crop",
        "icon": Icons.add_circle_outline,
        "route": "/add_crop",
      },
      {
        "title": "View Crops",
        "icon": Icons.list_alt,
        "route": "/view_crops",
      },
      {
        "title": "Suggest Crop",
        "icon": Icons.agriculture,
        "route": "/suggest_crop",
      },
      {
        "title": "Guidance",
        "icon": Icons.lightbulb_outline,
        "route": "/guidance",
      },
      {
        "title": "Market Price",
        "icon": Icons.show_chart,
        "route": "/market_price",
      },
      {
        "title": "Fertilizer Tips",
        "icon": Icons.science,
        "route": "/fertilizer_tips",
      },
      {
        "title": "Feedback",
        "icon": Icons.feedback,
        "route": "/feedback",
      },
      {
        "title": "Contact Us",
        "icon": Icons.contact_mail,
        "route": "/contact_us",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F5),

      // 🌿 Modern AppBar
      appBar: AppBar(
        title: const Text('🌱 GREEN TRACKER'),
        centerTitle: true,
        elevation: 6,
        backgroundColor: Colors.green.shade700,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      // 🌿 Drawer
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade400, Colors.green.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              accountName: const Text(
                "Green Tracker",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              accountEmail: const Text("crop.support@greentracker.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.eco, color: Colors.green, size: 30),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add_circle_outline, color: Colors.green),
              title: const Text("Add Crop"),
              onTap: () => Navigator.pushNamed(context, "/add_crop"),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt, color: Colors.green),
              title: const Text("View Crops"),
              onTap: () => Navigator.pushNamed(context, "/view_crops"),
            ),
            ListTile(
              leading: const Icon(Icons.agriculture, color: Colors.green),
              title: const Text("Suggest Crop"),
              onTap: () => Navigator.pushNamed(context, "/suggest_crop"),
            ),
            ListTile(
              leading: const Icon(Icons.lightbulb_outline, color: Colors.green),
              title: const Text("Guidance"),
              onTap: () => Navigator.pushNamed(context, "/guidance"),
            ),
            ListTile(
              leading: const Icon(Icons.attach_money, color: Colors.green),
              title: const Text("Market Prices"),
              onTap: () => Navigator.pushNamed(context, "/market_prices"),
            ),
            ListTile(
              leading: const Icon(Icons.science, color: Colors.green),
              title: const Text("Fertilizer Tips"),
              onTap: () => Navigator.pushNamed(context, "/fertilizer_tips"),
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "🌿 Version 1.0.0",
                style: TextStyle(color: Colors.grey),
              ),
            )
          ],
        ),
      ),

      // 🌿 Grid Dashboard
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: options.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 18,
          mainAxisSpacing: 18,
        ),
        itemBuilder: (context, index) {
          final item = options[index];
          return InkWell(
            onTap: () => Navigator.pushNamed(context, item["route"]),
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade300, Colors.green.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(3, 3),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item["icon"], size: 50, color: Colors.white),
                    const SizedBox(height: 12),
                    Text(
                      item["title"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 6,
                            color: Colors.black45,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
