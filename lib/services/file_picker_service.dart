import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class FilePickerService {
  // 📄 Pick PDF
  static Future<File?> pickPDF() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null) return null;

      return File(result.files.single.path!);
    } catch (e) {
      print("Error picking PDF: $e");
      return null;
    }
  }

  // 🖼️ Pick Image
  static Future<File?> pickImage() async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(source: ImageSource.gallery);

      if (file == null) return null;

      return File(file.path);
    } catch (e) {
      print("Error picking image: $e");
      return null;
    }
  }

  // 📁 Pick Any File
  static Future<File?> pickAnyFile() async {
    try {
      final result = await FilePicker.platform.pickFiles();

      if (result == null) return null;

      return File(result.files.single.path!);
    } catch (e) {
      print("Error picking file: $e");
      return null;
    }
  }
}