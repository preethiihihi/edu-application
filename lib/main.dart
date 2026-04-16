import 'package:course_app/screens/quiz_page.dart';
import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/course_list.dart';
import 'screens/course_details_page.dart';
import 'screens/video_page.dart';
import 'screens/html_article_page.dart'; // ✅ Import HtmlArticlePage
import 'screens/quiz_page.dart';
import 'screens/signup_page.dart';
import 'screens/file_upload_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yneqvezxyfbjprjuwzsa.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InluZXF2ZXp4eWZianByanV3enNhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQzNjY2NjcsImV4cCI6MjA4OTk0MjY2N30.O2h2GVE9Z2CQrzPZclZr0wk-UP00l8aoPYs-QF28OuY',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Course App",
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),

      routes: {
        "/login": (context) => const LoginPage(),
        "/signup": (context) => SignupPage(),
        "/courses": (context) => const CourseListPage(),
        "/upload": (context) => const FileUploadPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/courseDetail') {
          final int courseId = settings.arguments as int;

          return MaterialPageRoute(
            builder: (_) => CourseDetailsPage(courseId: courseId),
          );
        } else if (settings.name == '/videoPage') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => VideoPage(
              courseId: args['courseId'],
              sectionId: args['sectionId'],
            ),
          );
        } else if (settings.name == '/articlePage') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => HtmlArticlePage(
              courseId: args['courseId'],
              sectionId: args['sectionId'],
            ),
          );
        } else if (settings.name == '/quizPage') {
          final int quizId = settings.arguments as int;

          return MaterialPageRoute(builder: (_) => QuizScreen(quizId: quizId));
        }

        return null;
      },

      theme: ThemeData(primarySwatch: Colors.deepPurple),
    );
  }
}
