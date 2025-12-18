import 'package:flutter/material.dart';

void main() {
  runApp(const MyClassroom());
}

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              CourseCard(
                title: 'XML và ứng dụng - Nhóm 1',
                code: '2025-2026.1.TIN4583.001',
                students: 58,
                image:
                    'https://marketplace.canva.com/EAFsuQzSaKE/1/0/1600w/canva-welcome-to-our-classroom-banner-in-navy-fun-space-themed-style-_q8pPEzBF14.jpg',
                backgroundColor: Color(0xFFFDD835),
              ),
              CourseCard(
                title: 'Lập trình ứng dụng cho các thiết bị di động',
                code: '2025-2026.1.TIN4403.006',
                students: 55,
                image:
                    'https://marketplace.canva.com/EAFsuQzSaKE/1/0/1600w/canva-welcome-to-our-classroom-banner-in-navy-fun-space-themed-style-_q8pPEzBF14.jpg',
                backgroundColor: Color(0xFFE57373),
              ),
              CourseCard(
                title: 'Lập trình ứng dụng web',
                code: '2025-2026.1.TIN4403.005',
                students: 52,
                image:
                    'https://marketplace.canva.com/EAFsuQzSaKE/1/0/1600w/canva-welcome-to-our-classroom-banner-in-navy-fun-space-themed-style-_q8pPEzBF14.jpg',
                backgroundColor: Color(0xFFE57373),
              ),
              CourseCard(
                title: 'Lập trình game',
                code: '2025-2026.1.TIN4403.004',
                students: 50,
                image:
                    'https://marketplace.canva.com/EAFsuQzSaKE/1/0/1600w/canva-welcome-to-our-classroom-banner-in-navy-fun-space-themed-style-_q8pPEzBF14.jpg',
                backgroundColor: Color(0xFF42A5F5),
              ),
              CourseCard(
                title: 'Java nâng cao',
                code: '2025-2026.1.TIN4403.003',
                students: 52,
                image:
                    'https://marketplace.canva.com/EAFsuQzSaKE/1/0/1600w/canva-welcome-to-our-classroom-banner-in-navy-fun-space-themed-style-_q8pPEzBF14.jpg',
                backgroundColor: Color(0xFFFDD835),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String code;
  final int students;
  final String image;
  final Color backgroundColor;

  const CourseCard({
    super.key,
    required this.title,
    required this.code,
    required this.students,
    required this.image,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: AspectRatio(
        aspectRatio: 3 / 1,
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              code,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Text(
                              '$students học viên',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Image.network(
                        image,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                top: 10,
                right: 10,
                child: IconButton(
                  onPressed: null,
                  icon: Icon(Icons.more_horiz, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
