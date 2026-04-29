import 'package:flutter/material.dart';
import 'package:meeting_app/features/home_page/components/list_tile_meeting.dart';
import 'package:meeting_app/features/provider/meeting_provider.dart';
import 'package:provider/provider.dart';

class Historique extends StatelessWidget {
  const Historique({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MeetingProvider>(
      builder: (context, provider, child) {
        final history = provider.historyMeetings;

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
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "  History",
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
          body: history.isEmpty
              ? const Center(
                  child: Text(
                    "No past events ",
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: history.length,
                  itemBuilder: (context, index) {
                    final m = history[index];

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTileMeeting(
                        icon: Icons.check_circle,
                        title: m.title,
                        subtitle: "${m.room} • ${m.date} • ${m.time}",
                        isMeeting: false,
                        isCompleted: true,
                        onDelete: () {
                          provider.deleteMeeting(m);
                        },
                        meetingTime: '',
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
