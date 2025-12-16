import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final TextEditingController _heightController = TextEditingController(
    text: '',
  );
  final TextEditingController _weightController = TextEditingController(
    text: '',
  );

  double? _bmi;
  String _category = '';
  Color _textColor = Colors.black;

  void _calculateBMI() {
    final h = double.tryParse(_heightController.text);
    final w = double.tryParse(_weightController.text);

    if (h == null || w == null || h <= 0 || w <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập chiều cao, cân nặng hợp lệ'),
        ),
      );
      return;
    }

    final heightInMeter = h / 100; // cm -> m
    final double bmi = w / (heightInMeter * heightInMeter);

    setState(() {
      _bmi = bmi;
      if (bmi < 18.5) {
        _category = 'Thiếu cân';
        _textColor = Colors.blue;
      } else if (bmi < 25) {
        _category = 'Bình thường';
        _textColor = Colors.green;
      } else if (bmi < 30) {
        _category = 'Thừa cân';
        _textColor = Colors.orange;
      } else {
        _category = 'Béo phì';
        _textColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe8f5e9),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.monitor_heart, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Tính chỉ số BMI',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff009688), // teal
                Color(0xff26a69a),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            // Chiều cao
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Chiều cao (cm)",
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
            const SizedBox(height: 4),

            TextField(
              controller: _heightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Cân nặng
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Cân nặng (kg)",
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
            const SizedBox(height: 4),

            TextField(
              controller: _weightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Nút tính BMI
            Center(
              child: SizedBox(
                width: 150,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff009688),
                  ),
                  onPressed: _calculateBMI,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.calculate, color: Colors.white, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'Tính BMI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (_bmi != null) ...[
              Text(
                "Chỉ số BMI: ${_bmi!.toStringAsFixed(2)}",
                style: TextStyle(
                  color: _textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Phân loại: $_category",
                style: TextStyle(
                  color: _textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
