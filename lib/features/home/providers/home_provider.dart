import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/property_repository.dart';
import '../../../data/models/property_model.dart';

// Property Repository Provider
final propertyRepositoryProvider = Provider<PropertyRepository>((ref) {
  return PropertyRepository();
});

// All Properties Provider
final allPropertiesProvider = FutureProvider<List<PropertyModel>>((ref) async {
  final repository = ref.watch(propertyRepositoryProvider);
  return repository.getAllProperties();
});

// Featured Properties Provider
final featuredPropertiesProvider = FutureProvider<List<PropertyModel>>((ref) async {
  final repository = ref.watch(propertyRepositoryProvider);
  return repository.getFeaturedProperties();
});

// Latest Properties Provider
final latestPropertiesProvider = FutureProvider<List<PropertyModel>>((ref) async {
  final repository = ref.watch(propertyRepositoryProvider);
  return repository.getLatestProperties(limit: 10);
});

// Properties by Category Provider
final propertiesByCategoryProvider = FutureProvider.family<List<PropertyModel>, String>((ref, category) async {
  final repository = ref.watch(propertyRepositoryProvider);
  return repository.getPropertiesByCategory(category);
});

// Property by ID Provider
final propertyByIdProvider = FutureProvider.family<PropertyModel?, String>((ref, id) async {
  final repository = ref.watch(propertyRepositoryProvider);
  return repository.getPropertyById(id);
});
