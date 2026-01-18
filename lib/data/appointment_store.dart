import 'package:flutter/material.dart';

class Appointment {
  final String doctorName;
  final DateTime date;
  final TimeOfDay time;

  Appointment({
    required this.doctorName,
    required this.date,
    required this.time,
  });
}

class AppointmentStore {
  AppointmentStore._();

  // Global appointment list (reactive)
  static final ValueNotifier<List<Appointment>> appointments =
      ValueNotifier<List<Appointment>>([]);

  static void addAppointment(Appointment appointment) {
    final current = List<Appointment>.from(appointments.value);
    current.add(appointment);
    appointments.value = current;
  }

  static void clear() {
    appointments.value = [];
  }
}
