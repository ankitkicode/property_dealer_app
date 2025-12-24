import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/property_repository.dart';
import '../../../data/models/property_model.dart';
import '../../home/providers/home_provider.dart';

// Search State
class SearchFilters {
  final String query;
  final String? city;
  final String? category;
  final String? propertyType;
  final String? bhk;
  final double? minPrice;
  final double? maxPrice;
  final String sortBy;

  SearchFilters({
    this.query = '',
    this.city,
    this.category,
    this.propertyType,
    this.bhk,
    this.minPrice,
    this.maxPrice,
    this.sortBy = 'Latest',
  });

  SearchFilters copyWith({
    String? query,
    String? city,
    String? category,
    String? propertyType,
    String? bhk,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
  }) {
    return SearchFilters(
      query: query ?? this.query,
      city: city ?? this.city,
      category: category ?? this.category,
      propertyType: propertyType ?? this.propertyType,
      bhk: bhk ?? this.bhk,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      sortBy: sortBy ?? this.sortBy,
    );
  }

  void clear() {}
}

// Search Filters Provider
final searchFiltersProvider = StateProvider<SearchFilters>((ref) {
  return SearchFilters();
});

final searchResultsProvider = FutureProvider<List<PropertyModel>>((ref) async {
  final filters = ref.watch(searchFiltersProvider);
  final repository = ref.watch(propertyRepositoryProvider);

  final results = await repository.searchProperties(
    query: filters.query.isNotEmpty ? filters.query : null,
    city: filters.city,
    category: filters.category,
    propertyType: filters.propertyType,
    bhk: filters.bhk,
    minPrice: filters.minPrice,
    maxPrice: filters.maxPrice,
  );

  return repository.sortProperties(results, filters.sortBy);
});
