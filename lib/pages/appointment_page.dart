import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class AppointmentPage extends StatelessWidget {
  const AppointmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Doctor'),
        actions: const [LogoutButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          doctorCard(context, 'Dr. Amila Perera', 'Cardiologist', 'Mon–Fri', '9AM–1PM'),
          doctorCard(context, 'Dr. Nisansala Silva', 'Dermatologist', 'Tue–Sat', '2PM–6PM'),
          doctorCard(context, 'Dr. Kavindu Fernando', 'Physician', 'Mon–Thu', '10AM–4PM'),
          doctorCard(context, 'Dr. Ishara Jayasinghe', 'Neurologist', 'Wed–Sun', '3PM–7PM'),
          doctorCard(context, 'Dr. Samantha Perera', 'Orthopedic', 'Mon–Sat', '11AM–5PM'),
        ],
      ),
    );
  }

  Widget doctorCard(BuildContext context, String name, String spec, String days, String time) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$spec\n$days | $time'),
        isThreeLine: true,
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/booking', arguments: name);
          },
          child: const Text('Select'),
        ),
      ),
    );
  }
}
