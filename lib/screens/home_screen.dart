import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taran_cakers/utils/color_extensions.dart';
import 'dart:ui';
import '../app_state.dart';
import '../models/review.dart';
import '../widgets/review_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final products = state.catalog.take(6).toList();
    final reviews = [
      Review(
        id: 'review-1',
        name: 'Aarav Sharma',
        rating: 5,
        productName: 'Pink Velvet Cake',
        comment: 'Beautiful presentation, rich flavor, and the delivery was perfectly on time.',
        imageData: const [
          'https://images.unsplash.com/photo-1562440499-64c9a111f713?auto=format&fit=crop&w=800&q=80',
        ],
        date: '2026-06-01T10:30:00Z',
        verifiedPurchase: true,
        likes: 18,
        featured: true,
        category: 'Cakes',
      ),
      Review(
        id: 'review-2',
        name: 'Meera Patel',
        rating: 5,
        productName: 'French Macaron Box',
        comment: 'The packaging felt luxurious and every macaron tasted fresh and delicate.',
        imageData: const [
          'https://images.unsplash.com/photo-1511910849309-0dffb8785146?auto=format&fit=crop&w=800&q=80',
        ],
        date: '2026-06-03T14:15:00Z',
        verifiedPurchase: true,
        likes: 24,
        featured: true,
        category: 'Desserts',
      ),
      Review(
        id: 'review-3',
        name: 'Kabir Mehta',
        rating: 4,
        productName: 'Celebration Sweet Box',
        comment: 'A lovely gifting option — premium, elegant, and easy to order.',
        imageData: const [],
        date: '2026-06-04T09:00:00Z',
        verifiedPurchase: false,
        likes: 11,
        featured: false,
        category: 'Gift Box',
      ),
    ];

    return Stack(
      children: <Widget>[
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
          child: Container(color: const Color(0x4DFFF8F0)),
        ),
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _HeroBanner(onNavigate: onNavigate),
              const SizedBox(height: 16),
              _SectionTitle(
                title: 'Shop by occasion',
                subtitle: 'Premium gifting, celebrations, and everyday indulgence',
              ),
              const SizedBox(height: 12),
              _OccasionRow(onNavigate: onNavigate),
              const SizedBox(height: 16),
              _SectionTitle(
                title: 'Featured treats',
                subtitle: 'Curated items with clean presentation and fast ordering',
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return _ProductCard(
                    product: product,
                    onTap: () => state.addToCart(product),
                  );
                },
              ),
              const SizedBox(height: 16),
              _SectionTitle(
                title: 'Customer reviews',
                subtitle: 'Real feedback from happy customers who ordered gifts and celebration treats',
              ),
              const SizedBox(height: 12),
              _ReviewStrip(reviews: reviews),
              const SizedBox(height: 16),
              _TrustStrip(onNavigate: onNavigate),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x26E5A4CB)),
        boxShadow: const [
          BoxShadow(color: Color(0x11000000), blurRadius: 18, offset: Offset(0, 10)),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 860;
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5F9),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0x26E5A4CB)),
                ),
                child: Text(
                  'Same day delivery • Custom cakes • Luxury gifts',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFE5A4CB),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'A premium bakery storefront built for effortless gifting.',
                style: GoogleFonts.playfairDisplay(
                  fontSize: wide ? 54 : 38,
                  height: 1.05,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF2E1C15),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Browse curated desserts, discover world-inspired flavors, and order beautifully presented cakes with a refined, professional shopping experience.',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  height: 1.65,
                  color: const Color(0xFF6B4F43),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton(
                    onPressed: () => onNavigate(1),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF8B5E3C),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                    ),
                    child: const Text('Shop Now'),
                  ),
                  OutlinedButton(
                    onPressed: () => onNavigate(2),
                    child: const Text('Ask AI Assistant'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _MiniStat(label: 'Premium packaging', value: 'Luxury feel'),
                  _MiniStat(label: 'Fresh daily', value: 'Baked today'),
                  _MiniStat(label: 'Delivery reach', value: 'Metro-wide'),
                ],
              ),
            ],
          );

          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 11,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: content,
                  ),
                ),
                Expanded(
                  flex: 9,
                  child: _HeroVisual(wide: true),
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              content,
              const SizedBox(height: 18),
              _HeroVisual(wide: false),
            ],
          );
        },
      ),
    );
  }
}

