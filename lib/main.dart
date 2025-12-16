import 'package:flutter/material.dart';
import 'lab1/lab1_hello_world.dart';
import 'lab2/lab2_place_page.dart';
import 'lab3/lab3_page.dart';
import 'lab4/home_screen.dart';
import 'lab5/pages/hotel_list_page.dart';
import 'lab6/lab6_menu_page.dart';
import 'lab7/login_page.dart';
import 'lab8/lab8_menu_page.dart';
import 'lab9/product_page.dart';
import 'lab10/screens/news_list_screen.dart';
import 'lab11/lab11_menu_page.dart';

void main() {
  runApp(const MyApp());
}

void _openLab(BuildContext context, Widget page) {
  Navigator.of(context).pop();
  Navigator.of(context).push(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(0.1, 0),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    ),
  );
}

// ================= APP =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// ================= HOME =================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scale = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _labTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade50,
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ================= APPBAR =================
      appBar: AppBar(
        centerTitle: true,
        elevation: 4,
        shadowColor: Colors.black26,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Flutter Labs',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
          ),
        ),
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 36, color: Colors.blue),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Lê Diên Hiếu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'MSV: 22T1020610',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            _labTile(
              icon: Icons.book,
              title: 'Lab 1 – Hello World',
              onTap: () => _openLab(context, const Lab1HelloWorld()),
            ),
            _labTile(
              icon: Icons.map,
              title: 'Lab 2 – Place UI',
              onTap: () => _openLab(context, const Lab2PlacePage()),
            ),
            _labTile(
              icon: Icons.menu_book,
              title: 'Lab 3 – Layout',
              onTap: () => _openLab(context, const Lab3Page()),
            ),
            const Divider(),
            _labTile(
              icon: Icons.home,
              title: 'Lab 4 – Home Screen',
              onTap: () =>
                  _openLab(context, const HomeScreen(userName: 'Lê Diên Hiếu')),
            ),
            _labTile(
              icon: Icons.hotel,
              title: 'Lab 5 – Hotel UI',
              onTap: () => _openLab(context, const HotelListPage()),
            ),
            _labTile(
              icon: Icons.apps,
              title: 'Lab 6 – Mini Apps',
              onTap: () => _openLab(context, const Lab6MenuPage()),
            ),
            const Divider(),
            _labTile(
              icon: Icons.login,
              title: 'Lab 7 – Login',
              onTap: () => _openLab(context, const LoginPage()),
            ),
            _labTile(
              icon: Icons.assignment,
              title: 'Lab 8 – News API',
              onTap: () => _openLab(context, const Lab8MenuPage()),
            ),
            _labTile(
              icon: Icons.api,
              title: 'Lab 9 – Product API',
              onTap: () => _openLab(context, const ProductPage()),
            ),
            _labTile(
              icon: Icons.newspaper,
              title: 'Lab 10 – News App',
              onTap: () => _openLab(context, NewsListScreen()),
            ),
            _labTile(
              icon: Icons.verified_user,
              title: 'Lab 11 – Auth & Profile',
              onTap: () => _openLab(context, const Lab11MenuPage()),
            ),
          ],
        ),
      ),

      // ================= BODY (ANIMATION) =================
      body: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: ScaleTransition(
            scale: _scale,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                elevation: 10,
                shadowColor: Colors.indigo.withOpacity(0.25),
                margin: const EdgeInsets.all(20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 30,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ===== IMAGE =====
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/dev.gif',
                          width: 500,
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ===== TITLE =====
                      const Text(
                        'Lập trình ứng dụng cho các thiết bị di động',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 14),

                      // ===== INFO =====
                      Text(
                        'Nhóm 3',
                        style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Giảng viên: Nguyễn Dũng',
                        style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      ),

                      const SizedBox(height: 14),
                      const Divider(height: 1),

                      const SizedBox(height: 14),

                      // ===== STUDENT =====
                      const Text(
                        'Lê Diên Hiếu',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'MSV: 22T1020610',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
