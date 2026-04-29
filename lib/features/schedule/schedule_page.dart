import 'package:flutter/material.dart';
import 'package:meeting_app/features/home_page/components/list_tile_meeting.dart';
import 'package:meeting_app/features/provider/meeting_provider.dart';
import 'package:provider/provider.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF28282E),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 90,
        backgroundColor: const Color(0xFF13131A),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        centerTitle: true,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "  Schedule", // ✅ fixed typo "Scheduel"
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            Divider(),
          ],
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Consumer<MeetingProvider>(
            builder: (context, provider, child) {
              final meetings = provider.notTodayMeetings;
              return meetings.isEmpty
                  ? const Center(
                      child: Text(
                        "No upcoming events",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: meetings.length,
                      itemBuilder: (context, index) {
                        final m = meetings[index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTileMeeting(
                            icon: Icons.access_alarm,
                            title: m.title,
                            subtitle: "${m.room} • ${m.date}", // ✅ added date
                            isMeeting: false,
                            isCompleted: false,
                            meetingTime: m.time,
                            onDelete: () {
                              provider.deleteMeeting(m); // ✅ wired up delete
                            },
                          ),
                        );
                      },
                    );
            },
          ),
        ),
      ),
    );
  }
}
