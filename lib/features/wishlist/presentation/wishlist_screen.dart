import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/common_widgets/modern_widgets.dart';
import '../../../core/common_widgets/empty_state.dart';
import '../providers/wishlist_provider.dart';
import '../../home/providers/home_provider.dart';

/// Modern Wishlist Screen with Grid Layout
class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistIds = ref.watch(wishlistProvider);
    final allPropertiesAsync = ref.watch(allPropertiesProvider);
    
    // Get wishlist properties
    final wishlistProperties = allPropertiesAsync.valueOrNull
            ?.where((p) => wishlistIds.contains(p.id))
            .toList() ??
        [];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Wishlist'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: wishlistProperties.isEmpty
          ? const Center(
              child: EmptyState(
                message: 'Your wishlist is empty\nStart adding properties you love!',
                icon: Icons.favorite_border,
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.favorite,
                          color: AppColors.error,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${wishlistProperties.length} Properties',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text(
                            'Saved for later',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Property Grid
                  Expanded(
                    child: ListView.builder(
                      itemCount: wishlistProperties.length,
                      itemBuilder: (context, index) {
                        final property = wishlistProperties[index];
                        return PhotoPropertyCard(
                          title: property.title,
                          location: property.location,
                          price: property.formattedPrice,
                          category: property.category,
                          bhk: property.bhk ?? 'N/A',
                          area: property.formattedArea,
                          isFeatured: property.isFeatured,
                          isVerified: true,
                          isInWishlist: true,
                          onTap: () {
                            context.push(
                              '${AppConstants.routePropertyDetails}/${property.id}',
                            );
                          },
                          onWishlistTap: () {
                            ref
                                .read(wishlistProvider.notifier)
                                .toggleWishlist(property.id);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
