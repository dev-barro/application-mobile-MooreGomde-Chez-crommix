import 'package:aplimoore/public/app_Bar.dart';
import 'package:flutter/material.dart';

class CommentPage extends StatefulWidget {
  const CommentPage({super.key});

  @override
  State<CommentPage> createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  final TextEditingController _commentController = TextEditingController();

  // Exemple de commentaires
  final List<Map<String, dynamic>> _comments = [
    {
      "author": "Alice",
      "message": "J’adore cette application, ça m’aide à progresser en mooré !",
      "time": "12:30",
      "likes": 4,
    },
    {
      "author": "Bob",
      "message": "Est-ce que quelqu’un peut partager des exercices de vocabulaire ?",
      "time": "13:10",
      "likes": 2,
    },
    {
      "author": "Charlie",
      "message": "Je trouve que les jeux éducatifs sont vraiment utiles 👍",
      "time": "14:05",
      "likes": 7,
    },
  ];

  void _addComment(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _comments.insert(0, {
        "author": "Moi",
        "message": text.trim(),
        "time": TimeOfDay.now().format(context),
        "likes": 0,
      });
    });

    _commentController.clear();
  }

  void _likeComment(int index) {
    setState(() {
      _comments[index]["likes"]++;
    });
  }

  @override
  Widget build(BuildContext context) {
    Color chocolateColor = const Color(0xFFD2691E);
    final Color primaryColor = const Color.fromARGB(255, 233, 235, 233);

    return Scaffold(
      appBar: customAppBar(
        title: "Commentaires",
        backgroundColor: chocolateColor,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, primaryColor.withValues(alpha: 0.0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Liste des commentaires
            Expanded(
              child: _comments.isEmpty
                  ? Center(
                      child: Text(
                        "Aucun commentaire pour le moment.",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      reverse: false,
                      padding: const EdgeInsets.all(12),
                      itemCount: _comments.length,
                      itemBuilder: (context, index) {
                        final comment = _comments[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: chocolateColor,
                              child: Text(
                                comment["author"][0],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              comment["author"],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: chocolateColor,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(comment["message"]),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text(
                                      comment["time"],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    InkWell(
                                      onTap: () => _likeComment(index),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.thumb_up,
                                              size: 16, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Text(
                                            "${comment["likes"]}",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Champ de saisie pour ajouter un commentaire
            SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        decoration: InputDecoration(
                          hintText: "Écrire un commentaire...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24.0),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleAvatar(
                      backgroundColor: chocolateColor,
                      child: IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed: () => _addComment(_commentController.text),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
