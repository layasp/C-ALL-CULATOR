import 'package:flutter/material.dart';

class Calculator {
  final String id;        // Unique ID for Favorites (e.g., 'age_01')
  final String name;      // Display name
  final String category;  // e.g., 'Health'
  final IconData icon;    // Icon for the grid
  final Widget page;      // The screen to open

  Calculator({
    required this.id,
    required this.name,
    required this.category,
    required this.icon,
    required this.page,
  });
}