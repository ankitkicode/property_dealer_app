import '../models/property_model.dart';
import '../mock/mock_properties.dart';

/// Property Repository - Mock Implementation
class PropertyRepository {
  // In-memory copy of properties that can be modified
  final List<PropertyModel> _properties = List.from(MockProperties.properties);
  
  // Get all properties
  Future<List<PropertyModel>> getAllProperties() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    return List.from(_properties);
  }
  
  // Get featured properties
  Future<List<PropertyModel>> getFeaturedProperties() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _properties.where((p) => p.isFeatured).toList();
  }
  
  // Get latest properties
  Future<List<PropertyModel>> getLatestProperties({int limit = 10}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final sorted = List<PropertyModel>.from(_properties);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }
  
  // Get properties by category
  Future<List<PropertyModel>> getPropertiesByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _properties.where((p) => p.category == category).toList();
  }
  
  // Get properties by city
  Future<List<PropertyModel>> getPropertiesByCity(String city) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _properties.where((p) => p.city == city).toList();
  }
  
  // Get properties by dealer
  Future<List<PropertyModel>> getPropertiesByDealer(String dealerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _properties.where((p) => p.dealerId == dealerId).toList();
  }
  
  // Get property by ID
  Future<PropertyModel?> getPropertyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _properties.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
  
  // Search properties
  Future<List<PropertyModel>> searchProperties({
    String? query,
    String? city,
    String? category,
    String? propertyType,
    String? bhk,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    var results = List<PropertyModel>.from(_properties);
    
    if (query != null && query.isNotEmpty) {
      results = results.where((p) {
        return p.title.toLowerCase().contains(query.toLowerCase()) ||
            p.location.toLowerCase().contains(query.toLowerCase()) ||
            p.description.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    
    if (city != null && city.isNotEmpty) {
      results = results.where((p) => p.city == city).toList();
    }
    
    if (category != null && category.isNotEmpty) {
      results = results.where((p) => p.category == category).toList();
    }
    
    if (propertyType != null && propertyType.isNotEmpty) {
      results = results.where((p) => p.propertyType == propertyType).toList();
    }
    
    if (bhk != null && bhk.isNotEmpty) {
      results = results.where((p) => p.bhk == bhk).toList();
    }
    
    if (minPrice != null) {
      results = results.where((p) => p.price >= minPrice).toList();
    }
    
    if (maxPrice != null) {
      results = results.where((p) => p.price <= maxPrice).toList();
    }
    
    if (minArea != null) {
      results = results.where((p) => p.areaInSqFt >= minArea).toList();
    }
    
    if (maxArea != null) {
      results = results.where((p) => p.areaInSqFt <= maxArea).toList();
    }
    
    return results;
  }
  
  // Add property (Dealer only)
  Future<bool> addProperty(PropertyModel property) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _properties.add(property);
    return true;
  }
  
  // Update property (Dealer only)
  Future<bool> updateProperty(PropertyModel property) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _properties.indexWhere((p) => p.id == property.id);
    if (index != -1) {
      _properties[index] = property;
      return true;
    }
    return false;
  }
  
  // Delete property (Dealer only)
  Future<bool> deleteProperty(String propertyId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _properties.indexWhere((p) => p.id == propertyId);
    if (index != -1) {
      _properties.removeAt(index);
      return true;
    }
    return false;
  }
  
  // Sort properties
  List<PropertyModel> sortProperties(List<PropertyModel> properties, String sortBy) {
    final sorted = List<PropertyModel>.from(properties);
    
    switch (sortBy) {
      case 'Latest':
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'Price: Low to High':
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Featured':
        sorted.sort((a, b) {
          if (a.isFeatured && !b.isFeatured) return -1;
          if (!a.isFeatured && b.isFeatured) return 1;
          return 0;
        });
        break;
    }
    
    return sorted;
  }
}
