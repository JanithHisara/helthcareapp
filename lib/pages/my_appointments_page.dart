import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class MyAppointmentsPage extends StatelessWidget {
  const MyAppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        actions: const [LogoutButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          ListTile(
            leading: Icon(Icons.medical_services, color: Colors.red),
            title: Text('Dr. Amila Perera'),
            subtitle: Text('20 Jan 2026 | 10:30 AM'),
          ),
        ],
      ),
    );
  }
}
