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
import 'dart:ui';
import 'search_overlay.dart';

void main() {
  runApp(const MyApp());
}

// ================= NAVIGATION =================

// Dùng cho Drawer
void openFromDrawer(BuildContext context, Widget page) {
  Navigator.pop(context); // đóng drawer
  _openPage(context, page);
}

// Dùng cho button / card
void _openPage(BuildContext context, Widget page) {
  Navigator.push(
    context,
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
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

const double _searchHeight = 84;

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
        backgroundColor: Colors.white.withOpacity(0.12),
        child: Icon(icon, color: Colors.white),
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),

      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.white70,
      ),

      hoverColor: Colors.white.withOpacity(0.08),
      splashColor: Colors.white.withOpacity(0.12),

      onTap: onTap,
    );
  }

  Widget _quickButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return _HoverButton(icon: icon, label: label, onTap: onTap);
  }

  Widget _divider() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Divider(color: Colors.white.withOpacity(0.15), height: 24),
  );

  final List<Map<String, dynamic>> labs = [
    {'title': 'Lab 1 – Hello World', 'page': const Lab1HelloWorld()},
    {'title': 'Lab 2 – Place UI', 'page': const Lab2PlacePage()},
    {'title': 'Lab 3 – Layout & Widgets', 'page': const Lab3Page()},
    {
      'title': 'Lab 4 – Home Screen',
      'page': const HomeScreen(userName: 'Lê Diên Hiếu'),
    },
    {'title': 'Lab 5 – Hotel UI', 'page': const HotelListPage()},
    {'title': 'Lab 6 – Mini Apps', 'page': const Lab6MenuPage()},
    {'title': 'Lab 7 – Login Form', 'page': const LoginPage()},
    {'title': 'Lab 8 – News API', 'page': const Lab8MenuPage()},
    {'title': 'Lab 9 – Product API', 'page': const ProductPage()},
    {'title': 'Lab 10 – News App', 'page': NewsListScreen()},
    {'title': 'Lab 11 – Auth & Profile', 'page': const Lab11MenuPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/appbar.jpg', fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.1)),
            ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  centerTitle: true,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu_rounded, color: Colors.white),
                      splashRadius: 22,
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  title: const Text(
                    'Flutter Labs',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      drawer: Drawer(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            // ===== BACKGROUND IMAGE =====
            Positioned.fill(
              child: Image.asset('assets/background.jpg', fit: BoxFit.cover),
            ),

            // ===== OVERLAY NHẸ =====
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.35)),
            ),

            // ===== CONTENT =====
            SafeArea(
              child: Column(
                children: [
                  // ================= HEADER =================
                  SizedBox(
                    height: 180,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset('assets/appbar.jpg', fit: BoxFit.cover),
                        Container(color: Colors.black.withOpacity(0.45)),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: const [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.person,
                                  size: 36,
                                  color: Colors.indigo,
                                ),
                              ),
                              SizedBox(width: 14),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Lê Diên Hiếu',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'MSV: 22T1020610',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ================= GLASS PANEL =================
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: ListView(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          children: [
                            _labTile(
                              icon: Icons.book,
                              title: 'Lab 1 – Hello World',
                              onTap: () => openFromDrawer(
                                context,
                                const Lab1HelloWorld(),
                              ),
                            ),
                            _labTile(
                              icon: Icons.map,
                              title: 'Lab 2 – Place UI',
                              onTap: () => openFromDrawer(
                                context,
                                const Lab2PlacePage(),
                              ),
                            ),
                            _labTile(
                              icon: Icons.menu_book,
                              title: 'Lab 3 – Layout',
                              onTap: () =>
                                  openFromDrawer(context, const Lab3Page()),
                            ),

                            _divider(),

                            _labTile(
                              icon: Icons.home,
                              title: 'Lab 4 – Home Screen',
                              onTap: () => openFromDrawer(
                                context,
                                const HomeScreen(userName: 'Lê Diên Hiếu'),
                              ),
                            ),
                            _labTile(
                              icon: Icons.hotel,
                              title: 'Lab 5 – Hotel UI',
                              onTap: () => openFromDrawer(
                                context,
                                const HotelListPage(),
                              ),
                            ),
                            _labTile(
                              icon: Icons.apps,
                              title: 'Lab 6 – Mini Apps',
                              onTap: () =>
                                  openFromDrawer(context, const Lab6MenuPage()),
                            ),

                            _divider(),

                            _labTile(
                              icon: Icons.login,
                              title: 'Lab 7 – Login',
                              onTap: () =>
                                  openFromDrawer(context, const LoginPage()),
                            ),
                            _labTile(
                              icon: Icons.assignment,
                              title: 'Lab 8 – form',
                              onTap: () =>
                                  openFromDrawer(context, const Lab8MenuPage()),
                            ),
                            _labTile(
                              icon: Icons.api,
                              title: 'Lab 9 – Product API',
                              onTap: () =>
                                  openFromDrawer(context, const ProductPage()),
                            ),
                            _labTile(
                              icon: Icons.newspaper,
                              title: 'Lab 10 – News API',
                              onTap: () =>
                                  openFromDrawer(context, NewsListScreen()),
                            ),
                            _labTile(
                              icon: Icons.verified_user,
                              title: 'Lab 11 – Auth & Profile',
                              onTap: () => openFromDrawer(
                                context,
                                const Lab11MenuPage(),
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
          ],
        ),
      ),

      // ================= BODY (ANIMATION) =================
      body: Stack(
        children: [
          // ===== BACKGROUND IMAGE =====
          Positioned.fill(
            child: Image.asset('assets/background.jpg', fit: BoxFit.cover),
          ),

          // ===== DARK OVERLAY =====
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.55)),
          ),

          // ===== SEARCH FLOATING DƯỚI APPBAR =====
          Positioned(
            top: kToolbarHeight + 12,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 20,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: SearchOverlay(
                labs: labs,
                onSelect: (page) => _openPage(context, page),
              ),
            ),
          ),

          // ===== CONTENT (CHỪA CHỖ SEARCH) =====
          Positioned.fill(
            top: kToolbarHeight + 20 + 100 + 24,
            child: SingleChildScrollView(
              child: FadeTransition(
                opacity: _opacity,
                child: ScaleTransition(
                  scale: _scale,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 24),

                        // ===== IMAGE / GIF =====
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            'assets/dev.gif',
                            height: 220,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 28),

                        const Text(
                          'Lập trình ứng dụng\ncho các thiết bị di động',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Nhóm 3 • GV: Nguyễn Dũng',
                          style: TextStyle(fontSize: 15, color: Colors.white70),
                        ),

                        const SizedBox(height: 22),

                        const Text(
                          'Lê Diên Hiếu',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'MSV: 22T1020610',
                          style: TextStyle(fontSize: 14, color: Colors.white70),
                        ),

                        const SizedBox(height: 32),

                        const Text(
                          'Gợi ý nhanh',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 14),

                        Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          alignment: WrapAlignment.center,
                          children: [
                            _quickButton(
                              icon: Icons.book,
                              label: 'Lab 1',
                              onTap: () =>
                                  _openPage(context, const Lab1HelloWorld()),
                            ),
                            _quickButton(
                              icon: Icons.map,
                              label: 'Lab 2',
                              onTap: () =>
                                  _openPage(context, const Lab2PlacePage()),
                            ),
                            _quickButton(
                              icon: Icons.apps,
                              label: 'Lab 6',
                              onTap: () =>
                                  _openPage(context, const Lab6MenuPage()),
                            ),
                            _quickButton(
                              icon: Icons.verified_user,
                              label: 'Lab 11',
                              onTap: () =>
                                  _openPage(context, const Lab11MenuPage()),
                            ),
                          ],
                        ),

                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HoverButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HoverButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: _hover
                ? Colors.white.withOpacity(0.25)
                : Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: _hover ? Colors.white : Colors.white24),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.25),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          transform: _hover
              ? (Matrix4.identity()..scale(1.08))
              : Matrix4.identity(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 18, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
