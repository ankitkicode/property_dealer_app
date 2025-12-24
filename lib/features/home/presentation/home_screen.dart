import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/common_widgets/loading_indicator.dart';
import '../../../core/common_widgets/empty_state.dart';
import '../../../core/common_widgets/modern_widgets.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/featured_carousel.dart';
import '../../wishlist/providers/wishlist_provider.dart';

/// Modern Home Screen with User Display
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuredProperties = ref.watch(featuredPropertiesProvider);
    final latestProperties = ref.watch(latestPropertiesProvider);
    final currentUser = ref.watch(authRepositoryProvider).currentUser;
    final wishlistIds = ref.watch(wishlistProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(featuredPropertiesProvider);
            ref.invalidate(latestPropertiesProvider);
          },
          child: CustomScrollView(
            slivers: [
              // Modern Header with User Display
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Bar - User & Actions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // User Info
                          Row(
                            children: [
                              UserAvatar(
                                name: currentUser?.name,
                                imageUrl: currentUser?.profileImage,
                                size: 44,
                                onTap: () => context.push(AppConstants.routeProfile),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Hi, ${currentUser?.name?.split(' ').first ?? 'Guest'}!',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  Text(
                                    AppConstants.tagline,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: AppColors.white
                                              .withValues(alpha: 0.9),
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Action Buttons
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.favorite_border,
                                  color: AppColors.white,
                                ),
                                onPressed: () {
                                  context.push(AppConstants.routeWishlist);
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.notifications_none,
                                  color: AppColors.white,
                                ),
                                onPressed: () {
                                  // Notifications
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Search Bar
                      GestureDetector(
                        onTap: () => context.push(AppConstants.routeSearch),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.black.withValues(alpha: 0.1),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.search,
                                color: AppColors.textTertiary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Search properties, location...',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppColors.textTertiary,
                                      ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.tune,
                                  color: AppColors.white,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Featured Properties
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: _buildSection(
                    context,
                    title: 'Featured Properties',
                    icon: Icons.star_rounded,
                    child: featuredProperties.when(
                      data: (properties) {
                        if (properties.isEmpty) {
                          return const SizedBox(
                            height: 200,
                            child: EmptyState(
                              message: 'No featured properties',
                              icon: Icons.home_work,
                            ),
                          );
                        }
                        return FeaturedCarousel(properties: properties);
                      },
                      loading: () => const SizedBox(
                        height: 300,
                        child: LoadingIndicator(),
                      ),
                      error: (error, stack) => const SizedBox(
                        height: 200,
                        child: EmptyState(
                          message: 'Error loading properties',
                          icon: Icons.error_outline,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Categories
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: _buildSection(
                    context,
                    title: 'Categories',
                    icon: Icons.apps_rounded,
                    child: _buildCategorySection(context),
                  ),
                ),
              ),

              // Latest Properties
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 24, bottom: 100),
                  child: _buildSection(
                    context,
                    title: 'Latest Listings',
                    icon: Icons.new_releases_rounded,
                    showViewAll: true,
                    onViewAll: () => context.push(AppConstants.routeSearch),
                    child: latestProperties.when(
                      data: (properties) {
                        if (properties.isEmpty) {
                          return const EmptyState(
                            message: 'No properties available',
                            icon: Icons.home_work,
                          );
                        }
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: properties.take(5).map((property) {
                              return PhotoPropertyCard(
                                title: property.title,
                                location: property.location,
                                price: property.formattedPrice,
                                category: property.category,
                                bhk: property.bhk ?? 'N/A',
                                area: property.formattedArea,
                                isFeatured: property.isFeatured,
                                isVerified: true, // property.dealer?.isVerified ?? false,
                                isInWishlist: wishlistIds.contains(property.id),
                                onTap: () {
                                  context.push(
                                    '${AppConstants.routePropertyDetails}/${property.id}',
                                  );
                                },
                                onWishlistTap: () {
                                  ref.read(wishlistProvider.notifier).toggleWishlist(property.id);
                                },
                              );
                            }).toList(),
                          ),
                        );
                      },
                      loading: () => const LoadingIndicator(),
                      error: (error, stack) => const EmptyState(
                        message: 'Error loading properties',
                        icon: Icons.error_outline,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppConstants.routeContact),
        icon: const Icon(Icons.headset_mic_rounded),
        label: const Text('Contact Us'),
        backgroundColor: AppColors.accent,
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget child,
    bool showViewAll = false,
    VoidCallback? onViewAll,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
              if (showViewAll)
                TextButton(
                  onPressed: onViewAll,
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildCategorySection(BuildContext context) {
    final categories = [
      {'name': 'Buy', 'icon': Icons.home_rounded, 'color': AppColors.buy},
      {'name': 'Rent', 'icon': Icons.key_rounded, 'color': AppColors.rent},
      {
        'name': 'Commercial',
        'icon': Icons.business_rounded,
        'color': AppColors.commercial
      },
      {'name': 'Plot', 'icon': Icons.landscape_rounded, 'color': AppColors.plot},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: categories.map((category) {
          return _buildCategoryCard(
            context,
            name: category['name'] as String,
            icon: category['icon'] as IconData,
            color: category['color'] as Color,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String name,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        context.push('/search?category=$name');
      },
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
