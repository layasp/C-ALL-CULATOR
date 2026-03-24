import 'package:flutter/material.dart';

// --- DATA MODEL ---
class RoomArea {
  final String name;
  final TextEditingController lengthController;
  final TextEditingController widthController;
  final VoidCallback onUpdate;

  // Helper getters to parse the text values into numbers
  double get length => double.tryParse(lengthController.text) ?? 0.0;
  double get width => double.tryParse(widthController.text) ?? 0.0;
  double get area => length * width;

  RoomArea({required this.name, required this.onUpdate})
      : lengthController = TextEditingController(),
        widthController = TextEditingController() {
    // Every time the text changes, tell the "Manager" to refresh the total
    lengthController.addListener(onUpdate);
    widthController.addListener(onUpdate);
  }

  void dispose() {
    lengthController.dispose();
    widthController.dispose();
  }
}

// --- LOGIC MANAGER (State Management) ---
class RoomManager extends ChangeNotifier {
  final List<RoomArea> _rooms = [];
  int _nextRoomId = 1; // Persistent counter for unique names

  List<RoomArea> get rooms => _rooms;

  RoomManager() {
    addRoom(); // Start with one room
  }

  void addRoom() {
    _rooms.add(RoomArea(
      name: "Room $_nextRoomId",
      onUpdate: notifyListeners, // Refresh UI when typing
    ));
    _nextRoomId++; // Always increment, never look back
    notifyListeners();
  }

  void removeRoom(int index) {
    _rooms[index].dispose();
    _rooms.removeAt(index);
    notifyListeners();
  }

  double get totalSqFt {
    return _rooms.fold(0, (sum, room) => sum + room.area);
  }

  @override
  void dispose() {
    for (var room in _rooms) {
      room.dispose();
    }
    super.dispose();
  }
}

// --- UI PAGE ---
class SquareFeetPage extends StatefulWidget {
  const SquareFeetPage({super.key});

  @override
  State<SquareFeetPage> createState() => _SquareFeetPageState();
}

class _SquareFeetPageState extends State<SquareFeetPage> {
  late final RoomManager _manager;

  @override
  void initState() {
    super.initState();
    _manager = RoomManager();
    // Rebuild this widget whenever the manager says something changed
    _manager.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _manager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Square Feet Calculator"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _manager.rooms.length,
              // ValueKey ensures the text stays with the right room after deletion
              itemBuilder: (context, index) => _buildRoomCard(_manager.rooms[index], index),
            ),
          ),
          _buildTotalFooter(_manager.totalSqFt),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _manager.addRoom,
        label: const Text("Add Room"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.teal,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildRoomCard(RoomArea room, int index) {
    return Card(
      key: ValueKey(room), // CRITICAL: Link widget to the specific room object
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  room.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
                ),
                if (_manager.rooms.length > 1)
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () => _manager.removeRoom(index),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: room.lengthController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: "Length (ft)",
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: room.widthController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: "Width (ft)",
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalFooter(double total) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Total Area:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${total.toStringAsFixed(2)} sq ft",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
              ),
              Text(
                "(${(total / 10.764).toStringAsFixed(2)} m²)",
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}