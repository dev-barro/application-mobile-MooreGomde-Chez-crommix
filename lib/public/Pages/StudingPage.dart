import 'package:flutter/material.dart';

// ==================== Formations Page ====================

class FormationsPage extends StatefulWidget {
  const FormationsPage({super.key});

  @override
  _FormationsPageState createState() => _FormationsPageState();
}

class _FormationsPageState extends State<FormationsPage> {
  final Color primaryOrange = Colors.orange.shade300; // doux
  final Color softOrange = Colors.green;
  final Color chocolate = const Color(0xFF8D5A2F); // chocolat adouci
  final Color lightGrey = Colors.grey.shade100;

  final List<Map<String, dynamic>> allLessons = [
    {
      "id": "vocab1",
      "title": "Bases du vocabulaire",
      "level": "Débutant",
      "progress": 0.7,
      "sections": [
        {
          "id": "sec1",
          "title": "Section 1: Introduction",
          "chapters": [
            {
              "id": "chap1",
              "title": "Chapitre 1: Alphabet",
              "content": "Contenu du chapitre 1...",
            },
            {
              "id": "chap2",
              "title": "Chapitre 2: Prononciation",
              "content": "Contenu du chapitre 2...",
            },
          ],
        },
        {
          "id": "sec2",
          "title": "Section 2: Vocabulaire de base",
          "chapters": [
            {
              "id": "chap3",
              "title": "Chapitre 3: Salutations",
              "content": "Contenu du chapitre 3...",
            },
            {
              "id": "chap4",
              "title": "Chapitre 4: Nombres",
              "content": "Contenu du chapitre 4...",
            },
          ],
        },
      ],
    },
    {
      "id": "express1",
      "title": "Expressions courantes",
      "level": "Intermédiaire",
      "progress": 0.3,
      "sections": [
        {
          "id": "sec1",
          "title": "Section 1: Phrases de base",
          "chapters": [
            {
              "id": "chap1",
              "title": "Chapitre 1: Salutations avancées",
              "content": "Contenu du chapitre 1...",
            },
            {
              "id": "chap2",
              "title": "Chapitre 2: Questions fréquentes",
              "content": "Contenu du chapitre 2...",
            },
          ],
        },
      ],
    },
  ];

  final List<String> levels = ["Débutant", "Intermédiaire", "Avancé"];

  String _searchText = '';
  late String _selectedLevel;
  bool _showCours = true;

  @override
  void initState() {
    super.initState();
    _selectedLevel = levels[0];
  }

