import 'package:flutter/material.dart';

class StudentInfoPage extends StatelessWidget {
  const StudentInfoPage({super.key});

  final String hoTen = 'Phạm Trọng Đạt';
  final String maSoSinhVien = '22T1020565';
  final String maLop = 'Lập trình ứng dụng di động - Nhóm 3';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin Sinh Viên'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Danh mục Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('My Home Page'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/myhomepage');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('My Place'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/myplace');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('My Classroom'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/my_classroom');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('My List Hotel'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/my_listhotel');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Welcome'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/my_homesearch');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('BMI'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/formtinhbmi');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Login'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/loginformscreen');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Register'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/registerformscreen');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Feedback'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/formguiphanhoi');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Change Color'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/changecolorapp');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Counter'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/counterapp');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Count Down'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/countdownapp');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('News List'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/new_list_screen');
              },
            ),

            ListTile(
              leading: const Icon(Icons.picture_in_picture),
              title: const Text('Login and Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/login_page');
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 20),
            Center(
              child: const Icon(
                Icons.person_pin,
                size: 100,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 30),

            _buildInfoRow('Họ và Tên:', hoTen, Icons.person_2),
            const Divider(),

            _buildInfoRow('Mã Số Sinh Viên:', maSoSinhVien, Icons.badge),
            const Divider(),

            _buildInfoRow('Mã Lớp:', maLop, Icons.class_rounded),
            const Divider(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            icon,
            color: Colors.blue,
            size: 24,
          ), // Đổi màu icon sang Blue cho đồng bộ
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 18, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
