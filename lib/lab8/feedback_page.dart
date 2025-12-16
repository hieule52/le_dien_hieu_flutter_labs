import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  int _rating = 1;

  // ================= SUBMIT =================
  void _submitFeedback() {
    final name = _nameController.text.trim();
    final content = _contentController.text.trim();

    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập nội dung góp ý')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Cảm ơn ${name.isEmpty ? 'bạn' : name}!')),
    );

    _nameController.clear();
    _contentController.clear();
    setState(() => _rating = 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Gửi phản hồi',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/appbar.jpg', fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.45)),
          ],
        ),
      ),

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/background.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.65)),
          ),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 480),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black38,
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: _buildFeedbackForm(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= FORM =================
  Widget _buildFeedbackForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Center(
          child: Text(
            'GỬI PHẢN HỒI',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 24),

        const Text('Họ tên'),
        const SizedBox(height: 6),
        TextField(
          controller: _nameController,
          decoration: inputStyle(hint: 'Nhập họ tên', icon: Icons.person),
        ),

        const SizedBox(height: 18),

        const Text('Đánh giá'),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: boxStyle(),
          child: DropdownButton<int>(
            value: _rating,
            isExpanded: true,
            underline: const SizedBox(),
            items: List.generate(
              5,
              (i) => DropdownMenuItem(
                value: i + 1,
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 8),
                    Text('${i + 1} sao'),
                  ],
                ),
              ),
            ),
            onChanged: (v) => setState(() => _rating = v!),
          ),
        ),

        const SizedBox(height: 18),

        const Text('Nội dung góp ý'),
        const SizedBox(height: 6),
        TextField(
          controller: _contentController,
          maxLines: 4,
          decoration: inputStyle(
            hint: 'Nhập nội dung góp ý',
            icon: Icons.comment,
          ),
        ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.send),
            label: const Text(
              'Gửi phản hồi',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: _submitFeedback,
          ),
        ),
      ],
    );
  }
}

// ================= STYLE HELPERS =================
InputDecoration inputStyle({required String hint, required IconData icon}) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon),
    filled: true,
    fillColor: Colors.grey.shade100,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );
}

BoxDecoration boxStyle() {
  return BoxDecoration(
    color: Colors.grey.shade100,
    borderRadius: BorderRadius.circular(12),
  );
}
