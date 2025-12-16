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
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          article.title ?? 'Chi tiết tin tức',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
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
