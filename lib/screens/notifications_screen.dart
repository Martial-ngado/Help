import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      _NotifData(
        icon: Icons.person_search_rounded,
        color: const Color(0xFFE8472A),
        title: 'New missing person alert nearby',
        body: 'A new alert has been posted in your area - Yopougon district',
        time: '5 min ago',
        isUnread: true,
      ),
      _NotifData(
        icon: Icons.check_circle_rounded,
        color: const Color(0xFF16A34A),
        title: 'Case Resolved!',
        body: 'Emmanuel Kouassi has been found safe and reunited with family.',
        time: '2 hrs ago',
        isUnread: true,
      ),
      _NotifData(
        icon: Icons.comment_rounded,
        color: const Color(0xFF2563EB),
        title: 'New update on a post you follow',
        body: 'A community member shared new information about Fatou Diallo.',
        time: '4 hrs ago',
        isUnread: false,
      ),
      _NotifData(
        icon: Icons.volunteer_activism_rounded,
        color: const Color(0xFF2563EB),
        title: 'Help needed in Cocody',
        body: 'A family displaced by fire urgently needs shelter and food.',
        time: 'Yesterday',
        isUnread: false,
      ),
      _NotifData(
        icon: Icons.verified_rounded,
        color: const Color(0xFF16A34A),
        title: 'Your post has been verified',
        body: 'Our team has verified your recent post. It is now shown with a verified badge.',
        time: '2 days ago',
        isUnread: false,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        title: Text('Alerts & Updates',
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Mark all read',
                style: GoogleFonts.outfit(
                    color: const Color(0xFFE8472A), fontSize: 13)),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final n = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: n.isUnread ? Colors.white : Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: n.isUnread
                  ? Border.all(
                      color: n.color.withOpacity(0.2), width: 1)
                  : null,
              boxShadow: n.isUnread
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ]
                  : null,
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: Stack(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: n.color.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(n.icon, color: n.color, size: 22),
                  ),
                  if (n.isUnread)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: n.color,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
              title: Text(
                n.title,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight:
                      n.isUnread ? FontWeight.w700 : FontWeight.w500,
                  color: const Color(0xFF1A1A2E),
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    n.body,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    n.time,
                    style: GoogleFonts.outfit(
                        fontSize: 11, color: Colors.grey.shade400),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NotifData {
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final String time;
  final bool isUnread;

  _NotifData({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    required this.time,
    required this.isUnread,
  });
}
