import 'package:flutter/material.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  // GlobalKey để quản lý và xác thực Form
  final _formKey = GlobalKey<FormState>();

  // Controllers để truy cập giá trị của TextField
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Biến trạng thái cho việc hiển thị/ẩn mật khẩu
  bool _isPasswordVisible = false;

  // Biến trạng thái để kiểm tra xem đã cố gắng submit Form lần nào chưa
  // Dùng để hiển thị lỗi mà không cần gọi setState liên tục khi gõ
  bool _autoValidate = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Hàm xử lý khi nhấn nút Đăng Nhập
  void _submitForm() {
    setState(() {
      _autoValidate = true; // Bật chế độ hiển thị lỗi ngay lập tức
    });

    if (_formKey.currentState!.validate()) {
      // Form hợp lệ (Tài khoản và Mật khẩu không trống)

      // Xử lý logic đăng nhập (ví dụ: gọi API, chuyển trang)
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đăng nhập thành công!')));
      // Bạn có thể thêm Navigator.push ở đây để chuyển sang trang khác
    } else {
      // Form không hợp lệ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng kiểm tra lại thông tin đăng nhập!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Form Đăng Nhập',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        elevation: 4,
      ),

      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          // Bật chế độ tự động xác thực khi đã cố gắng submit (chế độ này giúp hiển thị lỗi sau lần nhấn nút đầu tiên)
          autovalidateMode: _autoValidate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: ListView(
            children: <Widget>[
              // ------------------------------------------
              // 1. Ô NHẬP TÀI KHOẢN
              // ------------------------------------------
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Nhập tài khoản',
                  hintText: 'Nhập tài khoản của bạn',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: const OutlineInputBorder(),
                  // Custom border error
                  errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2.0),
                  ),
                  focusedErrorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2.0),
                  ),
                  labelStyle: TextStyle(
                    color: _autoValidate && _usernameController.text.isEmpty
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tài khoản'; // Dòng chữ lỗi
                  }
                  return null; // Hợp lệ
                },
              ),
              const SizedBox(height: 20),

              // ------------------------------------------
              // 2. Ô NHẬP MẬT KHẨU
              // ------------------------------------------
              TextFormField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible, // Bật/tắt hiển thị mật khẩu
                decoration: InputDecoration(
                  labelText: 'Nhập mật khẩu',
                  hintText: 'Nhập mật khẩu của bạn',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                  // Nút iconbutton để bật tắt hiển thị mật khẩu
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  // Custom border error
                  errorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2.0),
                  ),
                  focusedErrorBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2.0),
                  ),
                  labelStyle: TextStyle(
                    color: _autoValidate && _passwordController.text.isEmpty
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập mật khẩu'; // Dòng chữ lỗi
                  }
                  return null; // Hợp lệ
                },
              ),
              const SizedBox(height: 30),

              // ------------------------------------------
              // 3. NÚT ĐĂNG NHẬP (Màu tím, chữ trắng, có icon)
              // ------------------------------------------
              Center(
                child: SizedBox(
                  width: 180, // <-- CHIỀU RỘNG MỚI CHO NÚT (Ví dụ: 250px)
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      // Không cần dùng minimumSize: Size(double.infinity, 50) vì SizedBox đã giới hạn
                    ),
                    icon: const Icon(Icons.login),
                    label: const Text(
                      'ĐĂNG NHẬP',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
