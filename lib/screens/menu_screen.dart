import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taran_cakers/utils/color_extensions.dart';
import 'package:taran_cakers/widgets/network_image_with_placeholder.dart';
import '../app_state.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final categories = ['All', ...state.catalog.map((e) => e.category).toSet().toList()];
    final visible = _filter == 'All'
        ? state.catalog
        : state.catalog.where((product) => product.category == _filter).toList();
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
              Text('Menu', style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('Browse our bakery items with real-world flavors inspired by cuisines around the globe.', style: GoogleFonts.inter(color: const Color(0xFF6B4F43))),
              const SizedBox(height: 18),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final selected = category == _filter;
                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      onSelected: (_) => setState(() => _filter = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: visible.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final product = visible[index];
                  return _MenuCard(
                    product: product,
                    onAdd: () {
                      state.addToCart(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product.name} added to cart')),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.product, required this.onAdd});

  final MenuProduct product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x33E5A4CB)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
                fit: StackFit.expand,
              children: [
                NetworkImageWithPlaceholder(product.imageUrl, fit: BoxFit.cover),
                Container(color: Colors.black.withValues(alpha: 0.18)),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Chip(
                    label: Text(product.category),
                    backgroundColor: Colors.white.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(product.origin, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF8B7E93))),
                const SizedBox(height: 8),
                Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF6B4F43))),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('\$${product.price.toStringAsFixed(0)}', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    FilledButton(onPressed: onAdd, child: const Text('Add')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
