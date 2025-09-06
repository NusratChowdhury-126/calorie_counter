import 'package:flutter/material.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Food"),
        backgroundColor: Colors.lime,
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset("assets/avacado.jpg", fit: BoxFit.fill),
          ),
          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 90),

                // Open camera button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lime,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    // Future: add camera functionality
                  },
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Open Camera"),
                ),
                const SizedBox(height: 40),

                // Upload from gallery button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lime,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    // Future: add gallery functionality
                  },
                  icon: const Icon(Icons.photo_library),
                  label: const Text("Upload from Gallery"),
                ),
                const SizedBox(height: 30),

                // Instruction text
                const Text(
                  "Scan your food to detect calories",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