class _HeroVisual extends StatelessWidget {
  const _HeroVisual({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: wide ? 360 : 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xFFFCE7F3), Color(0xFFE0F2FE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 18,
            top: 18,
            child: _FloatTag(label: 'Bestseller'),
          ),
          Positioned(
            right: 18,
            top: 18,
            child: _FloatTag(label: 'Gift ready'),
          ),
          Center(
            child: Container(
              width: wide ? 220 : 180,
              height: wide ? 170 : 145,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white.withValues(alpha: 0.5),
              ),
              padding: EdgeInsets.zero,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Transform.scale(
                  scale: wide ? 1.55 : 1.45,
                  child: Image.asset(
                    'assets/logo.jpeg',
                    fit: BoxFit.contain,
                    width: wide ? 220 : 180,
                    height: wide ? 170 : 145,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.82),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Elegant cakes, curated boxes, and clean checkout flow inspired by premium gifting storefronts.',
                style: GoogleFonts.inter(fontSize: 13, height: 1.5, color: const Color(0xFF4A4458)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(subtitle, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF8B7E93))),
      ],
    );
  }
}

class _OccasionRow extends StatelessWidget {
  const _OccasionRow({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final occasions = const [
      _OccasionCardData(label: 'Birthday', icon: Icons.cake_rounded),
      _OccasionCardData(label: 'Wedding', icon: Icons.favorite_rounded),
      _OccasionCardData(label: 'Anniversary', icon: Icons.celebration_rounded),
      _OccasionCardData(label: 'Corporate', icon: Icons.apartment_rounded),
    ];

    return SizedBox(
      height: 98,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: occasions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final occasion = occasions[index];
          return InkWell(
            onTap: () => onNavigate(1),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 160,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x26E5A4CB)),
              ),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: const Color(0xFFE5A4CB).withValues(alpha: 0.12), child: Icon(occasion.icon, color: const Color(0xFFE5A4CB))),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      occasion.label,
                      style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: const Color(0xFF4A4458)),
                    ),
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

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product, required this.onTap});

  final MenuProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withValues(alpha: 0.12),
            border: Border.all(color: const Color(0x20E5A4CB)),
            boxShadow: const [
              BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 6)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 190,
                  child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(product.imageUrl),
                      fit: BoxFit.cover,
                    ),
                    ),
                  ),
                  ),
                ),
                const SizedBox(height: 8),
                // restored compact text area with tag and description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.playfairDisplay(fontSize: 14, fontWeight: FontWeight.w700),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('\u20B9${product.price.toStringAsFixed(0)}', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // pink tag pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5A4CB).withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          product.tag,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFFE5A4CB)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(fontSize: 12, height: 1.2, color: const Color(0xFF6B4F43)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: onTap,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      backgroundColor: const Color(0xFF8B5E3C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TrustStrip extends StatelessWidget {
  const _TrustStrip({required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x26E5A4CB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Why customers choose Taran Cakers', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('Premium ingredients, clear product presentation, and a checkout flow designed to feel effortless.', style: GoogleFonts.inter(color: const Color(0xFF6B4F43))),
              ],
            ),
          ),
          FilledButton(
            onPressed: () => onNavigate(3),
            child: const Text('View Cart'),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x1FE5A4CB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.w700)),
          Text(label, style: GoogleFonts.inter(fontSize: 11, color: const Color(0xFF8B7E93))),
        ],
      ),
    );
  }
}

class _OccasionCardData {
  const _OccasionCardData({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class _FloatTag extends StatelessWidget {
  const _FloatTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 12, color: const Color(0xFF4A4458))),
    );
  }
}

class _ReviewStrip extends StatelessWidget {
  const _ReviewStrip({required this.reviews});

  final List<Review> reviews;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: reviews.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 330,
            child: ReviewCard(review: reviews[index]),
          );
        },
      ),
    );
  }
}
