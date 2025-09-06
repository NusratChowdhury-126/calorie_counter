import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {"icon": Icons.apple, "title": "Fruits", "page": const FruitsPage()},
      {"icon": Icons.eco, "title": "Vegetables", "page": const VegetablesPage()},
      {"icon": Icons.local_drink, "title": "Juices", "page": const JuicesPage()},
      {"icon": Icons.fastfood, "title": "Fast Food", "page": const FastFoodPage()},
      {"icon": Icons.local_pizza, "title": "Snacks", "page": const SnacksPage()},
      {"icon": Icons.coffee, "title": "Drinks", "page": const DrinksPage()},
      {"icon": Icons.grain, "title": "Carbs", "page": const CarbsPage()},
      {"icon": Icons.fitness_center, "title": "Proteins", "page": const ProteinsPage()},
      {"icon": Icons.local_fire_department, "title": "Fat", "page": const FatPage()},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Food & Calories"),
        backgroundColor: Colors.lime,
      ),
      body: Stack(
        children: [
          // ✅ Background image
          Positioned.fill(
            child: Image.asset(
              "assets/updated.jpeg", // your background
              fit: BoxFit.cover,
            ),
          ),

          // ✅ Foreground grid
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3 per row
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1, // square
              ),
              itemBuilder: (context, index) {
                final it = items[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => it['page'] as Widget),
                    );
                  },
                  child: Card(
                    color: Colors.white.withOpacity(0.9),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(it['icon'] as IconData,
                            color: Colors.lime, size: 32),
                        const SizedBox(height: 6),
                        Text(
                          it['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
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
    );
  }
}

/// ------------------ Pages ------------------

class FruitsPage extends StatelessWidget {
  const FruitsPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Fruits", "Track fruits 🍎🍌🍇");
}

class VegetablesPage extends StatelessWidget {
  const VegetablesPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Vegetables", "Track vegetables 🥦🥕🥬");
}

class JuicesPage extends StatelessWidget {
  const JuicesPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Juices", "Track juices 🥤🍊🍎");
}

class FastFoodPage extends StatelessWidget {
  const FastFoodPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Fast Food", "Track fast food 🍔🍟🍕");
}

class SnacksPage extends StatelessWidget {
  const SnacksPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Snacks", "Track snacks 🍪🍫🍩");
}

class DrinksPage extends StatelessWidget {
  const DrinksPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Drinks", "Track drinks ☕🥤🍷");
}

class CarbsPage extends StatelessWidget {
  const CarbsPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Carbs", "Track carbs 🍚🥖🥯");
}

class ProteinsPage extends StatelessWidget {
  const ProteinsPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Proteins", "Track proteins 🍗🥩🥚");
}

class FatPage extends StatelessWidget {
  const FatPage({super.key});
  @override
  Widget build(BuildContext context) => _simplePage(context, "Fat", "Track fat 🧀🥑🥓");
}

/// Reusable page builder
Widget _simplePage(BuildContext context, String title, String text) {
  return Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: Colors.lime),
    body: Center(
      child: Text(
        text,
        style: const TextStyle(fontSize: 20),
        textAlign: TextAlign.center,
      ),
    ),
  );
}
