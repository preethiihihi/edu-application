import 'package:flutter/material.dart';
import '../services/section_service.dart';

class SectionPage extends StatefulWidget {
  final int moduleId;
  final String sectionTitle;

  const SectionPage({
    super.key,
    required this.moduleId,
    required this.sectionTitle,
  });

  @override
  State<SectionPage> createState() => _SectionPageState();
}

class _SectionPageState extends State<SectionPage> {
  final service = SectionService();

  List<dynamic>? sections;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchSections();
  }

  Future<void> fetchSections() async {
    try {
      setState(() => isLoading = true);

      final data = await service.getSections(widget.moduleId);
      print("data $data");
      setState(() {
        sections = data;
      });
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  IconData _getIcon(String type) {
    switch (type.toUpperCase()) {
      case "VIDEO":
        return Icons.play_circle;
      case "ARTICLE":
        return Icons.article;
      case "QUIZ":
        return Icons.quiz;
      default:
        return Icons.insert_drive_file;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.sectionTitle), centerTitle: true),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : (sections == null || sections!.isEmpty)
          ? const Center(child: Text("No content found"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: sections!.length,
              itemBuilder: (context, index) {
                final item = sections![index];

                final type = (item["type"] ?? "").toString();

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),

                    leading: CircleAvatar(child: Icon(_getIcon(type))),

                    title: Text(
                      item["name"] ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        item["description"] ?? "",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ),

                    trailing: Text(
                      type,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
