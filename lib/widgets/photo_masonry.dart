import 'package:flutter/material.dart';
import 'package:taran_cakers/widgets/network_image_with_placeholder.dart';

class PhotoMasonry extends StatelessWidget {
  final List<String> images; // data URLs
  const PhotoMasonry({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();
    // simple 2-column masonry using different heights
    return LayoutBuilder(builder: (context, constraints) {
      final colWidth = (constraints.maxWidth - 12) / 2;
      final children = <Widget>[];
      for (var i = 0; i < images.length; i++) {
        final h = (i % 3 == 0) ? 180.0 : (i % 3 == 1) ? 120.0 : 150.0;
        children.add(Container(margin: const EdgeInsets.only(bottom: 8), child: ClipRRect(borderRadius: BorderRadius.circular(12), child: NetworkImageWithPlaceholder(images[i], width: colWidth, height: h, fit: BoxFit.cover))));
      }
      // split into two columns
      final left = <Widget>[]; final right = <Widget>[];
      for (var i = 0; i < children.length; i++) { if (i % 2 == 0) left.add(children[i]); else right.add(children[i]); }
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Column(children: left)), const SizedBox(width: 12), Expanded(child: Column(children: right))]);
    });
  }
}
