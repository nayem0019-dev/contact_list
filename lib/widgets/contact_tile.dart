// ─────────────────────────────────────────────────────────
//  widgets/contact_tile.dart
//
//  A reusable widget that displays ONE contact as a ListTile.
//
//  Layout of one row:
//  ┌──────────────────────────────────────────┐
//  │  👤  Jawad          (name in red)     📞 │
//  │      01877-777777   (phone in grey)      │
//  └──────────────────────────────────────────┘
//
//  ListTile is a Flutter widget made exactly for this pattern:
//  icon on left, title + subtitle in middle, icon on right.
// ─────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactTile extends StatelessWidget {
  // The contact to display — passed in from the ListView
  final Contact contact;

  const ContactTile({super.key, required this.contact});

  // The muted blue-grey colour used in the design
  static const Color _primaryColor = Color(0xFF5F8FA3);

  // The red/brown colour used for contact names in the design
  static const Color _nameColor = Color(0xFFB04040);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── ListTile ─────────────────────────────────────────
        // ListTile is the assignment-required widget for contact rows.
        // It has built-in slots for: leading icon, title, subtitle,
        // and trailing icon — perfect for this design.
        ListTile(
          // ── Left side: person icon ──────────────────────
          // leading = the widget shown on the LEFT of the tile
          leading: const Icon(
            Icons.person,
            color: Color(0xFF9E9E9E), // grey person silhouette
            size: 28,
          ),

          // ── Middle top: contact name ─────────────────────
          // title = the main (larger) text in the middle
          title: Text(
            contact.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              // Red-brown colour matching the design
              color: _nameColor,
            ),
          ),

          // ── Middle bottom: phone number ──────────────────
          // subtitle = the smaller text below the title
          subtitle: Text(
            contact.phone,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF757575), // grey
              fontWeight: FontWeight.w400,
            ),
          ),

          // ── Right side: phone call icon ──────────────────
          // trailing = the widget shown on the RIGHT of the tile
          trailing: const Icon(
            Icons.phone,
            color: _primaryColor, // blue-grey phone icon
            size: 22,
          ),

          // Tight vertical padding to match the compact design
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 2,
          ),
          dense: true, // makes the tile more compact
        ),

        // ── Divider line between contacts ─────────────────
        const Divider(
          height: 1,
          thickness: 0.5,
          color: Color(0xFFEEEEEE),
          indent: 20,
          endIndent: 20,
        ),
      ],
    );
  }
}
