import 'package:flutter/material.dart';

class FeedbackFormScreen extends StatefulWidget {
  const FeedbackFormScreen({super.key});

  @override
  State<FeedbackFormScreen> createState() => _FeedbackFormScreenState();
}

class _FeedbackFormScreenState extends State<FeedbackFormScreen> {
  // GlobalKey để quản lý và xác thực Form
  final _formKey = GlobalKey<FormState>();

  // Controllers và biến trạng thái
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  String? _selectedRating; // Giá trị cho ComboBox (Đánh giá)

  bool _autoValidate = false;

  // Màu sắc & Định nghĩa viền
  static const Color _kOrange = Color(0xFFFF9900);
  static const Color _kRed = Color(0xFFDC143C);
  final BorderRadius _borderRadius = const BorderRadius.all(
    Radius.circular(10.0),
  );

  // Danh sách các lựa chọn đánh giá
  final List<String> _ratingOptions = [
    '5 Sao',
    '4 Sao',
    '3 Sao',
    '2 Sao',
    '1 Sao',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // Hàm xử lý khi nhấn nút Gửi Phản Hồi
  void _submitForm() {
    setState(() {
      _autoValidate = true;
    });
    if (_formKey.currentState!.validate()) {
      // Form hợp lệ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Phản hồi của bạn đã được gửi thành công!'),
        ),
      );
    } else {
      // Form không hợp lệ
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Vui lòng điền đầy đủ và chính xác các thông tin bắt buộc.',
          ),
        ),
      );
    }
  }

  // --------------------------------------------------
  // WIDGET CON RÚT GỌN CHO TEXT FIELD THƯỜNG (Họ tên)
  // --------------------------------------------------
  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    required String errorMessage,
  }) {
    final bool isError = _autoValidate && controller.text.isEmpty;

    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        // Viền thường
        border: OutlineInputBorder(borderRadius: _borderRadius),
        focusedBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kOrange, width: 2.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
        ),

        // Viền lỗi
        errorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),

        labelStyle: TextStyle(color: isError ? _kRed : Colors.grey),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return errorMessage;
        return null;
      },
    );
  }

  // --------------------------------------------------
  // WIDGET CHO Ô NỘI DUNG GÓP Ý (Multi-line)
  // --------------------------------------------------
  Widget _buildContentTextFormField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    required String errorMessage,
    required int minLines,
  }) {
    final bool isError = _autoValidate && controller.text.isEmpty;

    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.multiline,
      minLines: minLines,
      maxLines: null,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(bottom: 100), // Đẩy icon lên trên cùng
          child: Icon(icon, size: 24),
        ),
        alignLabelWithHint: true,
        // Viền
        border: OutlineInputBorder(borderRadius: _borderRadius),
        focusedBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kOrange, width: 2.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
        ),

        // Viền lỗi
        errorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),

        labelStyle: TextStyle(color: isError ? _kRed : Colors.grey),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return errorMessage;
        return null;
      },
    );
  }

  // --------------------------------------------------
  // WIDGET CHO COMBOBOX (Đánh giá)
  // --------------------------------------------------
  Widget _buildDropdownField() {
    final bool isError = _autoValidate && _selectedRating == null;

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: 'Đánh giá (1-5 sao)',
        prefixIcon: const Icon(Icons.star_border),
        // Viền
        border: OutlineInputBorder(borderRadius: _borderRadius),
        focusedBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kOrange, width: 2.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
        ),

        // Viền lỗi
        errorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: const BorderSide(color: _kRed, width: 2.0),
        ),

        labelStyle: TextStyle(color: isError ? _kRed : Colors.grey),
      ),
      value: _selectedRating,
      hint: const Text('Chọn số sao bạn muốn đánh giá'),
      icon: const Icon(Icons.arrow_drop_down),
      isExpanded: true,
      items: _ratingOptions.map((String value) {
        return DropdownMenuItem<String>(value: value, child: Text(value));
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedRating = newValue;
        });
      },
      validator: (value) {
        if (value == null) return 'Vui lòng chọn mức đánh giá';
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --------------------------------------------------
      // APP BAR (Nền cam, chữ trắng)
      // --------------------------------------------------
      appBar: AppBar(
        title: const Text(
          'Gửi phản hồi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _kOrange,
        centerTitle: true,
        elevation: 4,
      ),

      // --------------------------------------------------
      // BODY (Nền trắng)
      // --------------------------------------------------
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
              Center(
                child: SizedBox(
                  width: 450, // Giới hạn chiều rộng tối đa cho Form
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 1. Ô NHẬP HỌ TÊN (Chiều rộng 100% của 450)
                      SizedBox(
                        width: double.infinity,
                        child: _buildTextFormField(
                          controller: _nameController,
                          labelText: 'Họ tên',
                          icon: Icons.person_outline,
                          errorMessage: 'Vui lòng nhập họ tên',
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 2. Ô COMBOBOX ĐÁNH GIÁ (Chiều rộng bằng ô Họ tên)
                      SizedBox(
                        width: double.infinity,
                        child: _buildDropdownField(),
                      ),
                      const SizedBox(height: 20),

                      // 3. NỘI DUNG GÓP Ý (Gấp 3 lần chiều cao)
                      SizedBox(
                        width: double.infinity,
                        child: _buildContentTextFormField(
                          controller: _contentController,
                          labelText: 'Nội dung góp ý',
                          icon: Icons.edit_note,
                          errorMessage: 'Vui lòng nhập nội dung góp ý',
                          minLines: 5,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // 4. NÚT GỬI PHẢN HỒI (Kích cỡ nhỏ hơn, nền cam)
                      SizedBox(
                        width: 200, // Chiều rộng cố định nhỏ
                        child: ElevatedButton.icon(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _kOrange,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            minimumSize: const Size(double.infinity, 45),
                          ),
                          icon: const Icon(Icons.send, size: 18),
                          label: const Text(
                            'GỬI PHẢN HỒI',
                            style: TextStyle(
                              fontSize: 16,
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
}
