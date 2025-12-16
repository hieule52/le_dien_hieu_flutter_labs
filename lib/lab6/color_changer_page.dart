import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangerPage extends StatefulWidget {
  const ColorChangerPage({super.key});

  @override
  State<ColorChangerPage> createState() => _ColorChangerPageState();
}

class _ColorChangerPageState extends State<ColorChangerPage> {
  Color _backgroundColor = Colors.purple;
  String _colorName = 'Tím';

  final List<Map<String, dynamic>> _colorList = [
    {'name': 'Đỏ', 'color': Colors.red},
    {'name': 'Cam', 'color': Colors.orange},
    {'name': 'Vàng', 'color': Colors.yellow},
    {'name': 'Xanh lá', 'color': Colors.green},
    {'name': 'Xanh dương', 'color': Colors.blue},
    {'name': 'Tím', 'color': Colors.purple},
    {'name': 'Hồng', 'color': Colors.pink},
    {'name': 'Xám', 'color': Colors.grey},
    {'name': 'Đen', 'color': Colors.black},
    {'name': 'Trắng', 'color': Colors.white},
  ];

  void _changeColor() {
    final random = Random();
    final item = _colorList[random.nextInt(_colorList.length)];
    setState(() {
      _backgroundColor = item['color'];
      _colorName = item['name'];
    });
  }

  void _resetColor() {
    setState(() {
      _backgroundColor = Colors.purple;
      _colorName = 'Tím';
    });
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
          '🎨 Ứng dụng Đổi màu nền',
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
              colors: [
                Color(0xff11998e), // teal xanh
                Color(0xff38ef7d), // xanh lá nhạt
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: _backgroundColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Màu hiện tại',
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
              Text(
                _colorName,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _changeColor,
                    icon: const Icon(Icons.color_lens),
                    label: const Text('Đổi màu'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _resetColor,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Đặt lại'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
