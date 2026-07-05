import '../models/review.dart';
import 'review_storage.dart';

class ReviewService {
  static const _key = 'taran_reviews_v2';

  List<Review> load() {
    try {
      final raw = ReviewStorage.read(_key);
      if (raw == null) return [];
      return Review.listFromJson(raw)..removeWhere((r) => r.isDeleted);
    } catch (_) {
      return [];
    }
  }

  void saveAll(List<Review> list) {
    try {
      ReviewStorage.write(_key, Review.listToJson(list));
    } catch (_) {}
  }

  void add(Review r) {
    final list = load();
    list.insert(0, r);
    saveAll(list);
  }

  void update(Review r) {
    final list = load();
    final idx = list.indexWhere((e) => e.id == r.id);
    if (idx >= 0) list[idx] = r;
    saveAll(list);
  }

  void like(String id) {
    final list = load();
    final idx = list.indexWhere((e) => e.id == id);
    if (idx >= 0) {
      list[idx].likes = (list[idx].likes) + 1;
      saveAll(list);
    }
  }

  void softDelete(String id) {
    final list = load();
    final idx = list.indexWhere((e) => e.id == id);
    if (idx >= 0) {
      list[idx].isDeleted = true;
      saveAll(list);
    }
  }
}
