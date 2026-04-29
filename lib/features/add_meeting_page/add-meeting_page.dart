import 'package:flutter/material.dart';
import 'package:meeting_app/features/add_meeting_page/components/meeting_text_field.dart';
import 'package:meeting_app/features/add_meeting_page/components/pick_date_field.dart';
import 'package:meeting_app/features/add_meeting_page/components/pick_time_field.dart';
import 'package:meeting_app/features/add_meeting_page/components/select_item.dart';
import 'package:meeting_app/features/models/meeting_models.dart';
import 'package:meeting_app/features/provider/meeting_provider.dart';
import 'package:provider/provider.dart';

class AddmeetingPage extends StatefulWidget {
  final String clubName; // 👈 Zidna hedhi houni

  const AddmeetingPage({super.key, required this.clubName}); // 👈 Lezem ykoun 'required'

  @override
  State<AddmeetingPage> createState() => _AddmeetingPageState();
}

class _AddmeetingPageState extends State<AddmeetingPage> {
  final nameController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  String selectedRoom = "Room 101";

  @override
  void dispose() {
    nameController.dispose();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  void _saveMeeting() {
    if (nameController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty ||
        timeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final provider = context.read<MeetingProvider>();

    // 🔍 Nlawjou aal conflit kima l'3ada
    Meeting? conflictingMeeting;
    for (var m in provider.meetings) {
      if (m.room == selectedRoom &&
          m.date == dateController.text &&
          m.time == timeController.text) {
        conflictingMeeting = m;
        break;
      }
    }

    if (conflictingMeeting != null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF28282E),
          title: const Text("Room Unavailable 🚨", style: TextStyle(color: Colors.redAccent)),
          content: Text("Room $selectedRoom is already taken by '${conflictingMeeting!.title}'."),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      // ✅ Taw nsajjlou l'event m3a esm el club li jé mel HomePage
      final newMeeting = Meeting(
        title: nameController.text.trim(),
        room: selectedRoom,
        date: dateController.text,
        time: timeController.text,
        clubName: widget.clubName, // 👈 Nesta3mlou 'widget.clubName'
      );
      provider.addMeeting(newMeeting);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFF28282E),
        appBar: AppBar(
          automaticallyImplyLeading: true, // 👈 Nkhalliw l'fleche mta3 Back
          iconTheme: const IconThemeData(color: Colors.white),
          toolbarHeight: 90,
          backgroundColor: const Color(0xFF13131A),
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
          ),
          centerTitle: true,
          title: Column(
            children: [
              Text(
                "Add for ${widget.clubName}", // 👈 Nwarihouh esm l'club fou9
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
              ),
              const Divider(color: Colors.white24),
            ],
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MeetingTextField(label: "Event Name", controller: nameController),
              const SizedBox(height: 15),
              SelectItem(
                selectedRoom: selectedRoom,
                onChanged: (String? p1) => setState(() => selectedRoom = p1!),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: PickDateField(dateController: dateController)),
                  const SizedBox(width: 15),
                  Expanded(child: PickTimeField(timeController: timeController)),
                ],
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _saveMeeting,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4ADE80),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text("SAVE EVENT", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}