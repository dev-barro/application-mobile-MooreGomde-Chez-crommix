import 'package:aplimoore/models/contact.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final Contact? contact;
  const ChatPage({super.key, this.contact});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {"sender": "ia", "text": "Bienvenue ! Pose-moi une question."},
  ];

  String replyingTo = "";

  void sendMessage(String text) {
    if (text.isEmpty) return;

    setState(() {
      messages.add({"sender": "me", "text": text, "reply": replyingTo});
      replyingTo = "";
    });

    _controller.clear();

  // Réponse IA simple
  if (widget.contact == null) {
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        messages.add({"sender": "ia", "text": "Réponse IA à : $text"});
      });
    });
  }
  }

  void deleteMessage(int index) {
    setState(() {
      messages.removeAt(index);
    });
  }

  void replyToMessage(String text) {
    setState(() {
      replyingTo = text;
    });
  }

  Widget buildMessage(Map<String, dynamic> msg, int index) {
    bool isMe = msg["sender"] == "me";

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Actions"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.reply),
                  title: Text("Répondre"),
                  onTap: () {
                    Navigator.pop(context);
                    replyToMessage(msg["text"]);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.delete),
                  title: Text("Supprimer"),
                  onTap: () {
                    Navigator.pop(context);
                    deleteMessage(index);
                  },
                ),
              ],
            ),
          ),
        ),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isMe ? Colors.orange.shade200 : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (msg["reply"] != null && msg["reply"] != "")
                Container(
                  padding: EdgeInsets.all(6),
                  margin: EdgeInsets.only(bottom: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    msg["reply"],
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
              Text(msg["text"]),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        title: widget.contact == null
            ? const Text("Chat IA & Communautaire")
            : Text(widget.contact!.name),
        backgroundColor: const Color(0xFFD2691E),
      ),
      body: Column(
        children: [
          if (widget.contact != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "En conversation avec ${widget.contact!.name}",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) =>
                  buildMessage(messages[index], index),
            ),
          ),
          if (replyingTo != "")
            Container(
              padding: EdgeInsets.all(8),
              color: Colors.grey.shade300,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "En réponse à: $replyingTo",
                      style: TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        replyingTo = "";
                      });
                    },
                  ),
                ],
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
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Color(0xFFD2691E)),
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
