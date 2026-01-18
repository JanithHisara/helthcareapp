import 'package:flutter/material.dart';

class AppointmentPage extends StatelessWidget {
  const AppointmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment')),
      body: const Center(
        child: Text(
          'Doctor Appointment Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
