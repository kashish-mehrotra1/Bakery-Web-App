import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'app_state.dart';
import 'screens/cart_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/rewards_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  static const _tabs = [
    _TabItem(label: 'Home', icon: Icons.home_rounded),
    _TabItem(label: 'Menu', icon: Icons.restaurant_menu_rounded),
    _TabItem(label: 'Chat', icon: Icons.smart_toy_rounded),
    _TabItem(label: 'Cart', icon: Icons.shopping_bag_rounded),
    _TabItem(label: 'Rewards', icon: Icons.card_giftcard_rounded),
    _TabItem(label: 'Profile', icon: Icons.person_rounded),
    _TabItem(label: 'Contact', icon: Icons.mail_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final pages = [
      HomeScreen(onNavigate: _setSelectedIndex),
      MenuScreen(onNavigate: _setSelectedIndex),
      ChatScreen(onNavigate: _setSelectedIndex),
      CartScreen(onNavigate: _setSelectedIndex),
      RewardsScreen(onNavigate: _setSelectedIndex),
      ProfileScreen(onNavigate: _setSelectedIndex),
      const ContactScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        toolbarHeight: 84,
        titleSpacing: 16,
        backgroundColor: const Color(0xF2FFF8F0),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: const Border(
          bottom: BorderSide(color: Color(0x1A000000), width: 1),
        ),
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xF2FFF8F0),
                border: Border(
                  bottom: BorderSide(color: Color(0x1A000000), width: 1),
                ),
              ),
            ),
          ),
        ),
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                'assets/logo.jpeg',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Taran Cakers',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Luxury bakery experience',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (MediaQuery.of(context).size.width >= 900)
              Expanded(
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: const Color(0x33E5A4CB)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Color(0xFF8B7E93), size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            hintText: 'Search cakes, cupcakes, menus, chats...',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        actions: [
          if (MediaQuery.of(context).size.width >= 900)
            TextButton.icon(
              onPressed: () => _setSelectedIndex(2),
              icon: const Icon(Icons.smart_toy_rounded),
              label: const Text('AI Chat'),
            ),
          if (MediaQuery.of(context).size.width >= 900)
            TextButton.icon(
              onPressed: () => _setSelectedIndex(1),
              icon: const Icon(Icons.restaurant_menu_rounded),
              label: const Text('Shop'),
            ),
          IconButton(
            tooltip: 'Cart',
            onPressed: () => _setSelectedIndex(3),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_bag_rounded),
                if (state.totalItems > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE5A4CB),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${state.totalItems}',
                        style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        color: const Color(0xFFF7F1EA),
        child: Column(
          children: [
            _SectionTabs(tabs: _tabs, selectedIndex: _selectedIndex, onTap: _setSelectedIndex),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xD1FFFCF8),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: const Color(0x26C7A14A)),
                        boxShadow: const [
                          BoxShadow(color: Color(0x12000000), blurRadius: 30, offset: Offset(0, 8)),
                        ],
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        child: KeyedSubtree(
                          key: ValueKey(_selectedIndex),
                          child: pages[_selectedIndex],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _setSelectedIndex(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class _TabItem {
  const _TabItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class _SectionTabs extends StatelessWidget {
  const _SectionTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<_TabItem> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xF2FFF8F0),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x14C7A14A)),
        boxShadow: const [
          BoxShadow(color: Color(0x0B000000), blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final selected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFE5A4CB) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(tab.icon, size: 20, color: selected ? Colors.white : const Color(0xFF4A4458)),
                  const SizedBox(width: 8),
                  Text(tab.label, style: TextStyle(color: selected ? Colors.white : const Color(0xFF4A4458))),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
