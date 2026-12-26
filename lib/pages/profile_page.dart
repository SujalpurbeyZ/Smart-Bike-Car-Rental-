import 'package:material_ui/material_ui.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFE8EEFA),
              child: Icon(
                Icons.person,
                size: 50,
                color: Color(0xFF537FC7),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'User Name',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            profileOption(Icons.person_outline, 'Edit Profile'),
            profileOption(Icons.history, 'Booking History'),
            profileOption(Icons.settings_outlined, 'Settings'),
            profileOption(Icons.help_outline, 'Help & Support'),
            profileOption(Icons.logout, 'Logout'),
          ],
        ),
      ),
    );
  }

  Widget profileOption(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF537FC7)),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      onTap: () {},
    );
  }
}