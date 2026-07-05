import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/review.dart';
import 'package:taran_cakers/widgets/network_image_with_placeholder.dart';

class ReviewCard extends StatelessWidget {
  final Review review;
  final VoidCallback? onLike;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ReviewCard({super.key, required this.review, this.onLike, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final avatar = review.imageData.isNotEmpty ? NetworkImage(review.imageData.first) : null;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE9DDD4))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(radius: 24, backgroundImage: avatar as ImageProvider?, child: avatar==null? const Icon(Icons.person):null),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(review.name, style: GoogleFonts.inter(fontWeight: FontWeight.w700)), Text(review.productName, style: GoogleFonts.inter(color: const Color(0xFF8B7E93)))])),
          Column(children: [Text('${review.rating} ★', style: GoogleFonts.inter(fontWeight: FontWeight.w700)), if (review.verifiedPurchase) const SizedBox(height: 6), if (review.verifiedPurchase) Container(padding: const EdgeInsets.symmetric(horizontal:6, vertical:4), decoration: BoxDecoration(color: const Color(0xFFECFDF3), borderRadius: BorderRadius.circular(8)), child: const Text('Verified', style: TextStyle(fontSize:12, color:Color(0xFF0F5132))))]),
        ]),
        const SizedBox(height: 8),
        Text(review.comment, style: GoogleFonts.inter()),
        const SizedBox(height: 8),
        if (review.imageData.isNotEmpty)
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: review.imageData.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                return ClipRRect(borderRadius: BorderRadius.circular(8), child: NetworkImageWithPlaceholder(review.imageData[i], width: 120, height: 90, fit: BoxFit.cover));
              },
            ),
          ),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(review.date.split('T')[0], style: GoogleFonts.inter(color: const Color(0xFF8B7E93), fontSize: 12)), Row(children: [IconButton(icon: const Icon(Icons.thumb_up_outlined), onPressed: onLike), Text('${review.likes}'), if (onEdit!=null) IconButton(icon: const Icon(Icons.edit_outlined), onPressed: onEdit), if (onDelete!=null) IconButton(icon: const Icon(Icons.delete_outline), onPressed: onDelete)])])
      ]),
    );
  }
}
