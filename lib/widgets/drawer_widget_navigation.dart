import 'package:aplimoore/public/Pages/Settings.dart';
import 'package:aplimoore/public/ProfilPage/UserProfilPage.dart';
import 'package:flutter/material.dart';

class DrawerNavigationWidget extends StatelessWidget {
  DrawerNavigationWidget({super.key});

  // Couleur chocolaté
  Color chocolateColor = Color(0xFFD2691E); // Couleur Chocolate

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    chocolateColor,
                    Colors.orangeAccent,
                    Colors.yellowAccent,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 16, // distance du bas
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        'Menu',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Actialités'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Paramètres'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.gamepad),
              title: Text('Jouer au jeu'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profil'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserProfilPage()),
                );
                // Action possible au clic (par exemple, ouvrir le profil)
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Profil sélectionné')));
              },
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Se déconnecter'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
