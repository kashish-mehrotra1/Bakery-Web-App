import 'package:flutter/painting.dart';

extension ColorWithValues on Color {
  /// Compatibility helper used by the design system in this repo.
  ///
  /// Usage: `Colors.white.withValues(alpha: 0.7)` — maps to `withOpacity`.
  Color withValues({double? alpha}) {
    if (alpha != null) return withOpacity(alpha);
    return this;
  }
}
