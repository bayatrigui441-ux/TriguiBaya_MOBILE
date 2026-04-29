import 'package:flutter/material.dart';
import 'package:meeting_app/features/add_meeting_page/components/meeting_text_field.dart';

class PickDateField extends StatefulWidget {
  final TextEditingController dateController;
  const PickDateField({super.key, required this.dateController});

  @override
  State<PickDateField> createState() => _PickDateFieldState();
}

class _PickDateFieldState extends State<PickDateField> {
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        widget.dateController.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pickDate,
      child: AbsorbPointer(
        child: MeetingTextField(
          label: "Date",

          suffixIcon: const Icon(
            Icons.calendar_month,
            color: Color(0xFF6B7280),
          ),

          controller: widget.dateController,
        ),
      ),
    );
  }
}
