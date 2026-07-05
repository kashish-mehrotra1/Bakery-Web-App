import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:taran_cakers/utils/color_extensions.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  static const String _contactPhone = '918103755444';
  static const String _contactEmail = 'taranscaker@gmail.com';
  static const String _mapsUrl = 'https://maps.app.goo.gl/i58mu38Dnswf7uKm6';

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  bool _sending = false;

  final List<_ContactLink> _links = const [
    _ContactLink(
      title: 'Call',
      value: '+91 81037 55444',
      icon: Icons.phone_rounded,
      action: 'tel:+918103755444',
      color: Color(0xFF8B5E3C),
    ),
    _ContactLink(
      title: 'WhatsApp',
      value: 'Instant bakery concierge',
      icon: Icons.chat_rounded,
      action: 'https://wa.me/918103755444',
      color: Color(0xFF25D366),
    ),
    _ContactLink(
      title: 'Email',
      value: 'taranscaker@gmail.com',
      icon: Icons.mail_rounded,
      action: 'mailto:taranscaker@gmail.com',
      color: Color(0xFFB77A55),
    ),
    _ContactLink(
      title: 'Visit',
      value: 'Parkash Nagar, Dhar',
      icon: Icons.location_on_rounded,
      action: 'https://maps.app.goo.gl/i58mu38Dnswf7uKm6',
      color: Color(0xFFE5A4CB),
    ),
  ];

  final List<_FeatureLine> _features = const [
    _FeatureLine(icon: Icons.workspace_premium_rounded, label: 'Luxury packaging', value: 'Gift-ready presentation'),
    _FeatureLine(icon: Icons.rocket_launch_rounded, label: 'Fast response', value: 'Same-day concierge support'),
    _FeatureLine(icon: Icons.verified_rounded, label: 'Made to order', value: 'Custom cakes and desserts'),
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  String _composeMessage() {
    return [
      'New inquiry from Taran Cakers',
      '',
      'Name: ${_nameCtrl.text.trim()}',
      'Email: ${_emailCtrl.text.trim()}',
      'Message: ${_messageCtrl.text.trim()}',
    ].join('\n');
  }

  Future<void> _launch(Uri uri) async {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _sendViaWhatsApp() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _sending = true);
    try {
      final uri = Uri.parse(
        'https://wa.me/$_contactPhone?text=${Uri.encodeComponent(_composeMessage())}',
      );
      await _launch(uri);
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  Future<void> _sendByEmail() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _sending = true);
    try {
      final uri = Uri(
        scheme: 'mailto',
        path: _contactEmail,
        queryParameters: {
          'subject': 'Taran Cakers inquiry from ${_nameCtrl.text.trim()}',
          'body': _composeMessage(),
        },
      );
      await _launch(uri);
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 1040;

    return Scaffold(
      body: Stack(
        children: [
          const _LuxuryBackdrop(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(isWide ? 40 : 18, 18, isWide ? 40 : 18, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1280),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TopBar(isWide: isWide),
                      const SizedBox(height: 26),
                      _HeroBanner(isWide: isWide),
                      const SizedBox(height: 22),
                      _FeatureRail(features: _features, isWide: isWide),
                      const SizedBox(height: 22),
                      _ResponsiveSection(
                        isWide: isWide,
                        left: _ContactDetailsCard(
                          links: _links,
                          isWide: isWide,
                          onMapTap: () => _launch(Uri.parse(_mapsUrl)),
                        ),
                        right: _ContactFormCard(
                          formKey: _formKey,
                          nameCtrl: _nameCtrl,
                          emailCtrl: _emailCtrl,
                          messageCtrl: _messageCtrl,
                          sending: _sending,
                          onSendWhatsApp: _sendViaWhatsApp,
                          onSendEmail: _sendByEmail,
                        ),
                      ),
                      const SizedBox(height: 22),
                      _StoryStrip(isWide: isWide),
                      const SizedBox(height: 22),
                      _FooterBar(isWide: isWide),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LuxuryBackdrop extends StatelessWidget {
  const _LuxuryBackdrop();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8EFE7), Color(0xFFFFFCFA)],
        ),
      ),
      child: Stack(
        children: const [
          Positioned(top: -70, right: -40, child: _SoftOrb(size: 280, color: Color(0x16E5A4CB))),
          Positioned(bottom: 120, left: -90, child: _SoftOrb(size: 240, color: Color(0x14B77A55))),
          Positioned(top: 220, left: 52, child: _SoftOrb(size: 120, color: Color(0x0ED7B58B))),
        ],
      ),
    );
  }
}

