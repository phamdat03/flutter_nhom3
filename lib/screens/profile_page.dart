import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin cá nhân'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        automaticallyImplyLeading:
            false, // Không cho phép back lại Login khi đang ở Profile
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(user['image'] ?? ''),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '${user['firstName']} ${user['lastName']}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(user['email'] ?? '', style: const TextStyle(color: Colors.grey)),
          const Divider(height: 40, indent: 20, endIndent: 20),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _infoTile(Icons.person, "Username", user['username']),
                _infoTile(Icons.wc, "Giới tính", user['gender']),
                _infoTile(Icons.phone, "Điện thoại", user['phone']),
              ],
            ),
          ),

          // Nút Đăng xuất - Cốt lõi của việc sửa lỗi Back
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton.icon(
              onPressed: () {
                // 1. Reset stack về Trang chủ (/)
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
                // 2. Chồng trang Login lên trên Trang chủ
                Navigator.pushNamed(context, '/login_page');

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đã đăng xuất thành công')),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text("ĐĂNG XUẤT"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String? value) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, color: Colors.grey),
      ),
      subtitle: Text(
        value ?? 'N/A',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
