import 'package:flutter/material.dart';
import 'package:meeting_app/features/add_meeting_page/components/meeting_text_field.dart';

class PickTimeField extends StatefulWidget {
  final TextEditingController timeController;
  const PickTimeField({super.key, required this.timeController});

  @override
  State<PickTimeField> createState() => _PickTimeFieldState();
}

class _PickTimeFieldState extends State<PickTimeField> {
  // ⏰ اختيار الوقت
  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        widget.timeController.text =
            "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pickTime,
      child: AbsorbPointer(
        child: MeetingTextField(
          label: "Time",
          suffixIcon: const Icon(Icons.access_time, color: Color(0xFF6B7280)),

          controller: widget.timeController,
        ),
      ),
    );
  }
}
