import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangerHomePage extends StatefulWidget {
  @override
  _ColorChangerHomePageState createState() => _ColorChangerHomePageState();
}

class _ColorChangerHomePageState extends State<ColorChangerHomePage> {
  Color _currentColor = Colors.blue;
  String _currentColorName = 'Màu Xanh';

  final Color _defaultColor = Colors.blue;
  final String _defaultColorName = 'Màu Xanh';

  final Map<String, Color> _colorOptions = {
    'Màu Đỏ': Colors.red,
    'Màu Xanh Lá': Colors.green,
    'Màu Vàng': Colors.yellow,
    'Màu Xanh': Colors.blue,
    'Màu Cam': Colors.orange,
    'Màu Tím': Colors.purple,
    'Màu Đen': Colors.black,
  };

  void _changeColor() {
    setState(() {
      final random = Random();
      String randomKey = _colorOptions.keys.elementAt(
        random.nextInt(_colorOptions.length),
      );
      _currentColor = _colorOptions[randomKey]!;
      _currentColorName = randomKey;
    });
  }

  void _resetColor() {
    setState(() {
      _currentColor = _defaultColor;
      _currentColorName = _defaultColorName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            children: [
              TextSpan(
                text: 'App ',
                style: TextStyle(color: Colors.white),
              ),
              TextSpan(
                text: 'đổi màu',
                style: TextStyle(
                  color: Colors.white,
                ), // ĐÃ THAY ĐỔI: Giữ nguyên màu trắng
              ),
            ],
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
        elevation: 4.0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, _currentColor.withOpacity(0.1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Màu hiện tại:',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  _currentColorName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _currentColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _changeColor,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.black, // ĐÃ THAY ĐỔI: Chuyển sang màu đen
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        'Đổi màu',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    OutlinedButton(
                      onPressed: _resetColor,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        side: BorderSide(color: _defaultColor, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 18,
                          color: _defaultColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
