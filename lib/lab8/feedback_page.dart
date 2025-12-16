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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),

      // ---------------- APPBAR ----------------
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
            Icon(Icons.feedback, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Gửi phản hồi',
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
                Colors.redAccent,
                Color(0xfff06292), // hồng nhạt
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      // ---------------- BODY ----------------
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----------- HỌ TÊN ------------
            const Text(
              "Họ tên",
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "Nhập họ tên",
                prefixIcon: const Icon(Icons.person, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 18),

            // ----------- ĐÁNH GIÁ SAO ------------
            const Text(
              "Đánh giá (1 - 5 sao)",
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 6),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black38),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButton<int>(
                value: _rating,
                underline: const SizedBox(),
                isExpanded: true,

                selectedItemBuilder: (context) {
                  return [
                    for (int i = 1; i <= 5; i++)
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text("$i sao"),
                        ],
                      ),
                  ];
                },

                items: [
                  for (int i = 1; i <= 5; i++)
                    DropdownMenuItem(
                      value: i,
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text("$i sao"),
                        ],
                      ),
                    ),
                ],

                onChanged: (value) {
                  setState(() {
                    _rating = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 18),

            // ----------- NỘI DUNG GÓP Ý ------------
            const Text(
              "Nội dung góp ý",
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 6),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black38),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  const Icon(Icons.comment, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _contentController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: "Nhập nội dung góp ý",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ----------- NÚT GỬI PHẢN HỒI ------------
            Center(
              child: SizedBox(
                width: 170,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  onPressed: () {
                    String name = _nameController.text.trim();
                    String content = _contentController.text.trim();

                    if (content.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Vui lòng nhập góp ý!"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      return;
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Cảm ơn $name đã góp ý!"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.send, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Gửi phản hồi',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
