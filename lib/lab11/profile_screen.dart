import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? user;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // ================= LOAD PROFILE =================
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    if (token == null) return;

    final res = await http.get(
      Uri.parse("https://dummyjson.com/auth/me"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (res.statusCode == 200) {
      setState(() {
        user = jsonDecode(res.body);
      });
    }
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false, // ❗ XÓA TOÀN BỘ STACK
    );
  }

  // ================= INFO ROW =================
  Widget infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.transparent,

      // ================= APPBAR =================
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/appbar.jpg', fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.45)),
          ],
        ),
      ),

      // ================= BODY =================
      body: user == null
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Stack(
              children: [
                // ===== BACKGROUND =====
                Positioned.fill(
                  child: Image.asset(
                    'assets/background.jpg',
                    fit: BoxFit.cover,
                  ),
                ),

                // ===== DARK OVERLAY =====
                Positioned.fill(
                  child: Container(color: Colors.black.withOpacity(0.45)),
                ),

                // ===== CONTENT =====
                LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),

                                // ===== PROFILE CARD =====
                                _buildProfileCard(),

                                const SizedBox(height: 24),

                                // ===== INFO CARD =====
                                _buildInfoCard(),

                                const Spacer(),

                                const SizedBox(height: 24),

                                // ===== LOGOUT =====
                                _buildLogoutButton(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }

  // ================= PROFILE CARD =================
  Widget _buildProfileCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          CircleAvatar(
            radius: 58,
            backgroundImage: NetworkImage(user!["image"]),
          ),
          const SizedBox(height: 16),
          Text(
            "${user!["firstName"]} ${user!["lastName"]}",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(user!["email"], style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  // ================= INFO CARD =================
  Widget _buildInfoCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          infoRow(Icons.person, "Username", user!["username"]),
          infoRow(Icons.cake, "Age", user!["age"].toString()),
          infoRow(Icons.wc, "Gender", user!["gender"]),
          infoRow(Icons.phone, "Phone", user!["phone"]),
          infoRow(Icons.bloodtype, "Blood", user!["bloodGroup"]),
          infoRow(Icons.height, "Height", "${user!["height"]} cm"),
          infoRow(Icons.monitor_weight, "Weight", "${user!["weight"]} kg"),
          infoRow(Icons.visibility, "Eye Color", user!["eyeColor"]),
          infoRow(
            Icons.brush,
            "Hair",
            "${user!["hair"]["color"]} - ${user!["hair"]["type"]}",
          ),
        ],
      ),
    );
  }

  // ================= LOGOUT BUTTON =================
  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: logout,
        icon: const Icon(Icons.logout),
        label: const Text(
          "Logout",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 6,
        ),
      ),
    );
  }
}
