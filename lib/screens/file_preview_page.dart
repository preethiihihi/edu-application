// pages/file_preview_page.dart

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../components/file_preview_widget.dart';

class FilePreviewPage extends StatefulWidget {
  const FilePreviewPage({super.key});

  @override
  State<FilePreviewPage> createState() => _FilePreviewPageState();
}

class _FilePreviewPageState extends State<FilePreviewPage> {
  final TextEditingController controller = TextEditingController();
  final Dio dio = Dio();

  List files = [];
  bool isLoading = false;

  // 🔥 Fetch files by classroom ID
  Future<void> fetchFiles() async {
    final id = controller.text.trim();

    if (id.isEmpty) return;

    try {
      setState(() {
        isLoading = true;
        files = [];
      });

      final response = await dio.get(
        "http://10.0.2.2:8080/files/classroom/${id}",
      );
      print("response ${response}");
      setState(() {
        files = response.data;
      });
    } catch (e) {
      print("Error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Failed to fetch files")));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preview Files")),

      body: Column(
        children: [
          // 🔢 INPUT FIELD
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Classroom ID",
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: fetchFiles,
                ),
              ),
              onSubmitted: (_) => fetchFiles(),
            ),
          ),

          // ⏳ LOADING
          if (isLoading) const Center(child: CircularProgressIndicator()),

          // 📂 FILE LIST
          Expanded(
            child: files.isEmpty
                ? const Center(child: Text("No files found"))
                : ListView.builder(
                    itemCount: files.length,
                    itemBuilder: (_, index) {
                      final file = files[index];

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 📄 File name
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                file["name"] ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // 👀 Preview
                            SizedBox(
                              height: 250,
                              child: FilePreviewWidget(url: file["filePath"]),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
