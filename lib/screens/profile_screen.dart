import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        title: Text('My Profile',
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 16),
            _buildStats(context),
            const SizedBox(height: 16),
            _buildMenu(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFE8472A),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE8472A).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                'Y',
                style: GoogleFonts.outfit(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Community Member',
                  style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A1A2E)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Abidjan, Côte d\'Ivoire',
                  style: GoogleFonts.outfit(
                      fontSize: 13, color: Colors.grey.shade500),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.verified_rounded,
                        size: 14, color: Color(0xFF16A34A)),
                    const SizedBox(width: 4),
                    Text(
                      'Verified Member',
                      style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: const Color(0xFF16A34A),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Color(0xFF1A1A2E)),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    final state = context.watch<AppState>();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _StatCol(value: '3', label: 'My Posts'),
          _Divider(),
          _StatCol(value: '${state.missingCount + state.assistanceCount}', label: 'Active Alerts'),
          _Divider(),
          _StatCol(value: '${state.resolvedCount}', label: 'Resolved'),
        ],
      ),
    );
  }

  Widget _buildMenu() {
    final items = [
      _MenuItem(Icons.article_rounded, 'My Posts', 'View all your posts'),
      _MenuItem(Icons.bookmark_rounded, 'Saved Alerts', 'Bookmarked cases'),
      _MenuItem(Icons.share_rounded, 'Shared Posts', 'Posts you\'ve shared'),
      _MenuItem(Icons.notifications_rounded, 'Notification Settings', 'Manage alerts'),
      _MenuItem(Icons.security_rounded, 'Privacy & Safety', 'Control your data'),
      _MenuItem(Icons.help_outline_rounded, 'Help & Support', 'Get assistance'),
      _MenuItem(Icons.info_outline_rounded, 'About FindMe', 'Version 1.0.0'),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          return Column(
            children: [
              ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8472A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: const Color(0xFFE8472A), size: 20),
                ),
                title: Text(
                  item.title,
                  style: GoogleFonts.outfit(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: GoogleFonts.outfit(
                      fontSize: 12, color: Colors.grey.shade500),
                ),
                trailing: const Icon(Icons.chevron_right_rounded,
                    color: Colors.grey),
                onTap: () {},
              ),
              if (i < items.length - 1)
                Divider(
                    height: 1,
                    color: Colors.grey.shade100,
                    indent: 70,
                    endIndent: 16),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  _MenuItem(this.icon, this.title, this.subtitle);
}

class _StatCol extends StatelessWidget {
  final String value;
  final String label;
  const _StatCol({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1A1A2E))),
          Text(label,
              style: GoogleFonts.outfit(
                  fontSize: 12, color: Colors.grey.shade500)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 40, color: Colors.grey.shade200);
}