  List<Map<String, dynamic>> filterLessons() {
    return allLessons.where((lesson) {
      final levelMatch = lesson['level'] == _selectedLevel;
      final searchMatch =
          _searchText.isEmpty ||
          lesson['title'].toLowerCase().contains(_searchText.toLowerCase());
      return levelMatch && searchMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredLessons = filterLessons();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, lightGrey],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Toggle Cours / Dictionnaire
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _showCours = true),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _showCours
                                ? primaryOrange
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              "Cours",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _showCours
                                    ? Colors.white
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _showCours = false),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !_showCours
                                ? primaryOrange
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              "Dictionnaire",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: !_showCours
                                    ? Colors.white
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: _showCours
                    ? Column(
                        children: [
                          // Recherche cours
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: primaryOrange,
                                ),
                                hintText: 'Rechercher une leçon...',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _searchText = value;
                                });
                              },
                            ),
                          ),

                          // Filtres de niveau
                          Container(
                            height: 50,
                            margin: EdgeInsets.only(top: 10),
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              children: levels.map((level) {
                                final isSelected = _selectedLevel == level;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text(level),
                                    selected: isSelected,
                                    onSelected: (_) {
                                      setState(() {
                                        _selectedLevel = level;
                                      });
                                    },
                                    selectedColor: primaryOrange,
                                    backgroundColor: softOrange,
                                    labelStyle: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                          // Liste des leçons
                          Expanded(
                            child: filteredLessons.isEmpty
                                ? Center(
                                    child: Text(
                                      "Aucune leçon correspondante.",
                                      style: TextStyle(color: chocolate),
                                    ),
                                  )
                                : ListView.builder(
                                    padding: EdgeInsets.all(16),
                                    itemCount: filteredLessons.length,
                                    itemBuilder: (context, index) {
                                      final lesson = filteredLessons[index];
                                      return LessonCard(
                                        lesson: lesson,
                                        primaryOrange: primaryOrange,
                                        chocolate: chocolate,
                                      );
                                    },
                                  ),
                          ),
                        ],
                      )
                    : const DictionaryPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== Lesson Card ====================

class LessonCard extends StatelessWidget {
  final Map<String, dynamic> lesson;
  final Color primaryOrange;
  final Color chocolate;

  const LessonCard({
    super.key,
    required this.lesson,
    required this.primaryOrange,
    required this.chocolate,
  });

  @override
  Widget build(BuildContext context) {
    final String title = lesson["title"];
    final double progress = lesson["progress"];

    String buttonText;
    if (progress == 0) {
      buttonText = "Commencer";
    } else if (progress >= 1) {
      buttonText = "Refaire";
    } else {
      buttonText = "Continuer";
    }

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LessonDetailsPage(
            lessonData: lesson, // ✅ on passe l’objet complet
          ),
        ),
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 4,
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: primaryOrange.withOpacity(0.2),
                    child: Icon(Icons.school, color: primaryOrange),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: chocolate,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryOrange,
                      foregroundColor: Colors.white,
                      shape: StadiumBorder(),
                    ),
                    child: Text(buttonText),
                  ),
                ],
              ),
              SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(primaryOrange),
              ),
              SizedBox(height: 6),
              Text(
                "Progression : ${(progress * 100).toStringAsFixed(0)}%",
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== Dictionary Page (stylisée) ====================

class DictionaryPage extends StatefulWidget {
  const DictionaryPage({super.key});

  @override
  _DictionaryPageState createState() => _DictionaryPageState();
}

class _DictionaryPageState extends State<DictionaryPage> {
  final Color primaryOrange = Colors.orange.shade300;
  final Color softOrange = Colors.orange.shade100;
  final Color chocolate = const Color(0xFF8D5A2F);

  final List<Map<String, String>> dictionaryEntries = [
    {
      "mooré": "Baaba",
      "fr": "Bonjour / Salut",
      "en": "Hello / Hi",
      "definition": "Salutation courante en mooré",
    },
    {
      "mooré": "Yamb laafi",
      "fr": "Comment ça va ?",
      "en": "How are you?",
      "definition": "Formule de politesse en mooré",
    },
    {
      "mooré": "Wend naaba",
      "fr": "Merci beaucoup",
      "en": "Thank you very much",
      "definition": "Expression de gratitude",
    },
  ];

  String _searchText = '';
  String sourceLang = "mooré";
  String targetLang = "fr";

  final Map<String, String> langLabels = {
    "mooré": "Mooré",
    "fr": "Français",
    "en": "Anglais",
  };

  List<Map<String, String>> get filteredEntries {
    if (_searchText.isEmpty) return dictionaryEntries;

    return dictionaryEntries.where((entry) {
      final query = _searchText.toLowerCase();
      return entry[sourceLang]!.toLowerCase().contains(query) ||
          entry[targetLang]!.toLowerCase().contains(query);
    }).toList();
  }

  void swapLanguages() {
    setState(() {
      final temp = sourceLang;
      sourceLang = targetLang;
      targetLang = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade100,
      child: Column(
        children: [
          const SizedBox(height: 20),

          // Sélecteurs de langues
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: sourceLang,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Langue source",
                      labelStyle: TextStyle(color: chocolate),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    items: langLabels.keys.map((lang) {
                      return DropdownMenuItem(
                        value: lang,
                        child: Text(langLabels[lang]!),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        sourceLang = val!;
                      });
                    },
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.swap_horiz, size: 28, color: primaryOrange),
                  onPressed: swapLanguages,
                  tooltip: "Échanger les langues",
                ),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: targetLang,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Langue cible",
                      labelStyle: TextStyle(color: chocolate),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    items: langLabels.keys.map((lang) {
                      return DropdownMenuItem(
                        value: lang,
                        child: Text(langLabels[lang]!),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        targetLang = val!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: primaryOrange),
                hintText: 'Rechercher un mot...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
            ),
          ),

          // Liste filtrée
          Expanded(
            child: filteredEntries.isEmpty
                ? Center(
                    child: Text(
                      "😕 Aucun mot trouvé",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredEntries.length,
                    itemBuilder: (context, index) {
                      final entry = filteredEntries[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            backgroundColor: softOrange,
                            child: Icon(Icons.translate, color: primaryOrange),
                          ),
                          title: Text(
                            entry[sourceLang] ?? '',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: chocolate,
                            ),
                          ),
                          subtitle: Text(
                            '${langLabels[targetLang]} : ${entry[targetLang] ?? ""}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                          trailing: entry["definition"] != null
                              ? Icon(
                                  Icons.info_outline,
                                  color: primaryOrange.withOpacity(0.8),
                                )
                              : null,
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

// ==================== Lesson Details Page ====================

class LessonDetailsPage extends StatefulWidget {
  final Map<String, dynamic> lessonData;

  const LessonDetailsPage({super.key, required this.lessonData});

  @override
  _LessonDetailsPageState createState() => _LessonDetailsPageState();
}

class _LessonDetailsPageState extends State<LessonDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final lesson = widget.lessonData;
    final sections = lesson['sections'] as List<dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson['title']),
        backgroundColor: Colors.orange.shade300,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: sections.length,
        itemBuilder: (context, sectionIndex) {
          final section = sections[sectionIndex];
          final chapters = section['chapters'] as List<dynamic>;

          return ExpansionTile(
            title: Text(
              section['title'],
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            children: List.generate(chapters.length, (chapterIndex) {
              final chapter = chapters[chapterIndex];
              return ListTile(
                title: Text(chapter['title']),
                trailing: Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ChapterContentPage(chapterData: chapter),
                    ),
                  );
                },
              );
            }),
          );
        },
      ),
    );
  }
}

// ==================== Chapter Content Page ====================

class ChapterContentPage extends StatelessWidget {
  final Map<String, dynamic> chapterData;

  const ChapterContentPage({super.key, required this.chapterData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(chapterData['title']),
        backgroundColor: Colors.orange.shade300,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(chapterData['content'], style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
