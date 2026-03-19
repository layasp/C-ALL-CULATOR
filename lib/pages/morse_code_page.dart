import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../logic/utility_logic.dart';
import '../uicomponents/copy_button.dart';

class MorseCodePage extends StatefulWidget {
  const MorseCodePage({super.key});

  @override
  State<MorseCodePage> createState() => _MorseCodePageState();
}

class _MorseCodePageState extends State<MorseCodePage> {
  final _inputController = TextEditingController();
  String _output = "";

  void _updateMorse(String text) {
    setState(() {
      _output = UtilityLogic.convertToMorse(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-ode-culator")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _inputController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Enter Text",
                hintText: "Type something to translate...",
                border: OutlineInputBorder(),
              ),
              onChanged: _updateMorse,
            ),
            const SizedBox(height: 30),
            const Text(
              "Morse Code Output:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              constraints: const BoxConstraints(minHeight: 100),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SelectableText(
                _output.isEmpty ? "" : _output,
                style: const TextStyle(
                  fontSize: 24,
                  letterSpacing: 2,
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 20),
            CAllCopyButton(textToCopy: _output, label: "Copy Morse"),
          ],
        ),
      ),
    );
  }
}