class _SoftOrb extends StatelessWidget {
  const _SoftOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Color(0x1A8B5E3C), blurRadius: 18, offset: Offset(0, 10)),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset('assets/logo.jpeg', fit: BoxFit.cover),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Taran Cakers',
                style: GoogleFonts.playfairDisplay(
                  fontSize: isWide ? 28 : 24,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF2E1C15),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Luxury bakery contact section',
                style: GoogleFonts.inter(
                  fontSize: isWide ? 14 : 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7B6357),
                ),
              ),
            ],
          ),
        ),
        if (isWide)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0x19B77A55)),
            ),
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: Color(0xFFE5A4CB), size: 18),
                const SizedBox(width: 8),
                Text(
                  'Premium concierge',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF5C463C),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWide ? 28 : 18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.68),
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: const Color(0x25E5A4CB)),
        boxShadow: const [
          BoxShadow(color: Color(0x12000000), blurRadius: 32, offset: Offset(0, 16)),
        ],
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 12, child: _HeroCopy()),
                const SizedBox(width: 20),
                Expanded(flex: 10, child: _HeroVisual(isWide: isWide)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _HeroCopy(),
                const SizedBox(height: 18),
                _HeroVisual(isWide: isWide),
              ],
            ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final double headlineSize = width >= 1040 ? 60 : (width >= 720 ? 40 : 28);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HeroBadge(
          text: 'Luxury bakery  •  handcrafted desserts  •  concierge service',
        ),
        const SizedBox(height: 18),
        Text(
          'Let\'s plan your next celebration.',
          style: GoogleFonts.playfairDisplay(
            fontSize: headlineSize,
            height: 1.02,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF2E1C15),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'A refined contact section for custom cakes, gifting, and elegant event orders. Reach out by chat, phone, or email, or send us your request directly through the form.',
          style: GoogleFonts.inter(
            fontSize: 17,
            height: 1.7,
            color: const Color(0xFF6B4F43),
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF8B5E3C),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.chat_bubble_rounded, size: 18),
              label: Text(
                'Start a conversation',
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                side: const BorderSide(color: Color(0xFF8B5E3C)),
                foregroundColor: const Color(0xFF8B5E3C),
              ),
              icon: const Icon(Icons.directions_rounded, size: 18),
              label: Text(
                'View location',
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            _MiniMetric(label: 'Custom cakes', value: '1200+'),
            _MiniMetric(label: 'Happy clients', value: '500+'),
            _MiniMetric(label: 'Cities served', value: '25'),
          ],
        ),
      ],
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F2),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFEAD8CB)),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
          color: const Color(0xFF8B5E3C),
        ),
      ),
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final height = isWide ? 520.0 : (MediaQuery.of(context).size.height * 0.48).clamp(320.0, 520.0);

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFB77A55), Color(0xFF8B5E3C)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x284A2A15), blurRadius: 30, offset: Offset(0, 16)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 18,
            left: 18,
            child: _FloatingTag(label: 'Custom cakes'),
          ),
          Positioned(
            top: 18,
            right: 18,
            child: _FloatingTag(label: 'Made to order'),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 72, 18, 88),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: _MediaTile(
                            imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=1200&q=80',
                            title: 'Signature cake',
                            subtitle: 'Elegant finish for milestone celebrations',
                            tall: true,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 5,
                          child: Column(
                            children: [
                              Expanded(
                                child: _MediaTile(
                                  imageUrl: 'https://images.unsplash.com/photo-1483695028939-5bb13f8648b0?auto=format&fit=crop&w=1200&q=80',
                                  title: 'Cupcake box',
                                  subtitle: 'Gift-ready and color matched',
                                ),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                child: _MediaTile(
                                  imageUrl: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=1200&q=80',
                                  title: 'Dessert spread',
                                  subtitle: 'Luxury table styling',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Elegant presentation, premium ingredients, and doorstep-ready packaging.',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingTag extends StatelessWidget {
  const _FloatingTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MediaTile extends StatelessWidget {
  const _MediaTile({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.tall = false,
  });

  final String imageUrl;
  final String title;
  final String subtitle;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF8B5E3C), Color(0xFFB77A55)],
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.cake_rounded, size: 84, color: Colors.white),
                ),
              );
            },
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withValues(alpha: 0.58)],
              ),
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: tall ? 24 : 20,
                    height: 1.05,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureRail extends StatelessWidget {
  const _FeatureRail({required this.features, required this.isWide});

  final List<_FeatureLine> features;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWide ? 18 : 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.64),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x1FE5A4CB)),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: features
            .map(
              (feature) => _FeatureChip(feature: feature),
            )
            .toList(),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.feature});

  final _FeatureLine feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      constraints: const BoxConstraints(minWidth: 220),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE9DDD4)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF7ECE4),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(feature.icon, color: const Color(0xFF8B5E3C), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature.label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF8D7466),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  feature.value,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2E1C15),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureLine {
  const _FeatureLine({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;
}

class _ContactLink {
  const _ContactLink({
    required this.title,
    required this.value,
    required this.icon,
    required this.action,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final String action;
  final Color color;
}

class _ResponsiveSection extends StatelessWidget {
  const _ResponsiveSection({required this.isWide, required this.left, required this.right});

  final bool isWide;
  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 10, child: left),
          const SizedBox(width: 18),
          Expanded(flex: 11, child: right),
        ],
      );
    }

    return Column(
      children: [
        left,
        const SizedBox(height: 18),
        right,
      ],
    );
  }
}

