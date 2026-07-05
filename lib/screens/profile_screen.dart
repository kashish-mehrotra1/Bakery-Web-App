import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taran_cakers/utils/color_extensions.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final stats = const [
      _ProfileStat(label: 'Orders', value: '18'),
      _ProfileStat(label: 'Favorites', value: '7'),
      _ProfileStat(label: 'Membership', value: 'Gold'),
    ];

    return Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.38,
            child: Image.asset(
              'assets/bg.png',
              fit: BoxFit.cover,
              filterQuality: FilterQuality.low,
            ),
          ),
        ),
        Positioned.fill(
          child: Container(color: const Color(0x78FFF8F0)),
        ),
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile', style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('Your membership dashboard, saved desserts, and order profile.', style: GoogleFonts.inter(color: const Color(0xFF6B4F43))),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 34, backgroundColor: Color(0xFFE5A4CB), child: Icon(Icons.person, color: Colors.white, size: 36)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Kashish Customer', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text('gold.member@tarancakers.com', style: GoogleFonts.inter(color: const Color(0xFF8B7E93))),
                        ],
                      ),
                    ),
                    FilledButton(
                      onPressed: () => onNavigate(1),
                      child: const Text('Order Again'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: stats
                    .map(
                      (stat) => Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.72),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Column(
                            children: [
                              Text(stat.value, style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Text(stat.label, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B4F43))),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBF8),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Settings', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    const _SettingRow(icon: Icons.notifications_none, title: 'Notifications', subtitle: 'Order updates and new dessert drops'),
                    const SizedBox(height: 10),
                    const _SettingRow(icon: Icons.favorite_border, title: 'Wishlist', subtitle: 'Saved cakes and treats'),
                    const SizedBox(height: 10),
                    const _SettingRow(icon: Icons.language, title: 'Theme', subtitle: 'Pastel Dream mode'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileStat {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundColor: const Color(0xFFE5A4CB).withValues(alpha: 0.14), child: Icon(icon, color: const Color(0xFFE5A4CB))),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B4F43))),
            ],
          ),
        ),
      ],
    );
  }
}
