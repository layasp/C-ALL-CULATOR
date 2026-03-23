import 'package:flutter/material.dart';
import '../logic/geometry_logic.dart';

class SquareFeetPage extends StatefulWidget {
  const SquareFeetPage({super.key});

  @override
  State<SquareFeetPage> createState() => _SquareFeetPageState();
}

class _SquareFeetPageState extends State<SquareFeetPage> {
  final List<RoomArea> _rooms = [RoomArea(name: "Room 1")];
  double _totalSqFt = 0.0;

  void _calculateTotal() {
    double total = 0;
    for (var room in _rooms) {
      total += GeometryLogic.calculateSquareFeet(room.length, room.width);
    }
    setState(() => _totalSqFt = total);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("C-pace-culator")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _rooms.length,
              itemBuilder: (context, index) => _buildRoomCard(index),
            ),
          ),
          _buildTotalFooter(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(
            () => _rooms.add(RoomArea(name: "Room ${_rooms.length + 1}")),
          );
        },
        label: const Text("Add Room"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.teal,
        extendedPadding: const EdgeInsets.all(16),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked
    );
  }

  Widget _buildRoomCard(int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _rooms[index].name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                if (_rooms.length > 1)
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                    ),
                    onPressed: () {
                      setState(() => _rooms.removeAt(index));
                      _calculateTotal();
                    },
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Length (ft)",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      _rooms[index].length = double.tryParse(val) ?? 0;
                      _calculateTotal();
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Width (ft)",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      _rooms[index].width = double.tryParse(val) ?? 0;
                      _calculateTotal();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalFooter() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Total Project Area:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${_totalSqFt.toStringAsFixed(2)} sq ft",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                Text(
                  "(${(_totalSqFt / 10.764).toStringAsFixed(2)} sq meters)",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RoomArea {
  String name;
  double length;
  double width;
  RoomArea({required this.name, this.length = 0, this.width = 0});
}
