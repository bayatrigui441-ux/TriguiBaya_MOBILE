class Club {
  final String name;
  Club({required this.name});
}

class Meeting {
  final String title;
  final String room;
  final String date;
  final String time;
  final String clubName; // 👈 Zidna hedhi bech na3rfou l'event mta3 ama club

  Meeting({
    required this.title,
    required this.room,
    required this.date,
    required this.time,
    required this.clubName, // 👈 lezem ykoun houni
  });
}