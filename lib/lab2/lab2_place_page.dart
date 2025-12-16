import 'package:flutter/material.dart';

class Lab2PlacePage extends StatelessWidget {
  const Lab2PlacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),

        title: const Text(
          'Lab 2 – Place Pages',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),

        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            // ===== BACKGROUND IMAGE =====
            Image.asset('assets/appbar.jpg', fit: BoxFit.cover),

            // ===== DARK OVERLAY (để chữ nổi) =====
            Container(color: Colors.black.withOpacity(0.45)),
          ],
        ),
      ),

      body: ListView(
        children: [
          // IMAGE
          Image.network(
            "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
          ),

          // TITLE SECTION
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Oeschinen Lake Campground",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Kandersteg, Switzerland",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.star, color: Colors.red),
                const SizedBox(width: 4),
                const Text("41"),
              ],
            ),
          ),

          // BUTTON SECTION
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _ActionButton(icon: Icons.call, label: "CALL"),
                _ActionButton(icon: Icons.near_me, label: "ROUTE"),
                _ActionButton(icon: Icons.share, label: "SHARE"),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // TEXT SECTION
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Lake Oeschinen lies at the foot of the Blüemlisalp in the "
              "Bernese Alps. Situated 1,578 meters above sea level, it "
              "is one of the larger Alpine Lakes. A gondola ride from "
              "Kandersteg, followed by a half-hour walk through pastures "
              "and pine forest, leads you to the lake, which warms to "
              "20 degrees Celsius in the summer. Activities enjoyed "
              "here include rowing, and riding the summer toboggan run.",
              style: TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
