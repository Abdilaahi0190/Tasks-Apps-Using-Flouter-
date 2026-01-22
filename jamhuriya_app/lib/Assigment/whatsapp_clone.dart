import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppClone());
}

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppHome(),
    );
  }
}

class WhatsAppHome extends StatefulWidget {
  const WhatsAppHome({super.key});

  @override
  State<WhatsAppHome> createState() => _WhatsAppHomeState();
}

class _WhatsAppHomeState extends State<WhatsAppHome> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),

      appBar: AppBar(
        backgroundColor: const Color(0xFF008069),
        elevation: 0,
        title: Text(
          _currentIndex == 0
              ? "WhatsApp"
              : _currentIndex == 1
              ? "Status"
              : _currentIndex == 2
              ? "Communities"
              : "Calls",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: const [
          Icon(Icons.camera_alt_outlined),
          SizedBox(width: 18),
          Icon(Icons.search),
          SizedBox(width: 18),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),

      body: _buildBody(),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF25D366),
        onPressed: () {},
        child: Icon(_currentIndex == 0 ? Icons.chat : Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF008069),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chats"),
          BottomNavigationBarItem(icon: Icon(Icons.update), label: "Status"),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: "Communities",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"),
        ],
      ),
    );
  }

  /// BODY CONTENT (same page)
  Widget _buildBody() {
    if (_currentIndex == 0) return _chats();
    if (_currentIndex == 1) return _center("Status");
    if (_currentIndex == 2) return _center("Communities");
    return _center("Calls");
  }

  Widget _center(String text) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _chats() {
    return ListView(
      children: const [
        ChatItem(
          name: "Unspecified",
          message: "Can't talk, WhatsApp only",
          time: "Yesterday",
        ),
        ChatItem(name: "UnKnownj", message: "Sticker", time: "Yesterday"),
        ChatItem(name: "Isma", message: "I don't know", time: "Yesterday"),
        ChatItem(name: "Faith", message: "Video call", time: "Yesterday"),
        ChatItem(name: "Mo Aliir", message: "Voice message", time: "Yesterday"),
        ChatItem(name: "The Hacker", message: "Voice call", time: "Yesterday"),
        ChatItem(
          name: "The Legend",
          message: "Group invite",
          time: "Yesterday",
        ),
      ],
    );
  }
}

class ChatItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;

  const ChatItem({
    super.key,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.grey,
        child: Text(name[0], style: const TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(message),
      trailing: Text(
        time,
        style: const TextStyle(fontSize: 12, color: Colors.black45),
      ),
    );
  }
}
