import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkTheme = false;
  String _selectedLanguage = 'Mooré';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paramètres'),
        backgroundColor: Color.fromARGB(255, 11, 112, 79),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Activer les notifications'),
            value: _notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
            secondary: Icon(Icons.notifications),
          ),
          SwitchListTile(
            title: Text('Thème sombre'),
            value: _darkTheme,
            onChanged: (bool value) {
              setState(() {
                _darkTheme = value;
              });
              // Vous pouvez connecter ce booléen à la gestion de thème globale
            },
            secondary: Icon(Icons.brightness_6),
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text('Langue de l\'application'),
            subtitle: Text(_selectedLanguage),
            onTap: () {
              _showLanguageSelectionDialog();
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('À propos'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Apprentissage Mooré',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2025 VotreNom',
                children: [
                  Text('Cette application aide à apprendre la langue mooré.'),
                ],
              );
            },
          ),

          Divider(),
          ListTile(
            leading: Icon(Icons.star_rate),
            title: Text('Evaluer l\'application'),
            onTap: () {
              // Logique de déconnexion ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
          Divider(),
          // Règles ou le contract utilisateur
          ListTile(
            leading: Icon(Icons.rule),
            title: Text('Règles et conditions'),
            onTap: () {
              // Logique de règles et conditions ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Politique de confidentialité'),
            onTap: () {
              // Logique de politique de confidentialité ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
          Divider(),

          // Inviter un ami
          ListTile(
            leading: Icon(Icons.person_add),
            title: Text('Inviter un ami'),
            onTap: () {
              // Logique d'invitation ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
          Divider(),
          // Partager l'application
          ListTile(
            leading: Icon(Icons.share),
            title: Text('Partager l\'application'),
            onTap: () {
              // Logique de partage ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
          Divider(),

          ListTile(
            leading: Icon(Icons.delete_forever),
            title: Text('Supprimer le compte'),
            onTap: () {
              // Logique de suppression de compte ici
              Navigator.of(context).pop(); // Fermer la page des paramètres
            },
          ),
        ],
      ),
    );
  }

  void _showLanguageSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Sélectionnez la langue'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text('Mooré'),
                value: 'Mooré',
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                    Navigator.of(context).pop();
                  });
                },
              ),
              RadioListTile<String>(
                title: Text('Français'),
                value: 'Français',
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                    Navigator.of(context).pop();
                  });
                },
              ),
              RadioListTile<String>(
                title: Text('Anglais'),
                value: 'Anglais',
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                    Navigator.of(context).pop();
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
