import 'package:flutter/material.dart';

class HtmlArticlePage extends StatelessWidget {
  final String courseId;
  final String sectionId;

  const HtmlArticlePage({
    super.key,
    required this.courseId,
    required this.sectionId,
  });

  // Mock HTML content
  String getHtmlContent(String courseId, String sectionId) {
    return """
Course $courseId - Section $sectionId

Welcome to this section of the course. Flutter is an amazing framework for building apps.

It allows you to create beautiful UIs quickly and efficiently.

By the end of this section, you will understand how to build layouts, manage state, and handle navigation.
""";
  }

  @override
  Widget build(BuildContext context) {
    final description = getHtmlContent(courseId, sectionId);

    return Scaffold(
      appBar: AppBar(title: Text("Article - $sectionId")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          description,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ),
    );
  }
}
