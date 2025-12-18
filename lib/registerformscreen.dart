import 'package:flutter/material.dart';

class RegisterFormScreen extends StatefulWidget {
  const RegisterFormScreen({super.key});

  @override
  State<RegisterFormScreen> createState() => _RegisterFormScreenState();
}

class _RegisterFormScreenState extends State<RegisterFormScreen> {
  // GlobalKey để quản lý và xác thực Form
  final _formKey = GlobalKey<FormState>();

  // Controllers để truy cập giá trị của TextField
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Biến trạng thái cho việc hiển thị/ẩn mật khẩu
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Biến trạng thái để kiểm tra xem đã cố gắng submit Form lần nào chưa
  bool _autoValidate = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Hàm xử lý khi nhấn nút Đăng Ký
  void _submitForm() {
    setState(() {
      _autoValidate = true;
    });

    if (_formKey.currentState!.validate()) {
      // Form hợp lệ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng ký tài khoản thành công!')),
      );
    } else {
      // Form không hợp lệ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng kiểm tra lại thông tin đăng ký!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Form Đăng Ký Tài Khoản',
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
          autovalidateMode: _autoValidate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: ListView(
            children: <Widget>[
              // --- CONTAINER GIỚI HẠN CHIỀU NGANG ---
              Center(
                child: SizedBox(
                  width: 500,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 1. Ô NHẬP HỌ TÊN
                      _buildTextFormField(
                        controller: _nameController,
                        labelText: 'Họ tên',
                        icon: Icons.person,
                        errorMessage: 'Vui lòng nhập họ tên',
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: 20),

                      // 2. Ô NHẬP EMAIL
                      _buildTextFormField(
                        controller: _emailController,
                        labelText: 'Email',
                        icon: Icons.email_outlined,
                        errorMessage: 'Vui lòng nhập email',
                        keyboardType: TextInputType.emailAddress,
                        customValidator: (value) {
                          if (value != null &&
                              value.isNotEmpty &&
                              !value.contains('@')) {
                            return 'Email không hợp lệ';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // 3. Ô NHẬP MẬT KHẨU
                      _buildPasswordTextFormField(
                        controller: _passwordController,
                        labelText: 'Mật khẩu',
                        isPasswordVisible: _isPasswordVisible,
                        toggleVisibility: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      // 4. Ô NHẬP XÁC NHẬN MẬT KHẨU
                      _buildPasswordTextFormField(
                        controller: _confirmPasswordController,
                        labelText: 'Xác nhận mật khẩu',
                        isPasswordVisible: _isConfirmPasswordVisible,
                        toggleVisibility: () {
                          setState(() {
                            _isConfirmPasswordVisible =
                                !_isConfirmPasswordVisible;
                          });
                        },
                        customValidator: (value) {
                          if (value != _passwordController.text) {
                            return 'Mật khẩu xác nhận không khớp';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),

                      // 5. NÚT ĐĂNG KÝ
                      SizedBox(
                        width: 180, // Thu hẹp chiều ngang nút Đăng Ký
                        child: ElevatedButton.icon(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          icon: const Icon(Icons.app_registration),
                          label: const Text(
                            'ĐĂNG KÝ',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // WIDGET CON RÚT GỌN CHO TEXT FIELD THƯỜNG (Họ tên, Email)
  // --------------------------------------------------
  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    required String errorMessage,
    required TextInputType keyboardType,
    String? Function(String?)? customValidator,
  }) {
    final isError = _autoValidate && controller.text.isEmpty;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        labelStyle: TextStyle(color: isError ? Colors.red : Colors.grey),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorMessage;
        }
        if (customValidator != null) {
          return customValidator(value);
        }
        return null;
      },
    );
  }

  // --------------------------------------------------
  // WIDGET CON RÚT GỌN CHO PASSWORD FIELD (Mật khẩu, Xác nhận)
  // --------------------------------------------------
  Widget _buildPasswordTextFormField({
    required TextEditingController controller,
    required String labelText,
    required bool isPasswordVisible,
    required VoidCallback toggleVisibility,
    String? Function(String?)? customValidator,
  }) {
    final isError = _autoValidate && controller.text.isEmpty;

    return TextFormField(
      controller: controller,
      obscureText: !isPasswordVisible,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: const Icon(Icons.lock_outline),
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(
            isPasswordVisible ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: toggleVisibility,
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2.0),
        ),
        labelStyle: TextStyle(color: isError ? Colors.red : Colors.grey),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Vui lòng nhập $labelText';
        }
        if (customValidator != null) {
          return customValidator(value);
        }
        return null;
      },
    );
  }
}
