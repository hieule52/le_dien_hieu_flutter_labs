import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class Lab11MenuPage extends StatefulWidget {
  const Lab11MenuPage({super.key});

  @override
  State<Lab11MenuPage> createState() => _Lab9MenuPageState();
}

class _Lab9MenuPageState extends State<Lab11MenuPage> {
  bool isLoading = true;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    setState(() {
      isLoggedIn = token != null;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return isLoggedIn ? const ProfileScreen() : const LoginScreen();
  }
}
