import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';
import '../data/appointment_store.dart';

class MyAppointmentsPage extends StatelessWidget {
  const MyAppointmentsPage({super.key});

  String _formatDate(DateTime d) => d.toLocal().toString().split(' ')[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        actions: const [LogoutButton()],
      ),
      body: ValueListenableBuilder<List<Appointment>>(
        valueListenable: AppointmentStore.appointments,
        builder: (context, list, _) {
          if (list.isEmpty) {
            return const Center(
              child: Text(
                'No appointments yet.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final a = list[index];
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: const Icon(Icons.medical_services, color: Colors.red),
                  title: Text(
                    a.doctorName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Date: ${_formatDate(a.date)}\nTime: ${a.time.format(context)}',
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
