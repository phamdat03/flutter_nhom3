import 'package:flutter/material.dart';

class FormTinhBMI extends StatefulWidget {
  const FormTinhBMI({super.key});

  @override
  State<FormTinhBMI> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<FormTinhBMI> {
  // GlobalKey để quản lý và xác thực Form
  final _formKey = GlobalKey<FormState>();

  // Controllers để truy cập giá trị của TextField
  final TextEditingController _heightController =
      TextEditingController(); // Chiều cao (m)
  final TextEditingController _weightController =
      TextEditingController(); // Cân nặng (kg)

  // Biến trạng thái để kiểm tra xem đã cố gắng submit Form lần nào chưa
  bool _autoValidate = false;

  // Biến trạng thái kết quả
  double _bmiResult = 0.0;
  String _classification = '';

  // Màu sắc
  static const Color _kMintGreen = Color(0xFF3EB489); // Màu xanh mint đậm
  static const Color _kRed = Color(0xFFDC143C); // Màu đỏ cho kết quả và lỗi

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  // Hàm phân loại BMI
  void _classifyBMI(double bmi) {
    if (bmi < 18.5) {
      _classification = 'Thiếu cân';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      _classification = 'Bình thường';
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      _classification = 'Thừa cân';
    } else {
      _classification = 'Béo phì';
    }
  }

  // Hàm tính toán BMI
  void _calculateBMI() {
    setState(() {
      _autoValidate = true;
      _bmiResult = 0.0; // Reset kết quả
      _classification = '';
    });

    if (_formKey.currentState!.validate()) {
      try {
        final height = double.parse(_heightController.text);
        final weight = double.parse(_weightController.text);

        if (height <= 0 || weight <= 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Chiều cao và cân nặng phải lớn hơn 0.'),
            ),
          );
          return;
        }

        // Tính BMI: Cân nặng / (Chiều cao * Chiều cao)
        final bmi = weight / (height * height);

        setState(() {
          _bmiResult = double.parse(
            bmi.toStringAsFixed(2),
          ); // Làm tròn 2 chữ số thập phân
          _classifyBMI(_bmiResult);
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng nhập số hợp lệ.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --------------------------------------------------
      // APP BAR (Nền xanh mint, chữ trắng)
      // --------------------------------------------------
      appBar: AppBar(
        title: const Text(
          'Tính chỉ số BMI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _kMintGreen, // Màu nền xanh mint
        centerTitle: true,
        elevation: 4,
      ),

      // --------------------------------------------------
      // BODY (Nền trắng)
      // --------------------------------------------------
      body: Container(
        color: Colors.white, // Nền body màu trắng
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
                  width: 400, // Giới hạn chiều ngang
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ------------------------------------------
                      // 1. Ô NHẬP CHIỀU CAO (m)
                      // ------------------------------------------
                      _buildNumericTextFormField(
                        controller: _heightController,
                        labelText: 'Chiều cao (m)',
                        icon: Icons.height,
                        errorMessage: 'Vui lòng nhập lại chiều cao',
                      ),
                      const SizedBox(height: 20),

                      // ------------------------------------------
                      // 2. Ô NHẬP CÂN NẶNG (kg)
                      // ------------------------------------------
                      _buildNumericTextFormField(
                        controller: _weightController,
                        labelText: 'Cân nặng (kg)',
                        icon: Icons.scale,
                        errorMessage: 'Vui lòng nhập lại cân nặng',
                      ),
                      const SizedBox(height: 30),

                      // ------------------------------------------
                      // 3. NÚT TÍNH BMI
                      // ------------------------------------------
                      ElevatedButton.icon(
                        onPressed: _calculateBMI,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _kMintGreen, // Nền xanh mint
                          foregroundColor: Colors.white, // Chữ trắng
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              15,
                            ), // Bo tròn nút
                          ),
                          minimumSize: const Size(150, 10),
                        ),
                        icon: const Icon(Icons.calculate),
                        label: const Text(
                          'TÍNH BMI',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // ------------------------------------------
                      // 4. KẾT QUẢ HIỂN THỊ
                      // ------------------------------------------
                      if (_bmiResult > 0) ...[
                        Text(
                          'Chỉ số BMI: ${_bmiResult.toString()}',
                          style: TextStyle(
                            color: _kRed, // Màu đỏ
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Phân loại: $_classification',
                          style: TextStyle(
                            color: _kRed, // Màu đỏ
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
  // WIDGET CON RÚT GỌN CHO TEXT FIELD SỐ (Chiều cao, Cân nặng)
  // --------------------------------------------------
  Widget _buildNumericTextFormField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    required String errorMessage,
  }) {
    // Kiểm tra xem trường có lỗi không (khi đã submit và trường trống)
    final isError = _autoValidate && controller.text.isEmpty;
    const BorderRadius borderRadius = BorderRadius.all(Radius.circular(10.0));

    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ), // Cho phép nhập số thập phân
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        // Định nghĩa viền
        border: const OutlineInputBorder(borderRadius: borderRadius),
        focusedBorder: const OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: _kMintGreen, width: 2.0),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),

        // Định nghĩa viền lỗi
        errorBorder: const OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: _kRed, width: 2.0),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: _kRed, width: 2.0),
        ),

        // Đổi màu chữ label khi có lỗi
        labelStyle: TextStyle(color: isError ? _kRed : Colors.grey),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorMessage;
        }
        // Kiểm tra xem giá trị có phải là số hợp lệ không
        if (double.tryParse(value) == null) {
          return 'Vui lòng nhập số hợp lệ';
        }
        return null;
      },
    );
  }
}
