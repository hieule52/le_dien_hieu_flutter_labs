import 'package:flutter/material.dart';
import 'register_page.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  // Key để quản lý Form và dùng validate()
  final _formKey = GlobalKey<FormState>();

  // Controllers để lấy dữ liệu nhập từ người dùng
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Biến để bật/tắt chế độ ẩn mật khẩu
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Cho phép scroll => tránh lỗi vượt màn hình trên web
      child: Form(
        key: _formKey, // Gắn key vào Form để hoạt động validate()
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Khoảng cách từ trên xuống (layout giống hình mẫu)
            const SizedBox(height: 200),

            // ============================
            // Ô nhập TÊN NGƯỜI DÙNG
            // ============================
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: "Tên người dùng",
                prefixIcon: const Icon(Icons.person), // icon người
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12), // bo góc
                ),
              ),
              // Validation: không được để trống
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập tên người dùng";
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // ============================
            // Ô nhập MẬT KHẨU
            // ============================
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword, // ẩn/hiện mật khẩu
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                prefixIcon: const Icon(Icons.lock), // icon khóa
                suffixIcon: IconButton(
                  icon: Icon(
                    // đổi icon theo chế độ ẩn/hiện
                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    // bật/tắt trạng thái ẩn mật khẩu
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12), // bo góc
                ),
              ),
              // Validation mật khẩu
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập mật khẩu";
                }
                if (value.length < 6) {
                  return "Mật khẩu phải >= 6 ký tự";
                }
                return null;
              },
            ),

            const SizedBox(height: 30),

            // ============================
            // NÚT ĐĂNG NHẬP
            // ============================
            SizedBox(
              width: 180,
              height: 45,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.login, size: 20), // icon đăng nhập
                label: const Text("Đăng nhập"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // nút xanh
                  foregroundColor: Colors.white, // chữ trắng
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // bo tròn nút
                  ),
                ),
                onPressed: () {
                  // kiểm tra các ô trong form có hợp lệ không
                  if (_formKey.currentState!.validate()) {
                    // Nếu OK => hiện snackbar thông báo thành công
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Đăng nhập thành công!")),
                    );
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            // ============================
            // NÚT CHUYỂN SANG ĐĂNG KÝ
            // ============================
            TextButton(
              child: const Text(
                "Chưa có tài khoản? Đăng ký",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                // Điều hướng sang màn hình Đăng ký
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
