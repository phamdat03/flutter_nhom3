import 'package:flutter/material.dart';

// Widget này sẽ được gọi từ routes trong main.dart
class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    // KHÔNG dùng MaterialApp ở đây nữa để tránh lỗi lồng Navigator
    return const CounterHomePage();
  }
}

class CounterHomePage extends StatefulWidget {
  const CounterHomePage({super.key});

  @override
  State<CounterHomePage> createState() => _CounterHomePageState();
}

class _CounterHomePageState extends State<CounterHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng đếm số'),
        centerTitle: true,
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        // Nút quay lại
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Kiểm tra nếu có thể quay lại trang trước (trong stack của main.dart)
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              // Nếu chạy độc lập hoặc stack bị trống, ép về trang chủ
              Navigator.pushReplacementNamed(context, '/');
            }
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Giá trị hiện tại là:',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 96,
                fontWeight: FontWeight.bold,
                color: _counter < 0
                    ? Colors.red
                    : (_counter > 0 ? Colors.green : Colors.blue),
              ),
            ),
            const SizedBox(height: 50),

            // Hàng chứa các nút điều khiển
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm
                FloatingActionButton.extended(
                  heroTag:
                      'btn_decrement', // Thêm heroTag để tránh lỗi khi có nhiều FAB
                  onPressed: _decrementCounter,
                  label: const Text('Giảm'),
                  icon: const Icon(Icons.remove),
                  backgroundColor: Colors.red[600],
                  foregroundColor: Colors.white,
                ),
                const SizedBox(width: 12),

                // Nút Reset
                FloatingActionButton.extended(
                  heroTag: 'btn_reset',
                  onPressed: _resetCounter,
                  label: const Text('Reset'),
                  icon: const Icon(Icons.refresh),
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.white,
                ),
                const SizedBox(width: 12),

                // Nút Tăng
                FloatingActionButton.extended(
                  heroTag: 'btn_increment',
                  onPressed: _incrementCounter,
                  label: const Text('Tăng'),
                  icon: const Icon(Icons.add),
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
