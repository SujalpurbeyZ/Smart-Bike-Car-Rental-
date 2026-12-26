import 'package:material_ui/material_ui.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_outline, size: 65, color: Colors.grey),
            SizedBox(height: 12),
            Text('Welcome to Savari Chat'),
            Text('Chat support will be available here.'),
          ],
        ),
      ),
    );
  }
}