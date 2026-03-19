import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CAllCopyButton extends StatelessWidget {
  final String textToCopy;
  final String label;

  const CAllCopyButton({
    super.key, 
    required this.textToCopy, 
    this.label = "Copy", // Default label
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.content_copy, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      onPressed: () async {
        if (textToCopy.trim().isNotEmpty) {
          await Clipboard.setData(ClipboardData(text: textToCopy));
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Copied!"),
                behavior: SnackBarBehavior.floating,
                width: 85,
              ),
            );
          }
        }
      },
    );
  }
}