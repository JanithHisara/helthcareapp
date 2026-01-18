import 'package:flutter/material.dart';
import 'pages/signin_page.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/appointment_page.dart';
import 'pages/booking_page.dart';
import 'pages/payment_page.dart';
import 'pages/my_appointments_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const HealthCareApp());
}

class HealthCareApp extends StatelessWidget {
  const HealthCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.red),
        ),
      ),
      initialRoute: '/signin',
      routes: {
        '/signin': (context) => const SignInPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/appointment': (context) => const AppointmentPage(),
        '/booking': (context) => const BookingPage(),
        '/payment': (context) => const PaymentPage(),
        '/myAppointments': (context) => const MyAppointmentsPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
