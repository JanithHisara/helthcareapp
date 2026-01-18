import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Care Home'),
        actions: const [LogoutButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            homeTile(context, 'Book Appointment', Icons.calendar_month, '/appointment'),
            homeTile(context, 'My Appointments', Icons.list, '/myAppointments'),
            homeTile(context, 'Profile', Icons.person, '/profile'),
          ],
        ),
      ),
    );
  }

  Widget homeTile(BuildContext context, String text, IconData icon, String route) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.red),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
