import 'package:aplimoore/public/app_Bar.dart';
import 'package:flutter/material.dart';

class CulturePage extends StatefulWidget {
  const CulturePage({super.key});

  @override
  State<CulturePage> createState() => _CulturePageState();
}

class _CulturePageState extends State<CulturePage> {
  final TextEditingController _searchController = TextEditingController();
  Color chocolateColor = Color(0xFFD2691E); // Couleur Chocolate

  // Contenus exemple, avec comédie ajoutée
  final List<Map<String, String>> _allItems = [
    {
      "type": "proverbe",
      "titre": "La patience est une vertu",
      "contenu": "« Zaka n’soongo tondo, zaame y yid taaba. »",
    },
    {
      "type": "conte",
      "titre": "Le lièvre et la tortue version mooré",
      "contenu": "Un jour, le lièvre mooré défia la tortue à une course…",
    },
    {
      "type": "histoire",
      "titre": "Nassara et le Baobab",
      "contenu":
          "Autrefois, Nassara, le sage du village, s’interrogeait sur la force du baobab...",
    },
    {
      "type": "musique",
      "titre": "Chant traditionnel Mossi",
      "contenu": "Clique pour écouter un chant mooré.",
      // Pas de lien pour l'instant
    },
    {
      "type": "video",
      "titre": "Danse du Festival Yennenga",
      "contenu": "Découvrez la danse mooré en vidéo.",
      // Pas de lien pour l'instant
    },
    {
      "type": "comedie",
      "titre": "Sketch comique en mooré",
      "contenu":
          "Un sketch drôle racontant la vie quotidienne dans un village mooré.",
    },
    {
      "type": "comedie",
      "titre": "Monologue humoristique",
      "contenu": "Une courte scène comique pleine d’humour local.",
    },
    {
      "type": "proverbe",
      "titre": "Entraide",
      "contenu": "« Ya taaba zu’d zand, n za’t taaba teend. »",
    },
    {
      "type": "musique",
      "titre": "Balafon en fête",
      "contenu": "Ambiance mooré avec instruments traditionnels.",
    },
  ];

  String _search = '';
  String _selectedType = 'Tous';

  List<String> get _types => [
    'Tous',
    'proverbe',
    'conte',
    'histoire',
    'musique',
    'video',
    'comedie',
  ];

  List<Map<String, String>> get _filteredItems {
    return _allItems.where((item) {
      final matchType =
          _selectedType == 'Tous' || item['type'] == _selectedType;
      final matchSearch =
          _search.isEmpty ||
          item['titre']!.toLowerCase().contains(_search.toLowerCase()) ||
          item['contenu']!.toLowerCase().contains(_search.toLowerCase());
      return matchType && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.green.shade700;
    final secondaryColor = Colors.orange.shade200;
    Color chocolateColor = Color(0xFFD2691E); // Couleur Chocolate

    return Scaffold(
      appBar: customAppBar(
        backgroundColor: chocolateColor,
        automaticallyImplyLeading: true,
      ),
      body: Container(
        child: Column(
          children: [
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Rechercher proverbe, conte, histoire, musique...",
                  prefixIcon: Icon(Icons.search, color: primaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                ),
                onChanged: (query) => setState(() => _search = query),
              ),
            ),
            // Filtres
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 4,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _types.map((type) {
                    final bool selected = _selectedType == type;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(
                          type[0].toUpperCase() + type.substring(1),
                          style: TextStyle(
                            color: selected ? Colors.white : Color(0xFF333333),
                            fontWeight: selected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        selected: selected,
                        selectedColor: chocolateColor,
                        backgroundColor: Colors.white,
                        side: BorderSide(color: chocolateColor, width: 1.5),
                        onSelected: (_) => setState(() => _selectedType = type),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            // Affichage contenu filtré
            Expanded(
              child: _filteredItems.isEmpty
                  ? Center(
                      child: Text(
                        "Aucun résultat trouvé.",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 18,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: _filteredItems.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        final String type = item['type'] ?? '';
                        final Color cardColor = type == "proverbe"
                            ? Colors.yellow.shade100
                            : type == "conte"
                            ? Colors.lightBlue.shade50
                            : type == "histoire"
                            ? Colors.green.shade50
                            : type == "musique"
                            ? Colors.purple.shade50
                            : type == "video"
                            ? Colors.red.shade50
                            : type == "comedie"
                            ? Colors.amber.shade100
                            : Colors.white;
                        final IconData icon = type == "proverbe"
                            ? Icons.format_quote
                            : type == "conte"
                            ? Icons.menu_book
                            : type == "histoire"
                            ? Icons.history_edu
                            : type == "musique"
                            ? Icons.music_note
                            : type == "video"
                            ? Icons.videocam
                            : type == "comedie"
                            ? Icons.theater_comedy
                            : Icons.text_snippet;
                        return Card(
                          color: cardColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                            side: BorderSide(
                              color: primaryColor.withValues(alpha: .15),
                              width: 1,
                            ),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: chocolateColor,
                              child: Icon(icon, color: Colors.white),
                            ),
                            title: Text(
                              item['titre'] ?? '',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: chocolateColor,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                item['contenu'] ?? '',
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            // Pas de trailing car pas de liens/multimédia encore
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