class _ContactDetailsCard extends StatelessWidget {
  const _ContactDetailsCard({required this.links, required this.isWide, required this.onMapTap});

  final List<_ContactLink> links;
  final bool isWide;
  final VoidCallback onMapTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWide ? 26 : 20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.76),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0x25E5A4CB)),
        boxShadow: const [
          BoxShadow(color: Color(0x12000000), blurRadius: 24, offset: Offset(0, 12)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Reach us directly',
            style: GoogleFonts.playfairDisplay(
              fontSize: isWide ? 34 : 28,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2E1C15),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose your preferred way to connect. We usually respond fastest on WhatsApp.',
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.6,
              color: const Color(0xFF6B4F43),
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: links.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isWide ? 2 : 1,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: isWide ? 1.45 : 2.8,
            ),
            itemBuilder: (context, index) {
              final link = links[index];
              return InkWell(
                onTap: () {
                  if (link.action.startsWith('http')) {
                    launchUrl(Uri.parse(link.action), mode: LaunchMode.externalApplication);
                  } else {
                    launchUrl(Uri.parse(link.action), mode: LaunchMode.externalApplication);
                  }
                },
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFECE1D8)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [link.color.withValues(alpha: 0.96), Color.lerp(link.color, Colors.black, 0.12)!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(color: link.color.withValues(alpha: 0.22), blurRadius: 16, offset: const Offset(0, 8)),
                          ],
                        ),
                        child: Icon(link.icon, color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              link.title,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF4A3A33),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              link.value,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                height: 1.45,
                                color: const Color(0xFF8B7E93),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9F4),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFEBDDD1)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1D8C5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.schedule_rounded, color: Color(0xFF8B5E3C)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Store hours',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF6B4F43),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mon-Fri 8:00 AM - 8:00 PM\nSat-Sun 9:00 AM - 9:00 PM',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          height: 1.5,
                          color: const Color(0xFF2E1C15),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          InkWell(
            onTap: onMapTap,
            borderRadius: BorderRadius.circular(28),
            child: Container(
              height: isWide ? 220 : 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFDF5EF), Color(0xFFF2E6DA)],
                ),
                border: Border.all(color: const Color(0xFFE6D6CA)),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: RadialGradient(
                          center: Alignment.topRight,
                          radius: 1.2,
                          colors: [
                            const Color(0x28E5A4CB),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    top: 18,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.82),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Visit us',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF8B5E3C),
                        ),
                      ),
                    ),
                  ),
                  const Center(
                    child: Icon(Icons.location_on_rounded, color: Color(0xFFE5A4CB), size: 72),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Parkash Nagar, Dhar, Madhya Pradesh 454001, India',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF4A3A33),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactFormCard extends StatelessWidget {
  const _ContactFormCard({
    required this.formKey,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.messageCtrl,
    required this.sending,
    required this.onSendWhatsApp,
    required this.onSendEmail,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController messageCtrl;
  final bool sending;
  final VoidCallback onSendWhatsApp;
  final VoidCallback onSendEmail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0x25B77A55)),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 28, offset: Offset(0, 14)),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send an inquiry',
              style: GoogleFonts.playfairDisplay(
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF2E1C15),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tell us what you are celebrating and we will prepare a custom recommendation.',
              style: GoogleFonts.inter(
                fontSize: 15,
                height: 1.6,
                color: const Color(0xFF6B4F43),
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: nameCtrl,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Please enter your name' : null,
              decoration: _inputDecoration(label: 'Your name'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'Please enter your email';
                final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                if (!emailRegex.hasMatch(value.trim())) return 'Please enter a valid email';
                return null;
              },
              decoration: _inputDecoration(label: 'Email address'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: messageCtrl,
              minLines: 6,
              maxLines: 8,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Please share your request' : null,
              decoration: _inputDecoration(label: 'What would you like to order?'),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: FilledButton(
                      onPressed: sending ? null : onSendWhatsApp,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5E3C),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: sending
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : Text(
                              'WhatsApp',
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: OutlinedButton(
                      onPressed: sending ? null : onSendEmail,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        side: const BorderSide(color: Color(0xFF8B5E3C)),
                        foregroundColor: const Color(0xFF8B5E3C),
                      ),
                      child: Text(
                        'Email',
                        style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9F4),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFE9DDD4)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E7DD),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.flash_on_rounded, color: Color(0xFF8B5E3C)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Fast response for custom cakes, event platters, and luxury gifting orders.',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        height: 1.45,
                        color: const Color(0xFF4A3A33),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({required String label}) {
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.inter(color: const Color(0xFF8D7466)),
      filled: true,
      fillColor: const Color(0xFFFFFBF8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE3D5CA)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE3D5CA)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF8B5E3C), width: 1.4),
      ),
    );
  }
}

class _StoryStrip extends StatelessWidget {
  const _StoryStrip({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWide ? 24 : 20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0x20E5A4CB)),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE5A4CB), Color(0xFFB77A55)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Luxury details matter.',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: isWide ? 26 : 22,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2E1C15),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'From the first message to the final delivery, every touchpoint should feel polished, warm, and premium.',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    height: 1.6,
                    color: const Color(0xFF6B4F43),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterBar extends StatelessWidget {
  const _FooterBar({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 22 : 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.76),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE9DDD4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Taran Cakers • luxury bakery web experience',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: const Color(0xFF6B4F43),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (isWide)
            Text(
              'Built for desktop and mobile browsers',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: const Color(0xFF8D7466),
              ),
            ),
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9DDD4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2E1C15),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6B4F43),
            ),
          ),
        ],
      ),
    );
  }
}
