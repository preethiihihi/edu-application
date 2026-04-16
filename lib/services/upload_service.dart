// services/upload_service.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UploadService {
  static Future<String?> uploadFile(File file) async {
    final dio = Dio();
    try {
      final supabase = Supabase.instance.client;

      final fileName =
          "${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}";

      final path = "uploads/$fileName";

      await supabase.storage
          .from('classroom-files') // your bucket name
          .upload(path, file);

      final publicUrl = supabase.storage
          .from('classroom-files')
          .getPublicUrl(path);
      print("public url ${publicUrl}");

      // ✅ 3. Send to backend
      await dio.post(
        "http://10.0.2.2:8080/files/2", //classroomId is 2
        data: {
          "name": fileName,
          "fileType": file.path.split('.').last,
          "filePath": publicUrl,
        },
      );

      return publicUrl;
    } catch (e) {
      print("Upload error: $e");
      return null;
    }
  }
}
