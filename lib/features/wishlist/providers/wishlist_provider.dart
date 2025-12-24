import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/models/property_model.dart';
import '../../home/providers/home_provider.dart';

// Wishlist State Notifier
class WishlistNotifier extends StateNotifier<Set<String>> {
  WishlistNotifier() : super({}) {
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final wishlist = prefs.getStringList('wishlist') ?? [];
    state = wishlist.toSet();
  }

  Future<void> toggleWishlist(String propertyId) async {
    final prefs = await SharedPreferences.getInstance();
    final newSet = Set<String>.from(state);
    
    if (newSet.contains(propertyId)) {
      newSet.remove(propertyId);
    } else {
      newSet.add(propertyId);
    }
    
    await prefs.setStringList('wishlist', newSet.toList());
    state = newSet;
  }

  bool isInWishlist(String propertyId) {
    return state.contains(propertyId);
  }
}

// Wishlist Provider
final wishlistProvider = StateNotifierProvider<WishlistNotifier, Set<String>>((ref) {
  return WishlistNotifier();
});

// Wishlist Properties Provider
final wishlistPropertiesProvider = FutureProvider<List<PropertyModel>>((ref) async {
  final wishlistIds = ref.watch(wishlistProvider);
  final allProperties = await ref.watch(allPropertiesProvider.future);
  
  return allProperties.where((p) => wishlistIds.contains(p.id)).toList();
});
