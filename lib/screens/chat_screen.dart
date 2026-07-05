import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taran_cakers/utils/color_extensions.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: 'Hi, I am Taran AI. Ask me about bakery items, world cuisines, or what to order for your mood.',
      fromUser: false,
    ),
  ];

  final Map<String, String> _quickAnswers = {
    'What should I order for birthday?': 'Birthday picks: Pink Velvet Cake, Cupcake Tower, and Celebration Sweet Box.',
    'Tell me bakery cuisines around the world': 'France: macarons and croissants. Japan: matcha rolls. Dubai: luxury dessert boxes. Italy: tiramisu and sfogliatella.',
    'Do you have vegan options?': 'Yes, we can suggest lighter fruit-forward desserts and custom vegan orders.',
    'What items are best sellers?': 'Our best sellers are French Macaron Box, Pink Velvet Cake, and Cupcake Tower.',
  };

  void _sendMessage([String? message]) {
    final text = (message ?? _controller.text).trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, fromUser: true));
      _messages.add(_ChatMessage(text: _replyFor(text), fromUser: false));
      _controller.clear();
    });
  }

  String _replyFor(String input) {
    final lowered = input.toLowerCase();
    if (lowered.contains('birthday')) {
      return _quickAnswers['What should I order for birthday?']!;
    }
    if (lowered.contains('world') || lowered.contains('cuisine') || lowered.contains('around the world')) {
      return _quickAnswers['Tell me bakery cuisines around the world']!;
    }
    if (lowered.contains('vegan')) {
      return _quickAnswers['Do you have vegan options?']!;
    }
    if (lowered.contains('best') || lowered.contains('seller')) {
      return _quickAnswers['What items are best sellers?']!;
    }
    return 'Try asking about birthday cakes, bakery cuisines around the world, best sellers, or vegan options.';
  }

  @override
  Widget build(BuildContext context) {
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
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'AI Chat Bakery Guide',
                      style: GoogleFonts.playfairDisplay(fontSize: 30, fontWeight: FontWeight.w700),
                    ),
                  ),
                  TextButton(
                    onPressed: () => widget.onNavigate(1),
                    child: const Text('Open Menu'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  _WorldCuisineStrip(),
                  const SizedBox(height: 16),
                  ..._messages.map((message) => _ChatBubble(message: message)),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _quickAnswers.keys.map(
                      (prompt) {
                        return ActionChip(
                          label: Text(prompt),
                          onPressed: () => _sendMessage(prompt),
                        );
                      },
                    ).toList(),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.70),
                border: const Border(top: BorderSide(color: Color(0x33E5A4CB))),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Ask about desserts, cuisines, or custom orders...',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton(
                      onPressed: () => _sendMessage(),
                      child: const Text('Send'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _WorldCuisineStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cuisines = [
      ('France', 'Macarons, croissants'),
      ('Japan', 'Matcha rolls, mochi'),
      ('Italy', 'Tiramisu, panna cotta'),
      ('Dubai', 'Luxury dessert boxes'),
      ('India', 'Saffron sweets, gulab jamun'),
    ];

    return SizedBox(
      height: 116,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cuisines.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final cuisine = cuisines[index];
          return Container(
            width: 170,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.68),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0x33E5A4CB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cuisine.$1, style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(cuisine.$2, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B4F43))),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.fromUser});

  final String text;
  final bool fromUser;
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(maxWidth: 520),
        decoration: BoxDecoration(
          color: message.fromUser ? const Color(0xFFE5A4CB) : Colors.white.withValues(alpha: 0.74),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          message.text,
          style: GoogleFonts.inter(
            color: message.fromUser ? Colors.white : const Color(0xFF4A4458),
            height: 1.45,
          ),
        ),
      ),
    );
  }
}
