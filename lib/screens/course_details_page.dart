import 'package:flutter/material.dart';
import '../services/course_module_service.dart';
import 'section_page.dart';

class CourseDetailsPage extends StatefulWidget {
  final int courseId;

  const CourseDetailsPage({super.key, required this.courseId});

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  final service = CourseModuleService();

  List<dynamic>? modules;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchModules();
  }

  Future<void> fetchModules() async {
    try {
      setState(() => isLoading = true);

      final data = await service.getCourseModules(widget.courseId);

      setState(() {
        modules = data;
      });
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Course Modules"),
        centerTitle: true,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : (modules == null || modules!.isEmpty)
              ? const Center(child: Text("No modules found"))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: modules!.length,
                  itemBuilder: (context, index) {
                    final module = modules![index];

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),

                        leading: CircleAvatar(
                          backgroundColor: Colors.blue.shade100,
                          child: Text(
                            "${module["moduleId"]}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        title: Text(
                          module["title"] ?? "",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            module["description"] ?? "",
                            style: TextStyle(
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),

                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),

                        onTap: () {
                          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => SectionPage(
      moduleId: module["moduleId"], // ✅ REQUIRED FIX
      sectionTitle: module["title"] ?? "",
    ),
  ),
);
                        },
                      ),
                    );
                  },
                ),
    );
  }
}