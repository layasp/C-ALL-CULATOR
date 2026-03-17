import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For copying to clipboard
import '../logic/password_logic.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  double _length = 12;
  bool _useUppercase = true;
  bool _useNumbers = true;
  bool _useSpecial = true;
  String _generatedPassword = "";

  void _generate() {
    setState(() {
      _generatedPassword = PasswordLogic.generatePassword(
        length: _length.toInt(),
        useUppercase: _useUppercase,
        useNumbers: _useNumbers,
        useSpecial: _useSpecial,
      );
    });
  }

  @override
  void initState() {
    super.initState();
    _generate(); // Generate one on start
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Password Generator")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Display Area
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _generatedPassword,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: _generatedPassword));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Copied to clipboard!")));
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Controls
            Text("Length: ${_length.toInt()}"),
            Slider(
              value: _length,
              min: 6,
              max: 32,
              divisions: 26,
              onChanged: (val) => setState(() { _length = val; _generate(); }),
            ),
            
            SwitchListTile(
              title: const Text("Include Uppercase"),
              value: _useUppercase,
              onChanged: (val) => setState(() { _useUppercase = val; _generate(); }),
            ),
            SwitchListTile(
              title: const Text("Include Numbers"),
              value: _useNumbers,
              onChanged: (val) => setState(() { _useNumbers = val; _generate(); }),
            ),
            SwitchListTile(
              title: const Text("Include Symbols"),
              value: _useSpecial,
              onChanged: (val) => setState(() { _useSpecial = val; _generate(); }),
            ),
            
            const Spacer(),
            ElevatedButton(
              onPressed: _generate,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
              child: const Text("REGENERATE"),
            ),
          ],
        ),
      ),
    );
  }
}