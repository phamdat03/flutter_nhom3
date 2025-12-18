import 'package:flutter/material.dart';
import 'student_info_page.dart';
import 'my_classroom.dart';
import 'myplace.dart';
import 'myhomepage.dart ';
import 'my_listhotel.dart';
import 'my_homesearch.dart';
import 'formtinhbmi.dart';
import 'loginformscreen.dart';
import 'registerformscreen.dart';
import 'formguiphanhoi.dart';
import 'changecolorapp.dart';
import 'counterapp.dart';
import 'countdownapp.dart';
import 'screens/login_page.dart';
import 'screens/news_list_screen.dart';
import 'services/news_service.dart';

void main() {
  runApp(const MyApp());
}

const String _newsApiKey = "1277a2302bf244258a641d2ff76dfdae";

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final NewsService newsService = const NewsService(apiKey: _newsApiKey);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thông tin Sinh Viên',
      theme: ThemeData(primarySwatch: Colors.red, useMaterial3: true),
      home: const StudentInfoPage(),

      routes: {
        '/myhomepage': (context) => const MyHomePage(),
        '/my_classroom': (context) => const MyClassroom(),
        '/myplace': (context) => const MyPlace(),
        '/my_listhotel': (context) => const MyListHotel(),
        '/my_homesearch': (context) => const MyWelcome(),
        '/formtinhbmi': (context) => const FormTinhBMI(),
        '/loginformscreen': (context) => const LoginFormScreen(),
        '/registerformscreen': (context) => const RegisterFormScreen(),
        '/formguiphanhoi': (context) => const FeedbackFormScreen(),
        '/changecolorapp': (context) => ColorChangerHomePage(),
        '/counterapp': (context) => const CounterApp(),
        '/countdownapp': (context) => const CountdownScreen(),
        '/login_page': (context) => const LoginScreen(),
        '/new_list_screen': (context) => NewsListScreen(service: newsService),
      },
    );
  }
}
