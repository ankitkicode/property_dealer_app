import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/common_widgets/custom_text_field.dart';
import '../../../core/common_widgets/loading_indicator.dart';
import '../../../core/common_widgets/empty_state.dart';
import '../../home/widgets/property_card.dart';
import '../providers/search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final searchResults = ref.watch(searchResultsProvider);
    final filters = ref.watch(searchFiltersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Properties'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.primaryGradient,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search properties...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                ref.read(searchFiltersProvider.notifier).state =
                                    filters.copyWith(query: '');
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onChanged: (value) {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(query: value);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.tune, color: AppColors.primary),
                    onPressed: _showFilterBottomSheet,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Active Filters
          if (filters.city != null ||
              filters.category != null ||
              filters.propertyType != null ||
              filters.bhk != null)
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.grey100,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (filters.city != null)
                    _buildFilterChip('City: ${filters.city}', () {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(city: null);
                    }),
                  if (filters.category != null)
                    _buildFilterChip('${filters.category}', () {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(category: null);
                    }),
                  if (filters.propertyType != null)
                    _buildFilterChip(filters.propertyType!, () {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(propertyType: null);
                    }),
                  if (filters.bhk != null)
                    _buildFilterChip(filters.bhk!, () {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(bhk: null);
                    }),
                  TextButton.icon(
                    onPressed: () {
                      ref.read(searchFiltersProvider.notifier).state = SearchFilters();
                      _searchController.clear();
                    },
                    icon: const Icon(Icons.clear_all, size: 16),
                    label: const Text('Clear All'),
                  ),
                ],
              ),
            ),

          // Results
          Expanded(
            child: searchResults.when(
              data: (properties) {
                if (properties.isEmpty) {
                  return const EmptyState(
                    message: 'No properties found',
                    icon: Icons.search_off,
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: properties.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      // Results count
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          '${properties.length} properties found',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      );
                    }

                    return PropertyCard(property: properties[index - 1]);
                  },
                );
              },
              loading: () => const LoadingIndicator(message: 'Searching...'),
              error: (error, stack) => const EmptyState(
                message: 'Error loading results',
                icon: Icons.error_outline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, VoidCallback onRemove) {
    return Chip(
      label: Text(label),
      deleteIcon: const Icon(Icons.close, size: 16),
      onDeleted: onRemove,
      backgroundColor: AppColors.primary.withOpacity(0.1),
      deleteIconColor: AppColors.primary,
    );
  }
}

class _FilterBottomSheet extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(searchFiltersProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.grey300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filters',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        ref.read(searchFiltersProvider.notifier).state = SearchFilters();
                      },
                      child: const Text('Clear All'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // City
                Text(
                  'City',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: filters.city,
                  decoration: const InputDecoration(
                    hintText: 'Select City',
                    prefixIcon: Icon(Icons.location_city),
                  ),
                  items: AppConstants.cities.map((city) {
                    return DropdownMenuItem(value: city, child: Text(city));
                  }).toList(),
                  onChanged: (value) {
                    ref.read(searchFiltersProvider.notifier).state =
                        filters.copyWith(city: value);
                  },
                ),
                const SizedBox(height: 20),

                // Category
                Text(
                  'Category',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.propertyCategories.map((category) {
                    final isSelected = filters.category == category;
                    return FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        ref.read(searchFiltersProvider.notifier).state =
                            filters.copyWith(category: selected ? category : null);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // BHK
                Text(
                  'BHK',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.bhkOptions.map((bhk) {
                    final isSelected = filters.bhk == bhk;
                    return FilterChip(
                      label: Text(bhk),
                      selected: isSelected,
                      onSelected: (selected) {
                        ref.read(searchFiltersProvider.notifier).state =
                            filters.copyWith(bhk: selected ? bhk : null);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Sort
                Text(
                  'Sort By',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: filters.sortBy,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.sort),
                  ),
                  items: AppConstants.sortOptions.map((sort) {
                    return DropdownMenuItem(value: sort, child: Text(sort));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(searchFiltersProvider.notifier).state =
                          filters.copyWith(sortBy: value);
                    }
                  },
                ),
                const SizedBox(height: 24),

                // Apply Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Apply Filters'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
