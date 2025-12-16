import 'package:flutter/material.dart';
import '../widgets/hotel_header.dart';
import '../widgets/hotel_card.dart';

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Column(
          children: [
            const HotelHeader(),

            Padding(
              padding: const EdgeInsets.only(left: 16, top: 6, bottom: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "757 chỗ nghỉ",
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: const [
                  HotelCard(
                    title: "aNhill Boutique",
                    rating: 9.5,
                    reviews: 95,
                    stars: 5,
                    location: "Huế · Cách bạn 0,6km",
                    price: 109,
                    description: "1 suite riêng tư: 1 giường",
                    imageUrl: "https://i.postimg.cc/Gpd6jB53/anhill.jpg",
                  ),
                  SizedBox(height: 12),
                  HotelCard(
                    title: "An Nam Hue Boutique",
                    rating: 9.2,
                    reviews: 34,
                    stars: 4,
                    location: "Cư Chánh · Cách bạn 0,9km",
                    price: 20,
                    description: "1 phòng khách sạn: 1 giường",
                    imageUrl: "https://i.postimg.cc/TPfBcy4d/annam.jpg",
                  ),
                  SizedBox(height: 12),
                  HotelCard(
                    title: "Huế Jade Hill Villa",
                    rating: 8.0,
                    reviews: 1,
                    stars: 5,
                    location: "Cư Chánh · Cách bạn 1,3km",
                    price: 285,
                    description:
                        "1 biệt thự nguyên căn – 1.000 m²:\n4 giường · 3 phòng ngủ · 1 phòng khách · 3 phòng tắm",
                    imageUrl: "https://i.postimg.cc/nLpN1sPn/jade.jpg",
                    hostNote: "Được quản lý bởi một host cá nhân",
                    alertNote: "Chỉ còn 1 căn với giá này trên Booking.com",
                    paymentNote: "Không cần thanh toán trước",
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
