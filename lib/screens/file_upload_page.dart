import 'dart:io';
import 'package:course_app/services/upload_service.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../services/file_picker_service.dart';

class FileUploadPage extends StatefulWidget {
  const FileUploadPage({super.key});

  @override
  State<FileUploadPage> createState() => _FileUploadPageState();
}

class _FileUploadPageState extends State<FileUploadPage> {
  File? selectedFile;

  bool isImage(String path) {
    return path.endsWith(".jpg") ||
        path.endsWith(".png") ||
        path.endsWith(".jpeg");
  }

  bool isPDF(String path) {
    return path.endsWith(".pdf");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload File")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 📁 PICK FILE BUTTON
            ElevatedButton.icon(
              icon: const Icon(Icons.upload_file),
              label: const Text("Pick File"),
              onPressed: () async {
                final file = await FilePickerService.pickAnyFile();

                if (file != null) {
                  setState(() => selectedFile = file);
                }
              },
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.cloud_upload),
              label: const Text("Upload to Supabase"),
              onPressed: () async {
                if (selectedFile == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a file first")),
                  );
                  return;
                }

                final url = await UploadService.uploadFile(selectedFile!);

                if (url != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Upload successful")),
                  );

                  print("File URL: $url");
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Upload failed")),
                  );
                }
              },
            ),
            // 👀 PREVIEW SECTION
            Expanded(
              child: selectedFile == null
                  ? const Center(child: Text("No file selected"))
                  : Column(
                      children: [
                        Text(
                          selectedFile!.path.split('/').last,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 10),

                        Expanded(
                          child: Builder(
                            builder: (_) {
                              final path = selectedFile!.path.toLowerCase();

                              // 🖼️ IMAGE PREVIEW
                              if (isImage(path)) {
                                return Image.file(selectedFile!);
                              }

                              // 📄 PDF PREVIEW
                              if (isPDF(path)) {
                                return SfPdfViewer.file(selectedFile!);
                              }

                              // 📁 OTHER FILE
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.insert_drive_file, size: 80),
                                  SizedBox(height: 10),
                                  Text("Preview not available"),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
