import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lottie/lottie.dart';
import 'package:taran_cakers/widgets/network_image_with_placeholder.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> with TickerProviderStateMixin {
  int _points = 420;
  String _level = 'Sweet Beginner';
  late final AnimationController _animController; // shimmer
  late final AnimationController _confettiController; // one-shot confetti
  late final AnimationController _lottieController; // controls one-shot lottie confetti
  bool _showConfettiLottie = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
    _confettiController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..addListener(() => setState(() {}));
    _lottieController = AnimationController(vsync: this);
    _lottieController.addStatusListener((s) {
      if (s == AnimationStatus.completed) setState(() => _showConfettiLottie = false);
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _confettiController.dispose();
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final achievements = [
      _RedeemableAchievement(title: 'Daily Spin Wheel', subtitle: 'Claim a pastry reward every day', cost: 50),
      _RedeemableAchievement(title: 'Mystery Box', subtitle: 'Unlock surprise desserts', cost: 350),
      _RedeemableAchievement(title: 'Chef Tasting', subtitle: 'Reserve a VIP tasting experience', cost: 800),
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
              Text('Rewards', style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('A gamified return experience with points, levels, and premium dessert perks.', style: GoogleFonts.inter(color: const Color(0xFF6B4F43))),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFCE7F3), Color(0xFFF3E8FF)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Level: $_level', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          Text('Points: $_points', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => _spinWheel(),
                            child: const Text('Spin the Daily Wheel'),
                          ),
                          const SizedBox(height: 6),
                          TextButton.icon(
                            onPressed: _openWhatsAppConcierge,
                            icon: const Icon(Icons.message, color: Color(0xFF25D366)),
                            label: const Text('Concierge'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Progress ring + avatar + shimmer + sparkles/confetti overlay
                    SizedBox(
                      width: 96,
                      height: 96,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // progress ring
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: _progressPercent()),
                            duration: const Duration(milliseconds: 600),
                            builder: (context, value, child) {
                              return CircularProgressIndicator(
                                value: value,
                                strokeWidth: 6,
                                color: const Color(0xFFE5A4CB),
                                backgroundColor: Colors.white.withOpacity(0.6),
                              );
                            },
                          ),
                          const CircleAvatar(
                            radius: 36,
                            backgroundColor: Color(0xFFE5A4CB),
                            child: Icon(Icons.card_giftcard, color: Colors.white, size: 36),
                          ),
                          // shimmer overlay
                          IgnorePointer(
                            child: AnimatedBuilder(
                              animation: _animController,
                              builder: (context, child) {
                                final t = _animController.value;
                                final shimmerX = (sin(t * pi * 2) + 1) / 2;
                                return Opacity(
                                  opacity: 0.35 * (0.5 + 0.5 * shimmerX),
                                  child: Transform.rotate(
                                    angle: 0.15 * sin(t * pi * 2),
                                    child: Container(
                                      width: 72,
                                      height: 72,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [Colors.white.withOpacity(0.0), Colors.white.withOpacity(0.14), Colors.white.withOpacity(0.0)],
                                          begin: Alignment(-1 + 2 * shimmerX, -1),
                                          end: Alignment(1 - 2 * shimmerX, 1),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          // simple confetti/sparkles layer
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: _ConfettiPainter(progress: _confettiController.value),
                              ),
                            ),
                          ),
                          // Fairy shimmer layer (soft 3D-like glowing orbs)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: FairyLayer(controller: _animController),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: achievements.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3.2,
                ),
                itemBuilder: (context, index) {
                  final achievement = achievements[index];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 4))],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(backgroundColor: const Color(0xFFE5A4CB), child: const Icon(Icons.card_giftcard, color: Colors.white)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(achievement.title, style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.w700)),
                              Text(achievement.subtitle, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B4F43))),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('${achievement.cost} pts', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 6),
                            ElevatedButton(
                              onPressed: _points >= achievement.cost ? () => _redeem(achievement) : null,
                              child: Text(_points >= achievement.cost ? 'Redeem' : 'Locked'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        // Lottie overlays: fairy shimmer (looping) behind content + confetti one-shot centered
        Positioned.fill(
          child: IgnorePointer(
            child: Align(
              alignment: Alignment.topRight,
              child: Opacity(
                opacity: 0.18,
                child: SizedBox(
                  width: 180,
                  height: 180,
                  child: Lottie.network(
                    'https://assets2.lottiefiles.com/packages/lf20_vfbn2m.json',
                    repeat: true,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_showConfettiLottie)
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: Lottie.network(
                    'https://assets8.lottiefiles.com/packages/lf20_p8bfn5to.json',
                    controller: _lottieController,
                    onLoaded: (composition) {
                      _lottieController.duration = composition.duration;
                      _lottieController.forward(from: 0.0);
                    },
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Achievement {
  const _Achievement({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}

class _RedeemableAchievement {
  const _RedeemableAchievement({required this.title, required this.subtitle, required this.cost});

  final String title;
  final String subtitle;
  final int cost;
}

double _clamp01(double v) => v.isNaN ? 0.0 : (v.clamp(0.0, 1.0) as double);

extension on _RewardsScreenState {
  double _progressPercent() {
    // tiers: Sweet Beginner [0..499], Cake Collector [500..599], Dessert Royalty [600..999]
    final p = _points;
    if (p < 500) return _clamp01(p / 500.0);
    if (p < 600) return _clamp01((p - 500) / 100.0);
    return _clamp01((p - 600) / 400.0);
  }

  void _playLevelUp() {
    _confettiController.forward(from: 0.0);
    _playLottieConfetti();
  }

  void _spinWheel() {
    // Show modal spin wheel and await prize
    final prizes = [10, 20, 50, 100, 5, 15, 30, 75];
    showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: SpinWheel(prizes: prizes),
      ),
    ).then((selected) {
      if (selected == null) return;
      final oldLevel = _level;
      setState(() {
        _points += selected;
        _level = _points > 600 ? 'Dessert Royalty' : _points > 500 ? 'Cake Collector' : 'Sweet Beginner';
      });
      _confettiController.forward(from: 0.0);
      if (oldLevel != _level) {
        _playLevelUp();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Level up! Welcome $_level')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('You won $selected pts!')));
      }
    });
  }

  void _redeem(_RedeemableAchievement achievement) {
    if (_points < achievement.cost) return;
    setState(() {
      _points -= achievement.cost;
    });
    _confettiController.forward(from: 0.0);
    _playLottieConfetti();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Redeemed ${achievement.title}!')));
    if (achievement.title == 'Chef Tasting') {
      // open reservation dialog with QR voucher
      Future.microtask(() => _showReservationDialog());
    }
  }
}

extension on _RewardsScreenState {
  void _playLottieConfetti() {
    setState(() => _showConfettiLottie = true);
    _lottieController.forward(from: 0.0);
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({required this.progress});

  final double progress; // 0..1

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final rnd = Random(1234);
    final colors = [Colors.pink.shade300, Colors.amber.shade300, Colors.purple.shade300, Colors.cyan.shade200];
    final count = 10;
    final paint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < count; i++) {
      final angle = (i / count) * pi * 2 + progress * pi;
      final distance = size.width * 0.5 * Curves.easeOut.transform(progress);
      final pos = Offset(center.dx + cos(angle) * distance, center.dy + sin(angle) * distance * 0.6);
      paint.color = colors[rnd.nextInt(colors.length)].withOpacity(1.0 - progress);
      final radius = 2.0 + rnd.nextDouble() * 3.5 * (1.0 - progress);
      canvas.drawCircle(pos, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) => oldDelegate.progress != progress;
}

class SpinWheel extends StatefulWidget {
  const SpinWheel({super.key, required this.prizes});

  final List<int> prizes;

  @override
  State<SpinWheel> createState() => _SpinWheelState();
}

class _SpinWheelState extends State<SpinWheel> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late Animation<double> _rotation;
  bool _spinning = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 3600));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _startSpin() {
    if (_spinning) return;
    _spinning = true;
    final count = widget.prizes.length;
    final targetIndex = Random().nextInt(count);
    final rotations = 6 + Random().nextInt(3); // 6..8 rotations
    final sector = 2 * pi / count;
    final endAngle = rotations * 2 * pi + (targetIndex * sector) + sector / 2;
    _rotation = Tween<double>(begin: 0, end: endAngle).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward(from: 0).whenComplete(() {
      // return prize
      Navigator.of(context).pop(widget.prizes[targetIndex]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.7;
    final count = widget.prizes.length;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Text('Spin the Wheel', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          SizedBox(
            width: size,
            height: size,
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (context, child) {
                final angle = _rotation.value;
                return Transform.rotate(
                  angle: angle,
                  child: CustomPaint(
                    painter: _WheelPainter(prizes: widget.prizes),
                    size: Size(size, size),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _startSpin,
            child: const Text('SPIN'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  _WheelPainter({required this.prizes});

  final List<int> prizes;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final paint = Paint()..style = PaintingStyle.fill;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final count = prizes.length;
    final sector = 2 * pi / count;
    final colors = [Colors.pink.shade200, Colors.purple.shade200, Colors.amber.shade200, Colors.cyan.shade100];
    for (var i = 0; i < count; i++) {
      final start = i * sector;
      paint.color = colors[i % colors.length];
      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..arcTo(Rect.fromCircle(center: center, radius: radius), start, sector, false)
        ..close();
      canvas.drawPath(path, paint);
      // draw text
      final mid = start + sector / 2;
      final text = TextSpan(text: '${prizes[i]} pts', style: TextStyle(color: Colors.brown.shade800, fontSize: 12, fontFamily: GoogleFonts.inter().fontFamily));
      textPainter.text = text;
      textPainter.layout();
      final tp = Offset(center.dx + cos(mid) * radius * 0.6 - textPainter.width / 2, center.dy + sin(mid) * radius * 0.6 - textPainter.height / 2);
      textPainter.paint(canvas, tp);
    }
    // center circle
    canvas.drawCircle(center, radius * 0.18, Paint()..color = Colors.white);
    // pointer
    final pointer = Path()..moveTo(center.dx + radius + 6, center.dy)..lineTo(center.dx + radius - 12, center.dy - 10)..lineTo(center.dx + radius - 12, center.dy + 10)..close();
    canvas.drawPath(pointer, Paint()..color = Colors.redAccent);
  }

  @override
  bool shouldRepaint(covariant _WheelPainter oldDelegate) => false;
}

// Fairy shimmer layer - soft glowing orbs that move slowly
class FairyLayer extends StatefulWidget {
  const FairyLayer({super.key, required this.controller});

  final AnimationController controller;

  @override
  State<FairyLayer> createState() => _FairyLayerState();
}

class _FairyLayerState extends State<FairyLayer> {
  final _orbs = List.generate(6, (i) => _Orb.random());

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _FairyPainter(orbs: _orbs, t: widget.controller.value),
        );
      },
    );
  }
}

class _Orb {
  _Orb(this.cx, this.cy, this.radius, this.speed, this.color);
  factory _Orb.random() {
    final rnd = Random();
    return _Orb(rnd.nextDouble() * 2 - 1, rnd.nextDouble() * 2 - 1, 4 + rnd.nextDouble() * 8, 0.2 + rnd.nextDouble() * 0.8, Colors.primaries[rnd.nextInt(Colors.primaries.length)].withOpacity(0.6));
  }
  final double cx, cy, radius, speed;
  final Color color;
}

class _FairyPainter extends CustomPainter {
  _FairyPainter({required this.orbs, required this.t});
  final List<_Orb> orbs;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (var orb in orbs) {
      final angle = t * 2 * pi * orb.speed;
      final x = center.dx + orb.cx * size.width * 0.25 * (0.8 + 0.2 * sin(angle));
      final y = center.dy + orb.cy * size.height * 0.25 * (0.8 + 0.2 * cos(angle));
      final paint = Paint()..shader = RadialGradient(colors: [orb.color.withOpacity(0.0), orb.color.withOpacity(0.9)]).createShader(Rect.fromCircle(center: Offset(x, y), radius: orb.radius * 3));
      canvas.drawCircle(Offset(x, y), orb.radius + 2 * sin(angle * 0.5).abs(), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _FairyPainter oldDelegate) => oldDelegate.t != t;
}

extension on _RewardsScreenState {
  void _openWhatsAppConcierge() async {
    final phone = '918103755444';
    final text = Uri.encodeComponent('Hi Taran Cakers, I need help with a bespoke order.');
    final url = Uri.parse('https://wa.me/$phone?text=$text');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open WhatsApp')));
    }
  }

  void _showReservationDialog() {
    final nameCtl = TextEditingController();
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            title: const Text('Chef\'s Table Reservation'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nameCtl, decoration: const InputDecoration(labelText: 'Your name')),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final d = await showDatePicker(context: context, initialDate: DateTime.now().add(const Duration(days: 2)), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                            if (d != null) setState(() => selectedDate = d);
                          },
                          child: Text(selectedDate == null ? 'Pick date' : selectedDate!.toLocal().toString().split(' ')[0]),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final t = await showTimePicker(context: context, initialTime: TimeOfDay(hour: 18, minute: 0));
                            if (t != null) setState(() => selectedTime = t);
                          },
                          child: Text(selectedTime == null ? 'Pick time' : selectedTime!.format(context)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
              FilledButton(
                onPressed: (nameCtl.text.isEmpty || selectedDate == null || selectedTime == null)
                    ? null
                    : () {
                        final voucherData = 'ChefTable:${nameCtl.text}|${selectedDate!.toIso8601String()} ${selectedTime!.format(context)}|points:${_points}';
                        Navigator.of(context).pop();
                        showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Reservation Confirmed'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text('Show this QR at the bakery for entry'),
                                const SizedBox(height: 12),
                                NetworkImageWithPlaceholder(
                                  'https://api.qrserver.com/v1/create-qr-code/?data=${Uri.encodeComponent(voucherData)}&size=180x180',
                                  width: 180,
                                  height: 180,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(height: 8),
                                Text('Name: ${nameCtl.text}\nDate: ${selectedDate!.toLocal().toString().split(' ')[0]} ${selectedTime!.format(context)}'),
                              ],
                            ),
                            actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Done'))],
                          ),
                        );
                      },
                child: const Text('Confirm'),
              ),
            ],
          );
        });
      },
    );
  }
}

