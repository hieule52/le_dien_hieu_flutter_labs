import 'package:flutter/material.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  // Key để quản lý Form, dùng để validate()
  final _formKey = GlobalKey<FormState>();

  // Controllers để lấy dữ liệu từ các ô nhập
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Trạng thái ẩn/hiện mật khẩu
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey, // Gắn key vào Form để validate
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Khoảng cách phía trên form
          const SizedBox(height: 120),

          // ============================
          // Ô nhập HỌ TÊN
          // ============================
          TextFormField(
            controller: _nameController, // lấy giá trị người dùng nhập
            decoration: InputDecoration(
              labelText: "Họ tên", // tiêu đề trên ô
              prefixIcon: const Icon(Icons.person), // icon đầu vào
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            // Validate: không được bỏ trống
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Vui lòng nhập họ tên";
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          // ============================
          // Ô nhập EMAIL
          // ============================
          TextFormField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: "Email",
              prefixIcon: const Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) {
              // Không được để trống
              if (value == null || value.isEmpty) {
                return "Vui lòng nhập email";
              }
              // Regex kiểm tra định dạng email
              if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                return "Email không hợp lệ";
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          // ============================
          // Ô nhập MẬT KHẨU
          // ============================
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword, // ẩn/hiện mật khẩu
            decoration: InputDecoration(
              labelText: "Mật khẩu",
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  // Đổi icon tùy theo trạng thái
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  color: Colors.grey,
                ),
                onPressed: () {
                  // Bật/tắt hiện mật khẩu
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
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

          const SizedBox(height: 20),

          // ============================
          // Ô nhập XÁC NHẬN MẬT KHẨU
          // ============================
          TextFormField(
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            decoration: InputDecoration(
              labelText: "Xác nhận mật khẩu",
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Vui lòng xác nhận mật khẩu";
              }
              // Kiểm tra khớp mật khẩu
              if (value != _passwordController.text) {
                return "Mật khẩu không khớp";
              }
              return null;
            },
          ),

          const SizedBox(height: 30),

          // ============================
          // NÚT ĐĂNG KÝ
          // ============================
          SizedBox(
            width: 200,
            height: 45,
            child: ElevatedButton.icon(
              icon: const Icon(
                Icons.person_add_alt,
                size: 20,
              ), // icon thêm người
              label: const Text("Đăng ký"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // nền xanh
                foregroundColor: Colors.white, // chữ trắng
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // bo tròn nút
                ),
              ),
              onPressed: () {
                // validate() chạy toàn bộ form
                if (_formKey.currentState!.validate()) {
                  // Hiện thông báo khi hợp lệ
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Đăng ký thành công!")),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
