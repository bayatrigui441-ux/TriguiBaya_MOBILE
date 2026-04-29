import 'package:flutter/material.dart';
import 'package:meeting_app/features/provider/meeting_provider.dart';
import 'package:meeting_app/features/home_page/components/active_meeting_card.dart';
import 'package:meeting_app/features/home_page/components/list_tile_meeting.dart';
import 'package:meeting_app/features/add_meeting_page/add-meeting_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF28282E),
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: const Color(0xFF13131A),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Command Center', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 2),
            Text('Explore ISIMS Clubs Events', style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Consumer<MeetingProvider>(
            builder: (context, provider, child) {
              final next = provider.nextMeeting;
              bool isToday = false;
              if (next != null) {
                DateTime now = DateTime.now();
                String todayDate = "${now.day}/${now.month}/${now.year}";
                if (next.date == todayDate) isToday = true;
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text("ISIMS Clubs", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),

                  // 🟢 CLUBS LIST (Dynamic mel Provider)
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.clubs.length,
                      itemBuilder: (context, index) {
                        final club = provider.clubs[index];
                        return GestureDetector(
                          onTap: () {
                            // 👈 On pass l'nom du club à la page AddMeeting
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => AddmeetingPage(clubName: club.name)),
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 15),
                            width: 80,
                            decoration: BoxDecoration(
                              color: const Color(0xFF13131A),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.groups, color: Colors.green, size: 30),
                                const SizedBox(height: 5),
                                Text(club.name, style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 25),
                  (next != null && isToday)
                      ? ActiveMeetingCard(title: next.title, room: next.room, time: next.time)
                      : const Center(child: Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Text("No events happening right now", style: TextStyle(color: Colors.grey)))),

                  const SizedBox(height: 20),
                  Text("Today's Events (${provider.activeTodayMeetings.length})", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),

                  Expanded(
                    child: provider.activeTodayMeetings.isEmpty
                        ? const Center(child: Text("No events scheduled for today", style: TextStyle(color: Colors.grey)))
                        : ListView.builder(
                      itemCount: provider.activeTodayMeetings.length,
                      itemBuilder: (context, index) {
                        final m = provider.activeTodayMeetings[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ListTileMeeting(
                            icon: Icons.access_alarm,
                            title: m.title,
                            subtitle: "Club: ${m.clubName} • ${m.room}", // 👈 Affichage du club
                            isMeeting: true,
                            isCompleted: false,
                            onDelete: () => provider.deleteMeeting(m),
                            meetingTime: m.time,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),

      // ➕ FAB bech tzid Club jdid
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          final controller = TextEditingController();
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: const Color(0xFF28282E),
              title: const Text("New ISIMS Club", style: TextStyle(color: Colors.white)),
              content: TextField(
                controller: controller,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "Enter club name...",
                  hintStyle: TextStyle(color: Colors.grey),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.green)),
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      context.read<MeetingProvider>().addClub(controller.text.toUpperCase());
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Add", style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add_home_work, size: 30, color: Colors.black),
      ),
    );
  }
}