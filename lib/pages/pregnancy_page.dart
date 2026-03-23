import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../logic/health_logic.dart';

class PregnancyPage extends StatefulWidget {
  const PregnancyPage({super.key});

  @override
  State<PregnancyPage> createState() => _PregnancyPageState();
}

class _PregnancyPageState extends State<PregnancyPage> {
  DateTime? _selectedDueDate;
  List<PregnancyMilestone> _timeline = [];
  int _currentWeek = 0;

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 200)),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 300)),
    );

    if (picked != null) {
      setState(() {
        _selectedDueDate = picked;
        _timeline = PregnancyLogic.getTimeline(picked);
        _currentWeek = PregnancyLogic.getCurrentWeek(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-radle-culator")),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _selectedDueDate == null
                ? const Center(child: Text("Select your due date to see the timeline"))
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _timeline.length,
                    itemBuilder: (context, index) => _buildTimelineTile(_timeline[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: Colors.pink.withOpacity(0.05),
      child: Column(
        children: [
          ElevatedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_month),
            label: Text(_selectedDueDate == null ? "Select Due Date" : "Change Due Date"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.pink.shade100, foregroundColor: Colors.pink.shade900),
          ),
          if (_selectedDueDate != null) ...[
            const SizedBox(height: 20),
            Text("You are in Week", style: TextStyle(color: Colors.pink.shade300)),
            Text("$_currentWeek", style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.pink)),
          ]
        ],
      ),
    );
  }

  Widget _buildTimelineTile(PregnancyMilestone milestone) {
    bool isPast = milestone.date.isBefore(DateTime.now());
    bool isNext = !isPast && milestone.week > _currentWeek;

    return Row(
      children: [
        Column(
          children: [
            Container(width: 2, height: 30, color: isPast ? Colors.pink : Colors.grey.shade300),
            Icon(
              isPast ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isPast ? Colors.pink : Colors.grey,
            ),
            Container(width: 2, height: 30, color: isPast ? Colors.pink : Colors.grey.shade300),
          ],
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Card(
            elevation: isPast ? 0 : 2,
            color: isPast ? Colors.transparent : Colors.white,
            child: ListTile(
              title: Text(milestone.label, style: TextStyle(fontWeight: isPast ? FontWeight.normal : FontWeight.bold)),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(milestone.date)),
              trailing: Text("Week ${milestone.week}", style: const TextStyle(color: Colors.pink)),
            ),
          ),
        ),
      ],
    );
  }
}