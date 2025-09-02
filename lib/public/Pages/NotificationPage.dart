import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  final List<NotificationItem> notifications = [
    NotificationItem(
      title: 'Nouveau cours disponible',
      description: 'Découvrez le cours "Vocabulaire de base en Moore".',
      date: '19 août 2025',
    ),
    NotificationItem(
      title: 'Défi du jour',
      description: 'Complétez le défi sur les salutations en Moore.',
      date: '18 août 2025',
    ),
    NotificationItem(
      title: 'Rappel',
      description: 'N’oubliez pas votre leçon quotidienne !',
      date: '17 août 2025',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white70),
        title: Text('Notifications', style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 11, 112, 79),
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: ListTile(
              leading: Icon(Icons.notifications, color: Colors.orange[800]),
              title: Text(
                item.title,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item.description),
              trailing: Text(item.date, style: TextStyle(fontSize: 12)),
              onTap: () {
                // Action possible au clic (par exemple, ouvrir détail)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Notification sélectionnée')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class NotificationItem {
  final String title;
  final String description;
  final String date;

  NotificationItem({
    required this.title,
    required this.description,
    required this.date,
  });
}
