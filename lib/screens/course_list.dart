import 'package:course_app/screens/file_preview_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/course_service.dart';
import '../components/course_card.dart';

class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  final controller = Get.put(CourseController());

  @override
  void initState() {
    super.initState();
    controller.getCourses(); // 🔥 lifecycle trigger
    controller.getFromSupabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Courses")),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            // 📤 Upload File
            ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text("Upload File"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/upload");
              },
            ),

            // 👀 Preview File (NEW)
            ListTile(
              leading: const Icon(Icons.visibility),
              title: const Text("Preview File"),
              onTap: () {
                Navigator.pop(context);

                // 👉 TEMP: Hardcoded URL (for testing)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FilePreviewPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.quiz),
              title: const Text("Start Quiz"),
              onTap: () {
                Navigator.pop(context);

                Navigator.pushNamed(context, '/quizPage', arguments: 4);
              },
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isSupabaseLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.supabaseData.isEmpty) {
          return const Center(child: Text("No Supabase courses found"));
        }

        return ListView.builder(
          itemCount: controller.supabaseData.length,
          itemBuilder: (_, index) {
            final course = controller.supabaseData[index];

            return CourseCard(
              title: course["title"] ?? "",
              description: course["description"] ?? "",
              price: course["price"]?.toString(),
              imageUrl: course["imageUrl"] ?? "",
              onEnroll: () {
                print("Enroll clicked for ${course["id"]}");

                Navigator.pushNamed(
                  context,
                  '/courseDetail',
                  arguments: course["id"],
                );
              },
            );
          },
        );
      }),
    );
  }
}
