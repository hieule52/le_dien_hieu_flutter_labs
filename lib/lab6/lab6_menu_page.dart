import 'package:flutter/material.dart';
import 'color_changer_page.dart';
import 'countdown_timer_page.dart';
import 'counter_page.dart';

class Lab6MenuPage extends StatelessWidget {
  const Lab6MenuPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Widget _menuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Card(
        elevation: 5,
        margin: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Lab 6 – Mini Apps',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: 0.4,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _menuItem(
              context: context,
              icon: Icons.color_lens_rounded,
              title: 'Đổi màu nền',
              color: Colors.teal,
              onTap: () => _open(context, const ColorChangerPage()),
            ),
            _menuItem(
              context: context,
              icon: Icons.timer_rounded,
              title: 'Đếm ngược thời gian',
              color: Colors.deepOrange,
              onTap: () => _open(context, const CountdownTimerPage()),
            ),
            _menuItem(
              context: context,
              icon: Icons.calculate_rounded,
              title: 'Ứng dụng đếm số',
              color: Colors.blue,
              onTap: () => _open(context, const CounterPage()),
            ),
          ],
        ),
      ),
    );
  }
}
