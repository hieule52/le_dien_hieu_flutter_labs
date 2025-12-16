import 'package:flutter/material.dart';

class HotelHeader extends StatelessWidget {
  const HotelHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Khối AppBar xanh + nút trắng nổi
        Stack(
          clipBehavior: Clip.none,
          children: [
            // ===== Nền xanh phía sau =====
            Container(
              color: const Color(0xFF0052CC),
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 14,
                bottom: 50, // tạo không gian để nút trắng nổi lên
              ),
            ),

            // ===== Nút trắng viền vàng vắt ngang ranh giới =====
            Positioned(
              bottom: -26, // 🔥 chồng xuống vùng trắng bên dưới
              left: 16,
              right: 16,
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFFFC107), width: 2),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.black,
                        size: 18,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),

                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Xung quanh vị trí hiện tại",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              height: 1.1,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "23 thg 10 – 24 thg 10",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 13,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // ===== Thanh Filter Bar =====
        Container(
          margin: const EdgeInsets.only(
            top: 26,
          ), // tạo không gian cho nút trắng nổi
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Colors.grey.shade200),
              bottom: BorderSide(color: Colors.grey.shade200),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _FilterItem(icon: Icons.sort, label: 'Sắp xếp'),
              _FilterItem(icon: Icons.tune, label: 'Lọc'),
              _FilterItem(icon: Icons.map_outlined, label: 'Bản đồ'),
            ],
          ),
        ),
      ],
    );
  }
}

// ================== Widget nhỏ cho item filter ==================
class _FilterItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FilterItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black87),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black)),
      ],
    );
  }
}
