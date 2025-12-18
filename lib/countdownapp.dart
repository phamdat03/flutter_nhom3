import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({Key? key}) : super(key: key);

  @override
  _CountdownScreenState createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _secondsRemaining = 0;
  String _displayText = "";
  bool _isTimerRunning = false;

  void _startTimer() {
    if (_isTimerRunning) return;

    final int? inputSeconds = int.tryParse(_controller.text);
    if (inputSeconds == null || inputSeconds <= 0) {
      setState(() {
        _displayText = "Vui lòng nhập số giây hợp lệ";
      });
      return;
    }

    setState(() {
      _secondsRemaining = inputSeconds;
      _displayText = "$_secondsRemaining";
      _isTimerRunning = true;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 1) {
          _secondsRemaining--;
          _displayText = "$_secondsRemaining";
        } else {
          _timer?.cancel();
          _displayText = "Hết thời gian";
          _isTimerRunning = false;
          _secondsRemaining = 0;
        }
      });
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _controller.clear();
      _displayText = "";
      _secondsRemaining = 0;
      _isTimerRunning = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("App đếm ngược thời gian"),
        backgroundColor: Colors.green, // <--- THÊM DÒNG NÀY
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Nhập số giây",
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  _displayText,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _startTimer,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                      ),
                      child: const Text("Bắt đầu"),
                    ),
                    ElevatedButton(
                      onPressed: _resetTimer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                      ),
                      child: const Text("Reset"),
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
