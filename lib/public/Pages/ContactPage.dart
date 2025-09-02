
import 'package:aplimoore/models/contact.dart';
import 'package:aplimoore/public/ChatPage.dart';
import 'package:flutter/material.dart';


class ContactsPage extends StatelessWidget {


  final List<Contact> contacts;
   ContactsPage({super.key, required this.contacts});



  @override
  Widget build(BuildContext context) {

    
    return Scaffold(
      appBar: AppBar(
        title: Text("Sélectionner un contact"),
        backgroundColor: const Color(0xFFD2691E),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange.shade200,
              child: Text(contact.name[0]), // première lettre du nom
            ),
            title: Text(contact.name),
            subtitle: Text(contact.phone),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatPage(contact: contact),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
