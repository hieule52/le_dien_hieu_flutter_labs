import 'package:flutter/material.dart';

class HotelCard extends StatelessWidget {
  final String title;
  final double rating;
  final int reviews;
  final int stars;
  final String location;
  final int price;
  final String description;
  final String imageUrl;
  final String? hostNote;
  final String? alertNote;
  final String? paymentNote;

  const HotelCard({
    super.key,
    required this.title,
    required this.rating,
    required this.reviews,
    required this.stars,
    required this.location,
    required this.price,
    required this.description,
    required this.imageUrl,
    this.hostNote,
    this.alertNote,
    this.paymentNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== IMAGE =====
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 95,
                height: 95,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            // ===== CONTENT (QUAN TRỌNG: EXPANDED) =====
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // RATING
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          rating.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Xuất sắc · $reviews đánh giá",
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // LOCATION
                  Text(
                    location,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  // DESCRIPTION
                  Text(
                    description,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  if (hostNote != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      hostNote!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],

                  if (alertNote != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      alertNote!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],

                  if (paymentNote != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      paymentNote!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.green,
                      ),
                    ),
                  ],

                  const SizedBox(height: 6),

                  // PRICE
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "US\$$price",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
