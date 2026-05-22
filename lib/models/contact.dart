// ─────────────────────────────────────────────────────────
//  models/contact.dart
//
//  A simple data class that represents one contact.
//  Each contact has a name and a phone number.
//
//  In a real app this would connect to a database,
//  but for this assignment we only need the UI.
// ─────────────────────────────────────────────────────────

class Contact {
  final String name;
  final String phone;

  // Constructor — sets name and phone when we create a Contact
  const Contact({
    required this.name,
    required this.phone,
  });
}
