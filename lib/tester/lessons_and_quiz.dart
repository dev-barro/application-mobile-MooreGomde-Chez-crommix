import 'package:flutter/material.dart';

/// ===================
/// MODELES DE DONNEES
/// ===================
class Lesson {
  final String id;
  final String title;
  final String level;
  final double progress;
  final List<LessonPart> parts;

  Lesson({
    required this.id,
    required this.title,
    required this.level,
    required this.progress,
    required this.parts,
  });
}

class LessonPart {
  final String title;
  final List<Chapter> chapters;
  final Quiz quiz;

  LessonPart({
    required this.title,
    required this.chapters,
    required this.quiz,
  });
}

class Chapter {
  final String title;
  final String content;

  Chapter({required this.title, required this.content});
}

class Quiz {
  final List<Question> questions;

  Quiz({required this.questions});
}

class Question {
  final String question;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

/// ===================
/// EXEMPLES DE DONNEES
/// ===================
final List<Lesson> lessons = [
  Lesson(
    id: "vocab1",
    title: "Bases du vocabulaire",
    level: "Débutant",
    progress: 0.7,
    parts: [
      LessonPart(
        title: "Salutations",
        chapters: [
          Chapter(title: "Chapitre 1", content: "Apprendre à dire Bonjour, Salut, Bonsoir..."),
          Chapter(title: "Chapitre 2", content: "Apprendre à dire Comment ça va ?"),
        ],
        quiz: Quiz(questions: [
          Question(
            question: "Comment dit-on 'Bonjour' en mooré ?",
            options: ["Baaba", "Wend naaba", "Yamb laafi"],
            correctIndex: 0,
          ),
          Question(
            question: "Que signifie 'Yamb laafi' ?",
            options: ["Merci", "Comment ça va ?", "Bonsoir"],
            correctIndex: 1,
          ),
        ]),
      ),
      LessonPart(
        title: "Nombres",
        chapters: [
          Chapter(title: "Chapitre 1", content: "Compter de 1 à 10 en mooré."),
        ],
        quiz: Quiz(questions: [
          Question(
            question: "Comment dit-on '1' en mooré ?",
            options: ["Yen", "Baaba", "Tenga"],
            correctIndex: 0,
          ),
        ]),
      ),
    ],
  ),
  Lesson(
    id: "vocab2",
    title: "Phrases courantes",
    level: "Intermédiaire",
    progress: 0.4,
    parts: [
      LessonPart(
        title: "Présentation",
        chapters: [
          Chapter(title: "Chapitre 1", content: "Dire son nom et son âge."),
          Chapter(title: "Chapitre 2", content: "Demander le nom d'une autre personne."),
        ],
        quiz: Quiz(questions: [
          Question(
            question: "Comment demander le nom en mooré ?",
            options: ["I y naam?", "Ba yé?", "Yamb laafi?"],
            correctIndex: 0,
          ),
        ]),
      ),
    ],
  ),
];

/// ===================
/// PAGE PRINCIPALE : Formations
/// ===================
class FormationsPage extends StatelessWidget {
  const FormationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formations"),
        backgroundColor: Colors.orange.shade300,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];
          return LessonCard(lesson: lesson);
        },
      ),
    );
  }
}

/// ===================
/// WIDGET : Carte de leçon
/// ===================
class LessonCard extends StatelessWidget {
  final Lesson lesson;

  const LessonCard({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lesson.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("Niveau : ${lesson.level}"),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: lesson.progress,
              backgroundColor: Colors.grey.shade300,
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonDetailPage(lesson: lesson),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: StadiumBorder(),
                ),
                child: Text("Commencer"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ===================
/// PAGE DETAIL : Leçon
/// ===================
class LessonDetailPage extends StatelessWidget {
  final Lesson lesson;

  const LessonDetailPage({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
        backgroundColor: Colors.orange.shade300,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lesson.parts.length,
        itemBuilder: (context, index) {
          final part = lesson.parts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: ExpansionTile(
              title: Text(part.title,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              children: [
                ...part.chapters.map((chapter) => ListTile(
                      title: Text(chapter.title),
                      subtitle: Text(chapter.content),
                      leading: Icon(Icons.menu_book, color: Colors.orange),
                    )),
                ListTile(
                  leading: Icon(Icons.quiz, color: Colors.green),
                  title: Text("Quiz"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => QuizPage(quiz: part.quiz),
                      ),
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

/// ===================
/// PAGE : Quiz
/// ===================
class QuizPage extends StatefulWidget {
  final Quiz quiz;

  const QuizPage({super.key, required this.quiz});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int? selectedIndex;
  int score = 0;

  @override
  Widget build(BuildContext context) {
    final question = widget.quiz.questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz"),
        backgroundColor: Colors.orange.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question.question,
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 20),
            ...List.generate(question.options.length, (index) {
              final option = question.options[index];
              return RadioListTile<int>(
                title: Text(option),
                value: index,
                groupValue: selectedIndex,
                onChanged: (val) {
                  setState(() {
                    selectedIndex = val;
                  });
                },
              );
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: selectedIndex == null
                  ? null
                  : () {
                      if (selectedIndex == question.correctIndex) {
                        score++;
                      }
                      if (currentQuestion < widget.quiz.questions.length - 1) {
                        setState(() {
                          currentQuestion++;
                          selectedIndex = null;
                        });
                      } else {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text("Résultat"),
                            content: Text("Ton score : $score / ${widget.quiz.questions.length}"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                child: Text("OK"),
                              )
                            ],
                          ),
                        );
                      }
                    },
              child: Text("Valider"),
            )
          ],
        ),
      ),
    );
  }
}
