// ─────────────────────────────────────────────────────────
//  main.dart
//
//  Entry point of the Contact List app.
//  We set up the app theme here so the colours and fonts
//  stay the same across every screen.
// ─────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'screens/contact_list_screen.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hide the debug ribbon in the top-right corner
      debugShowCheckedModeBanner: false,

      title: 'Contact List',

      // ── App-wide colour theme ─────────────────────────
      // The design uses a blue-grey header colour: #5F8FA3
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5F8FA3),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
      ),

      // The only screen in this app
      home: const ContactListScreen(),
    );
  }
}
