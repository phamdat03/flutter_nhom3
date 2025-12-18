import 'package:flutter/material.dart';

class MyListHotel extends StatelessWidget {
  const MyListHotel({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> hotels = [
      {
        'name': 'aNhill Boutique',
        'rating': 9.5,
        'reviews': 95,
        'location': 'Huế - Cách bạn 0,6km',
        'room': '1 suite riêng tư: 1 giường',
        'price': 'US\$109',
        'image':
            'https://thvnext.bing.com/th/id/OIP.-_y8NHfiAhpSYEPfFiEG8gHaHa?w=186&h=186&c=7&r=0&o=7&cb=12&dpr=1.3&pid=1.7&rm=3',
      },
      {
        'name': 'An Nam Hue Boutique',
        'rating': 9.2,
        'reviews': 34,
        'location': 'Cư Chinh - Cách bạn 0,9km',
        'room': '1 phòng khách sạn: 1 giường',
        'price': 'US\$20',
        'image':
            'https://tse2.mm.bing.net/th/id/OIP.eCnAdguMSfIXjIPsANwfEwHaIe?cb=12&pid=ImgDet&w=184&h=209&c=7&dpr=1.3&o=7&rm=3',
      },
      {
        'name': 'Huế Jade Hill Villa',
        'rating': 8.0,
        'reviews': 1,
        'location': 'Huế - Cách bạn 1,3km',
        'room': '1 biệt thự nguyên căn',
        'price': 'US\$285',
        'image':
            'https://tse3.mm.bing.net/th/id/OIP.E1y8pyshopes7UMNKaCEMAHaFj?cb=12&pid=ImgDet&w=184&h=138&c=7&dpr=1.3&o=7&rm=3',
      },
      {
        'name': 'Êm Villa',
        'rating': 9.3,
        'reviews': 52,
        'location': 'Huế - Cách bạn 1,0km',
        'room': '1 phòng đôi deluxe',
        'price': 'US\$89',
        'image':
            'https://tse4.mm.bing.net/th/id/OIP.B1p1zm4Yanou4zBfMv7V-wAAAA?cb=12&pid=ImgDet&w=184&h=245&c=7&dpr=1.3&o=7&rm=3',
      },
      {
        'name': 'Hue Riverside Resort',
        'rating': 9.0,
        'reviews': 60,
        'location': 'Huế - Cách bạn 2,0km',
        'room': '1 phòng hướng sông',
        'price': 'US\$75',
        'image':
            'https://tse3.mm.bing.net/th/id/OIP.xbpfKuFbf2dZPkhnjFyohQHaHa?cb=12&pid=ImgDet&w=184&h=184&c=7&dpr=1.3&o=7&rm=3',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 Thêm dòng này
        children: [
          _buildFilterBar(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Text(
              "757 chỗ nghỉ",
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 13,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final h = hotels[index];
                return _buildHotelCard(h);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ===== APPBAR =====
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.blue[900],
      elevation: 0,
      toolbarHeight: 100,
      automaticallyImplyLeading: false,
      title: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.orangeAccent, width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const Icon(Icons.arrow_back, color: Colors.black87, size: 20),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  "Xung quanh vị trí hiện tại",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Text(
                "23 thg 10 – 24 thg 10",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== THANH LỌC, SẮP XẾP, BẢN ĐỒ =====
  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      color: Colors.white,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _FilterItem(icon: Icons.sort, label: 'Sắp xếp'),
          _FilterItem(icon: Icons.tune, label: 'Lọc'),
          _FilterItem(icon: Icons.map, label: 'Bản đồ'),
        ],
      ),
    );
  }

  // ===== HOTEL CARD NGANG =====
  Widget _buildHotelCard(Map<String, dynamic> h) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== ẢNH KHÁCH SẠN BÊN TRÁI =====
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Stack(
              children: [
                Image.network(
                  h['image'],
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Bao bữa sáng',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== THÔNG TIN BÊN PHẢI =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên + icon yêu thích
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          h['name'],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.favorite_border,
                        size: 18,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Điểm và đánh giá
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          h['rating'].toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Xuất sắc · ${h['reviews']} đánh giá',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Địa điểm
                  Text(
                    h['location'],
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Loại phòng
                  Text(
                    h['room'],
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Giá
                  Text(
                    h['price'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    'Đã bao gồm thuế và phí',
                    style: TextStyle(fontSize: 10, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====== Widget con cho Filter ======
class _FilterItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FilterItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
