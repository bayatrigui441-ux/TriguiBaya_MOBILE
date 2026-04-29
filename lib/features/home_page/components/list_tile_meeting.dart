import 'package:flutter/material.dart';

class ListTileMeeting extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isMeeting;
  final bool isCompleted;
  final String meetingTime;
  final void Function()? onDelete;

  const ListTileMeeting({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onDelete,
    required this.isMeeting,
    required this.isCompleted,
    required this.meetingTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 235, 161, 13),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white), // Zedtha bida bech tban mli7
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF8A8A9A), fontSize: 12),
        ),

        // Houni badelna bech yetla3 l'wa9t w l'bouton bjanb ba3dh'hom
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. L'blassa mtaa l'wa9t wela "terminé"
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 53, 48, 110),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: isCompleted
                    ? const Text(
                  "terminé",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                )
                    : Text(
                  meetingTime.isNotEmpty ? meetingTime : "N/A", // bech ma todkhelch ba3dha ken l'wa9t feragh
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8), // Espace sghir binet'hom

            // 2. L'bouton mtaa l'fassakh
            GestureDetector(
              onTap: onDelete,
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color: const Color(0xFFDC2626).withOpacity(0.2), // Loun a7mer kachef chwaya
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.delete_outline, // tnajem tbadalha Icons.remove ken theb
                  color: Color(0xFFDC2626),
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}