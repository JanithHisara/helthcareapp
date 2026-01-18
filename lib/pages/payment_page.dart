import 'package:flutter/material.dart';
import '../data/appointment_store.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ read booking data passed from BookingPage
    final args = ModalRoute.of(context)?.settings.arguments;

    String? doctorName;
    DateTime? date;
    TimeOfDay? time;

    if (args is Map) {
      doctorName = args['doctorName'] as String?;
      date = args['date'] as DateTime?;
      time = args['time'] as TimeOfDay?;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.credit_card, size: 60, color: Colors.red),
                  const SizedBox(height: 10),
                  const Text(
                    'Payment Demo',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  if (doctorName != null && date != null && time != null) ...[
                    Text('Doctor: $doctorName'),
                    Text('Date: ${date.toLocal().toString().split(" ")[0]}'),
                    Text('Time: ${time.format(context)}'),
                    const SizedBox(height: 12),
                  ],

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // ✅ Save appointment only if data exists
                        if (doctorName != null && date != null && time != null) {
                          AppointmentStore.addAppointment(
                            Appointment(
                              doctorName: doctorName!,
                              date: date!,
                              time: time!,
                            ),
                          );
                        }

                        // ✅ Go home and clear stack
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/home',
                          (route) => false,
                        );
                      },
                      child: const Text('Pay & Save Appointment'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
