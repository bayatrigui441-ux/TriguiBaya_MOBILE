import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SelectItem extends StatefulWidget {
  String selectedRoom;
  void Function(String?)? onChanged;
  SelectItem({super.key, required this.selectedRoom, required this.onChanged});

  @override
  State<SelectItem> createState() => _SelectItemState();
}

class _SelectItemState extends State<SelectItem> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: widget.selectedRoom,
      dropdownColor: const Color(0xFF1A1A2A),
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF1A1A2A),
        labelText: "Select Room",
        labelStyle: const TextStyle(color: Colors.white70),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items:
          ["Room 101", "Room 102", "Room 103", "Amphi", "Room 104", "Room 106"]
              .map((room) => DropdownMenuItem(value: room, child: Text(room)))
              .toList(),
      onChanged: widget.onChanged,
    );
  }
}
