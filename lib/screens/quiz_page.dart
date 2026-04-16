import 'package:flutter/material.dart';
import '../models/quiz_questions.dart';
import '../services/quiz_service.dart';

class QuizScreen extends StatefulWidget {
  final int quizId;

  const QuizScreen({super.key, required this.quizId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final QuizService service = QuizService();

  List<QuizQuestion> questions = [];
  bool isLoading = true;

  int currentIndex = 0;

  String? selectedOption;

  @override
  void initState() {
    super.initState();
    print("datnjwk");
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    try {
      final data = await service.getQuestions(widget.quizId);
      print("datttaaa ${data}");
      setState(() {
        questions = data;
        isLoading = false;
      });
    } catch (e) {
      print("error ${e}");
      setState(() => isLoading = false);
    }
  }

  void nextQuestion() {
    setState(() {
      selectedOption = null;
      if (currentIndex < questions.length - 1) {
        currentIndex++;
      }
    });
  }

  void prevQuestion() {
    setState(() {
      selectedOption = null;
      if (currentIndex > 0) {
        currentIndex--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No Questions Found ueygq")),
      );
    }

    final q = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Quiz ${widget.quizId}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // QUESTION
            Text(
              "Q${currentIndex + 1}. ${q.question}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // OPTIONS
            ...q.options[0].split(",").map((option) {
              final isSelected = selectedOption == option;

              return Card(
                color: isSelected ? Colors.blue.shade100 : null,
                child: ListTile(
                  title: Text(option),
                  onTap: () {
                    setState(() {
                      selectedOption = option;
                    });
                  },
                ),
              );
            }),

            const Spacer(),

            // BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentIndex > 0 ? prevQuestion : null,
                  child: const Text("Previous"),
                ),
                ElevatedButton(
                  onPressed: currentIndex < questions.length - 1
                      ? nextQuestion
                      : null,
                  child: const Text("Next"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
