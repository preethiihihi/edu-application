import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class FilePreviewWidget extends StatelessWidget {
  final String url;

  const FilePreviewWidget({super.key, required this.url});

  bool isPdf(String url) => url.toLowerCase().endsWith(".pdf");

  bool isImage(String url) =>
      url.toLowerCase().endsWith(".jpg") ||
      url.toLowerCase().endsWith(".png") ||
      url.toLowerCase().endsWith(".jpeg");

  @override
  Widget build(BuildContext context) {
    if (isPdf(url)) {
      return SfPdfViewer.network(url);
    } else if (isImage(url)) {
      return Image.network(
        url,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (context, error, stackTrace) {
          return const Center(child: Text("Failed to load image"));
        },
      );
    } else {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.insert_drive_file, size: 80),
            SizedBox(height: 10),
            Text("Unsupported file type"),
          ],
        ),
      );
    }
  }
}
