import 'package:flutter/material.dart';

class HotelCard extends StatelessWidget {
  final String title;
  final double rating;
  final int reviews;
  final int stars;
  final String location;
  final int price;
  final String imageUrl;
  final String description;

  // Các trường tùy chọn cho Villa
  final String? hostNote; // "Được quản lý bởi một host cá nhân"
  final String? alertNote; // "Chỉ còn 1 căn..."
  final String? paymentNote; // "✔ Không cần thanh toán trước"

  const HotelCard({
    super.key,
    required this.title,
    required this.rating,
    required this.reviews,
    required this.stars,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.hostNote,
    this.alertNote,
    this.paymentNote,
  });

  String getRatingLabel(double score) {
    if (score >= 9) return "Xuất sắc";
    if (score >= 8) return "Rất tốt";
    if (score >= 7) return "Tốt";
    return "Khá";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ======== ẢNH BÊN TRÁI ========
          Container(
            width: 115,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // "Bao bữa sáng"
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.green[700],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(6),
                        topRight: Radius.circular(6),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    alignment: Alignment.center,
                    child: const Text(
                      "Bao bữa sáng",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // Ảnh khách sạn
                  Image.network(
                    imageUrl,
                    width: 115,
                    height: 105,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 105,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 10),

          // ======== THÔNG TIN BÊN PHẢI ========
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ========== NHÓM 1: căn trái ==========
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Tên + Tim
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.5,
                                    height: 1.1,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const Icon(
                                Icons.favorite_border,
                                color: Colors.black54,
                                size: 20,
                              ),
                            ],
                          ),

                          // Dòng host (nếu có)
                          if (hostNote != null) ...[
                            const SizedBox(height: 1),
                            Text(
                              hostNote!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                height: 1.2,
                              ),
                            ),
                          ],

                          const SizedBox(height: 3),

                          // Rating + đánh giá
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0052CC),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  rating.toStringAsFixed(1),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "${getRatingLabel(rating)} · $reviews đánh giá",
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  height: 1.1,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 3),

                          // Địa điểm
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 13,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(
                                  location,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12.5,
                                    height: 1.2,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ========== NHÓM 2: căn phải ==========
                  const SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          description,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "US\$$price",
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                        const Text(
                          "Đã bao gồm thuế và phí",
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11.5,
                            height: 1.3,
                          ),
                        ),

                        // Dòng đỏ + xanh cho Villa
                        if (alertNote != null) ...[
                          const SizedBox(height: 3),
                          Text(
                            alertNote!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 11.8,
                              height: 1.2,
                            ),
                          ),
                        ],
                        if (paymentNote != null)
                          Text(
                            "✔ $paymentNote",
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                              height: 1.2,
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
    );
  }
}
