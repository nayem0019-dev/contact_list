// ─────────────────────────────────────────────────────────
//  screens/contact_list_screen.dart
//
//  The one and only screen in this app.
//
//  Layout (top to bottom):
//  ┌─────────────────────────────┐
//  │     Contact List  (header)  │  ← blue-grey AppBar
//  ├─────────────────────────────┤
//  │  [ Name TextFormField     ] │  ← white outlined input
//  │  [ Phone TextFormField    ] │  ← white outlined input
//  │  [        Add             ] │  ← ElevatedButton
//  ├─────────────────────────────┤
//  │  👤 Jawad   01877-777777  📞│  ← ListTile
//  │  👤 Ferdous 01673-777777  📞│  ← ListTile
//  │  👤 Hasan   01745-777777  📞│  ← ListTile
//  │  ...                        │
//  └─────────────────────────────┘
//
//  Widgets used (as required by assignment):
//  • TextFormField  — name and phone inputs
//  • ElevatedButton — the Add button
//  • ListTile       — each contact row
//  • Card           — wraps the form area
// ─────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../widgets/contact_tile.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  // ── Controllers ──────────────────────────────────────────
  // TextEditingController lets us read what the user typed
  // into a TextFormField at any time.
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  // GlobalKey lets us access and validate the Form widget
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // ── Sample contacts (pre-filled to match the design) ─────
  // In a real app this would come from a database.
  // For this UI-only assignment, we hardcode them.
  final List<Contact> _contacts = const [
    Contact(name: 'Jawad',   phone: '01877-777777'),
    Contact(name: 'Ferdous', phone: '01673-777777'),
    Contact(name: 'Hasan',   phone: '01745-777777'),
    Contact(name: 'Hasan',   phone: '01745-777777'),
    Contact(name: 'Hasan',   phone: '01745-777777'),
  ];

  // ── Colours matching the design image ────────────────────
  // The header / button colour is a muted blue-grey
  static const Color _primaryColor = Color(0xFF5F8FA3);

  @override
  void dispose() {
    // Always dispose controllers when the widget is removed
    // to prevent memory leaks
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ── AppBar ─────────────────────────────────────────────
      // The blue-grey "Contact List" header bar at the top.
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Contact List',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // ── Body ───────────────────────────────────────────────
      // Column holds:
      //   1. The form card (name field + phone field + add button)
      //   2. The scrollable list of contacts below
      body: Column(
        children: [
          // ── FORM SECTION ─────────────────────────────────
          // Wrapped in a Card to give it the white elevated look
          // that matches the design.
          Card(
            margin: const EdgeInsets.all(12),
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ── Name TextFormField ──────────────────
                    // TextFormField = a text input box.
                    // It works with Form for validation.
                    TextFormField(
                      controller: _nameController,

                      // Keyboard type — normal text keyboard
                      keyboardType: TextInputType.name,

                      // Text capitalization — capitalize each word
                      textCapitalization: TextCapitalization.words,

                      // What shows inside the box as a placeholder
                      decoration: InputDecoration(
                        hintText: 'Hasan',
                        hintStyle: const TextStyle(
                          color: Color(0xFF9E9E9E),
                          fontSize: 14,
                        ),
                        // Outlined border — matches the design
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: Color(0xFFBDBDBD),
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: Color(0xFFBDBDBD),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: _primaryColor,
                            width: 1.5,
                          ),
                        ),
                        // Compact padding inside the field
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: Colors.white,
                      ),

                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF212121),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── Phone TextFormField ─────────────────
                    TextFormField(
                      controller: _phoneController,

                      // Show numeric keyboard with phone layout
                      keyboardType: TextInputType.phone,

                      decoration: InputDecoration(
                        hintText: '01745-777777',
                        hintStyle: const TextStyle(
                          color: Color(0xFF9E9E9E),
                          fontSize: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: Color(0xFFBDBDBD),
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: Color(0xFFBDBDBD),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: _primaryColor,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        isDense: true,
                        filled: true,
                        fillColor: Colors.white,
                      ),

                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF212121),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ── Add ElevatedButton ──────────────────
                    // ElevatedButton is a raised clickable button.
                    // SizedBox gives it a fixed height to match design.
                    SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          // UI only — no actual save logic needed.
                          // We just clear the fields to show the button works.
                          _nameController.clear();
                          _phoneController.clear();

                          // Dismiss the keyboard
                          FocusScope.of(context).unfocus();
                        },

                        style: ElevatedButton.styleFrom(
                          // Button background = same blue-grey as header
                          backgroundColor: _primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),

                        child: const Text(
                          'Add',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── CONTACT LIST SECTION ──────────────────────────
          // Expanded fills all remaining screen space below the form.
          // ListView shows the contacts as scrollable ListTile rows.
          Expanded(
            child: ListView.builder(
              // Remove default top/bottom padding from the list
              padding: EdgeInsets.zero,

              // How many contacts to show
              itemCount: _contacts.length,

              // Called once for each contact in the list
              itemBuilder: (context, index) {
                return ContactTile(contact: _contacts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
