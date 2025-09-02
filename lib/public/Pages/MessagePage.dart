// import 'package:aplimoore/data/contacts.dart';
// import 'package:aplimoore/public/ChatPage.dart';
// import 'package:aplimoore/public/Pages/ContactPage.dart';
// import 'package:flutter/material.dart';


// class MessagesPage extends StatelessWidget {
//   const MessagesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Discussions"),
//         backgroundColor: const Color(0xFFD2691E),
//       ),
//       body: ListView.builder(
//         itemCount: contacts.length,
//         itemBuilder: (context, index) {
//           final contact = contacts[index];
//           return ListTile(
//             leading: CircleAvatar(
//               backgroundColor: Colors.orange.shade200,
//               child: Text(contact.name[0]),
//             ),
//             title: Text(contact.name),
//             subtitle: Text("Dernier message..."), // prévisualisation
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ChatPage(contact: contact),
//                 ),
//               );
//             },
//           );
//         },
//       ),

//       // 👉 Bouton flottant pour créer une discussion
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: const Color(0xFFD2691E),
//         child: const Icon(Icons.chat, color: Colors.white),
//         onPressed: () {
//           // Ouvre la liste des contacts
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => ContactsPage(contacts: contacts),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

// =======================
// Modèles
// =======================
class Contact {
  final String name;
  final String phone;
  const Contact({required this.name, required this.phone});
}

class Expert {
  final String name;
  final String speciality;
  const Expert({required this.name, required this.speciality});
}

// =======================
// Page Chat
// =======================
class ChatPage extends StatefulWidget {
  final String title; // titre du chat (IA, Contact, Expert…)
  const ChatPage({super.key, required this.title});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> messages = [
    {"sender": "ia", "text": "Bienvenue dans la discussion !"},
  ];

  void sendMessage(String text) {
    if (text.isEmpty) return;

    setState(() {
      messages.add({"sender": "me", "text": text});
    });

    _controller.clear();

    // Réponse auto pour l'exemple
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        messages.add({"sender": "ia", "text": "($text) -> réponse automatique"});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFFD2691E),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isMe = msg["sender"] == "me";
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe ? Colors.orange.shade200 : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(msg["text"] ?? ""),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Écrire un message...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFFD2691E)),
                  onPressed: () => sendMessage(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =======================
// Page principale Messages
// =======================
class MessagesPage extends StatelessWidget {
  MessagesPage({super.key});

  final List<Contact> contacts = const [
    Contact(name: "Alice", phone: "+226 70000001"),
    Contact(name: "Bob", phone: "+226 70000002"),
    Contact(name: "Charlie", phone: "+226 70000003"),
  ];

  final List<Expert> experts = const [
    Expert(name: "Prof. Diallo", speciality: "Grammaire Mooré"),
    Expert(name: "Mme Ouédraogo", speciality: "Conversation pratique"),
    Expert(name: "Mr. Smith", speciality: "Anglais appliqué"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Messagerie"),
        backgroundColor: const Color(0xFFD2691E),
      ),
      body: ListView(
        children: [
          // Section IA & Communauté
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.deepOrange,
              child: Icon(Icons.smart_toy, color: Colors.white),
            ),
            title: const Text("IA & Communauté"),
            subtitle: const Text("Discutez avec l'IA ou la communauté"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatPage(title: "IA & Communauté"),
                ),
              );
            },
          ),
          const Divider(),

          // Section Experts
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Experts disponibles",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          ...experts.map((expert) {
            return ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.brown,
                child: Icon(Icons.school, color: Colors.white),
              ),
              title: Text(expert.name),
              subtitle: Text(expert.speciality),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatPage(title: "Expert : ${expert.name}"),
                  ),
                );
              },
            );
          }).toList(),
          const Divider(),

          // Section Contacts
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Mes contacts",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          ...contacts.map((contact) {
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade200,
                child: Text(contact.name[0]),
              ),
              title: Text(contact.name),
              subtitle: Text("Cliquer pour discuter"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatPage(title: "Contact : ${contact.name}"),
                  ),
                );
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}
