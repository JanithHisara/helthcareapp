import 'package:flutter/material.dart';
import '../widgets/logout_button.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay selectedTime = const TimeOfDay(hour: 10, minute: 30);

  String _formatDate(DateTime d) => d.toLocal().toString().split(' ')[0];

  @override
  Widget build(BuildContext context) {
    final doctorName = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
        actions: const [LogoutButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Icon(Icons.medical_services, color: Colors.red),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        doctorName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // ✅ Date
                _infoRow(
                  leftText: 'Date: ${_formatDate(selectedDate)}',
                  buttonText: 'Change Date',
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (date != null) {
                      setState(() => selectedDate = date);
                    }
                  },
                ),
                const SizedBox(height: 10),

                // ✅ Time
                _infoRow(
                  leftText: 'Time: ${selectedTime.format(context)}',
                  buttonText: 'Change Time',
                  onPressed: () async {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: selectedTime,
                    );
                    if (time != null) {
                      setState(() => selectedTime = time);
                    }
                  },
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.payment),
                    onPressed: () {
                      // ✅ pass booking info to payment page
                      Navigator.pushNamed(
                        context,
                        '/payment',
                        arguments: {
                          'doctorName': doctorName,
                          'date': selectedDate,
                          'time': selectedTime,
                        },
                      );
                    },
                    label: const Text('Proceed to Payment'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow({
    required String leftText,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            leftText,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        ElevatedButton(onPressed: onPressed, child: Text(buttonText)),
      ],
    );
  }
}
