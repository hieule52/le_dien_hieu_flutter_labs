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
    //  Cơ bản
    {'name': 'Đỏ', 'color': Colors.red},
    {'name': 'Đỏ đậm', 'color': Colors.redAccent},
    {'name': 'Cam', 'color': Colors.orange},
    {'name': 'Cam đậm', 'color': Colors.deepOrange},
    {'name': 'Vàng', 'color': Colors.yellow},
    {'name': 'Vàng hổ phách', 'color': Colors.amber},

    //  Xanh lá
    {'name': 'Xanh lá', 'color': Colors.green},
    {'name': 'Xanh lá nhạt', 'color': Colors.lightGreen},
    {'name': 'Xanh ngọc', 'color': Colors.teal},
    {'name': 'Xanh mint', 'color': Color(0xff2ebf91)},

    // Xanh dương
    {'name': 'Xanh dương', 'color': Colors.blue},
    {'name': 'Xanh biển', 'color': Colors.lightBlue},
    {'name': 'Xanh indigo', 'color': Colors.indigo},
    {'name': 'Xanh cyan', 'color': Colors.cyan},

    // Tím / Hồng
    {'name': 'Tím', 'color': Colors.purple},
    {'name': 'Tím đậm', 'color': Colors.deepPurple},
    {'name': 'Hồng', 'color': Colors.pink},
    {'name': 'Hồng phấn', 'color': Colors.pinkAccent},

    // Trung tính
    {'name': 'Xám nhạt', 'color': Colors.grey.shade300},
    {'name': 'Xám', 'color': Colors.grey},
    {'name': 'Xám đậm', 'color': Colors.grey.shade800},
    {'name': 'Đen', 'color': Colors.black},
    {'name': 'Trắng', 'color': Colors.white},

    // Màu “xịn” dùng UI
    {'name': 'Midnight Blue', 'color': Color(0xff2c3e50)},
    {'name': 'Ocean Blue', 'color': Color(0xff2980b9)},
    {'name': 'Emerald', 'color': Color(0xff2ecc71)},
    {'name': 'Sunset Orange', 'color': Color(0xffe67e22)},
    {'name': 'Rose', 'color': Color(0xffe84393)},
    {'name': 'Lavender', 'color': Color(0xffa29bfe)},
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

  bool get _isDark => _backgroundColor.computeLuminance() < 0.4;

  @override
  Widget build(BuildContext context) {
    final textColor = _isDark ? Colors.white : Colors.black;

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
          '🎨 Đổi màu nền',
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

      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        color: _backgroundColor,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ===== ICON =====
              Icon(Icons.palette_rounded, size: 72, color: textColor),

              const SizedBox(height: 20),

              // ===== LABEL =====
              Text(
                'Màu hiện tại',
                style: TextStyle(
                  fontSize: 18,
                  color: textColor.withOpacity(0.75),
                ),
              ),

              const SizedBox(height: 6),

              // ===== COLOR NAME =====
              Text(
                _colorName,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  letterSpacing: 0.6,
                ),
              ),

              const SizedBox(height: 36),

              // ===== BUTTONS =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _changeColor,
                        icon: const Icon(Icons.color_lens),
                        label: const Text('Đổi màu'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.black.withOpacity(0.75),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _resetColor,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Đặt lại'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          foregroundColor: textColor,
                          side: BorderSide(
                            color: textColor.withOpacity(0.6),
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
