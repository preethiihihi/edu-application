import 'package:flutter/material.dart';

class VideoPage extends StatelessWidget {
  final String courseId;
  final String sectionId;

  const VideoPage({super.key, required this.courseId, required this.sectionId});

  // Mock single video data
  Map<String, String> getVideo(String courseId, String sectionId) {
    // Replace this with your API call later
    return {
      "title": "Flutter Basics - $courseId/$sectionId",
      "description": "Learn the basics of Flutter for this course section.",
      "thumbnail": "https://img.youtube.com/vi/fq4N0hgOWzU/0.jpg",
      "videoUrl":
          "https://www.youtube.com/watch?v=fq4N0hgOWzU", // for future use
    };
  }

  @override
  Widget build(BuildContext context) {
    final video = getVideo(courseId, sectionId);

    return Scaffold(
      appBar: AppBar(title: Text(video['title']!)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                video['thumbnail']!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),
            // Title
            Text(
              video['title']!,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            // Description
            Text(
              video['description']!,
              style: TextStyle(fontSize: 16, color: Colors.grey[800]),
            ),
            SizedBox(height: 24),
            // Play Button (optional)
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: open video player
                  print("Play video: ${video['videoUrl']}");
                },
                icon: Icon(Icons.play_arrow),
                label: Text("Play Video"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
