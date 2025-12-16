import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/article.dart';

class NewsDetailScreen extends StatelessWidget {
  final Article article;
  NewsDetailScreen({required this.article});

  Future<void> _openOriginal() async {
    if (article.url != null) {
      final uri = Uri.parse(article.url!);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          'Chi tiết tin tức',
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

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== ẢNH BÀI VIẾT =====
            article.urlToImage != null
                ? Image.network(
                    article.urlToImage!,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_not_supported,
                      size: 120,
                      color: Colors.grey,
                    ),
                  )
                : const Icon(
                    Icons.image_not_supported,
                    size: 120,
                    color: Colors.grey,
                  ),

            const SizedBox(height: 20),

            // ===== NỘI DUNG BÀI VIẾT =====
            Text(
              article.content ??
                  article.description ??
                  "Không có nội dung chi tiết",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            // ===== NÚT MỞ BÀI GỐC =====
            ElevatedButton(
              onPressed: article.url == null ? null : _openOriginal,
              child: const Text("Mở bài viết gốc"),
            ),
          ],
        ),
      ),
    );
  }
}
