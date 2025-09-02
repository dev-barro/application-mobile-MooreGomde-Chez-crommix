import 'package:aplimoore/public/Pages/NotificationPage.dart';
import 'package:aplimoore/public/ProfilPage/UserProfilPage.dart';
import 'package:aplimoore/public/app_Bar.dart';
import 'package:aplimoore/widgets/drawer_widget_navigation.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final Color secondaryColor = Colors.orange.shade100;
  final Color chocolateColor = const Color(0xFFD2691E);

  final List<String> exploreItems = [
    "Proverbes mooré",
    "Vidéos culturelles",
    "Quiz rapide",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerNavigationWidget(),
      appBar: customAppBar(
        title: 'Accueil',
        showBackButton: false,
        backgroundColor: chocolateColor,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_3_sharp, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UserProfilPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationsPage()),
              );
            },
          ),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [secondaryColor, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ✅ En-tête texte
                Text(
                  "Bienvenue dans Mooré Gomde 👋",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: chocolateColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Apprends à parler et écrire le Mooré facilement et en t’amusant.",
                  style: TextStyle(fontSize: 16, color: Colors.grey[800]),
                ),

                const SizedBox(height: 24),

                // ✅ Mot du jour
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.volume_up, color: chocolateColor),
                    title: const Text(
                      "Mot du jour",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text("Baaba - Bonjour / Salut"),
                    trailing: TextButton(
                      child: const Text('Écouter'),
                      onPressed: () {},
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                //  Dernière leçon
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.school, color: chocolateColor),
                    title: const Text(
                      "Dernière leçon",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text("Continue ton apprentissage"),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: chocolateColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Continuer"),
                      onPressed: () {},
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ✅ À explorer
                Text(
                  "À explorer",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: chocolateColor,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 130,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: exploreItems.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return Container(
                        width: 160,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              index == 0
                                  ? Icons.menu_book
                                  : index == 1
                                  ? Icons.video_library
                                  : Icons.quiz,
                              size: 40,
                              color: chocolateColor,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              exploreItems[index],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: chocolateColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
