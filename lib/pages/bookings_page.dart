import 'package:material_ui/material_ui.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month, size: 65, color: Colors.grey),
            SizedBox(height: 12),
            Text('No bookings yet'),
            Text('Your bookings will appear here.'),
          ],
        ),
      ),
    );
  }
}