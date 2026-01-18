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
          doctorCard(context, 'Dr. Amila Perera', 'Cardiologist', 'Mon–Fri', '9:00 AM – 1:00 PM'),
          doctorCard(context, 'Dr. Nisansala Silva', 'Dermatologist', 'Tue–Sat', '2:00 PM – 6:00 PM'),
          doctorCard(context, 'Dr. Kavindu Fernando', 'General Physician', 'Mon–Thu', '10:00 AM – 4:00 PM'),
          doctorCard(context, 'Dr. Ishara Jayasinghe', 'Neurologist', 'Wed–Sun', '3:00 PM – 7:00 PM'),
          doctorCard(context, 'Dr. Samantha Perera', 'Orthopedic', 'Mon–Sat', '11:00 AM – 5:00 PM'),
          doctorCard(context, 'Dr. Malith Senanayake', 'ENT Specialist', 'Fri–Sun', '8:00 AM – 12:00 PM'),
        ],
      ),
    );
  }

  Widget doctorCard(
    BuildContext context,
    String name,
    String spec,
    String days,
    String time,
  ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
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
      ),
    );
  }
}
