import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taran_cakers/utils/color_extensions.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:taran_cakers/widgets/network_image_with_placeholder.dart';
import '../app_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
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
                  Row(
                    children: [
                      Expanded(
                        child: Text('Cart', style: GoogleFonts.playfairDisplay(fontSize: 34, fontWeight: FontWeight.w700)),
                      ),
                      Text('${state.totalItems} items', style: GoogleFonts.inter(color: const Color(0xFF8B7E93))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (state.cart.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.70),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.shopping_bag_outlined, size: 56, color: Color(0xFFE5A4CB)),
                          const SizedBox(height: 10),
                          Text('Your cart is empty', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Text('Add sweet treats from the menu to build your order.', style: GoogleFonts.inter(color: const Color(0xFF6B4F43))),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () => onNavigate(1),
                            child: const Text('Browse Menu'),
                          ),
                        ],
                      ),
                    )
                  else
                    ...state.cart.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.74),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: const Color(0x33E5A4CB)),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: NetworkImageWithPlaceholder(
                                  item.product.imageUrl,
                                  width: 84,
                                  height: 84,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.product.name, style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w700)),
                                    const SizedBox(height: 4),
                                    Text(item.product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF6B4F43))),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        _QtyButton(label: '-', onTap: () => state.updateQuantity(item.product.id, item.quantity - 1)),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                          child: Text('${item.quantity}', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                                        ),
                                        _QtyButton(label: '+', onTap: () => state.updateQuantity(item.product.id, item.quantity + 1)),
                                        const Spacer(),
                                        Text('\$${item.lineTotal.toStringAsFixed(2)}', style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => state.removeFromCart(item.product.id),
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (state.cart.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFBF8),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0x33E5A4CB)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Subtotal', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
                              Text('\$${state.subtotal.toStringAsFixed(2)}', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () async {
                                final summary = state.cart.map((item) => '${item.quantity} x ${item.product.name}').join(', ');
                                final uri = Uri.parse('https://wa.me/15551234567?text=${Uri.encodeComponent('Hi Taran Cakers, I would like to order: $summary. Total: \$${state.subtotal.toStringAsFixed(2)}')}');
                                await launchUrl(uri, mode: LaunchMode.externalApplication);
                              },
                              child: const Text('Proceed to WhatsApp Checkout'),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: state.clearCart,
                            child: const Text('Clear cart'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE5A4CB).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
