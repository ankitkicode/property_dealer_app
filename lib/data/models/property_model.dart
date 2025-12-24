import 'package:uuid/uuid.dart';

/// Property Model
class PropertyModel {
  final String id;
  final String title;
  final double price;
  final String city;
  final String location;
  final String category; // Buy, Rent, Commercial, Plot
  final String propertyType; // Flat, Villa, Plot, etc.
  final String bhk; // 1 BHK, 2 BHK, etc. or N/A for Plot/Commercial
  final double areaInSqFt;
  final String description;
  final List<String> images; // Mock image URLs/placeholders
  final List<String> amenities;
  final String dealerId;
  final String dealerName;
  final String dealerPhone;
  final bool isFeatured;
  final bool isVerified;
  final DateTime createdAt;
  
  PropertyModel({
    String? id,
    required this.title,
    required this.price,
    required this.city,
    required this.location,
    required this.category,
    required this.propertyType,
    required this.bhk,
    required this.areaInSqFt,
    required this.description,
    required this.images,
    required this.amenities,
    required this.dealerId,
    required this.dealerName,
    required this.dealerPhone,
    this.isFeatured = false,
    this.isVerified = true,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
  
  // Copy with
  PropertyModel copyWith({
    String? id,
    String? title,
    double? price,
    String? city,
    String? location,
    String? category,
    String? propertyType,
    String? bhk,
    double? areaInSqFt,
    String? description,
    List<String>? images,
    List<String>? amenities,
    String? dealerId,
    String? dealerName,
    String? dealerPhone,
    bool? isFeatured,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      city: city ?? this.city,
      location: location ?? this.location,
      category: category ?? this.category,
      propertyType: propertyType ?? this.propertyType,
      bhk: bhk ?? this.bhk,
      areaInSqFt: areaInSqFt ?? this.areaInSqFt,
      description: description ?? this.description,
      images: images ?? this.images,
      amenities: amenities ?? this.amenities,
      dealerId: dealerId ?? this.dealerId,
      dealerName: dealerName ?? this.dealerName,
      dealerPhone: dealerPhone ?? this.dealerPhone,
      isFeatured: isFeatured ?? this.isFeatured,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
  
  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'city': city,
      'location': location,
      'category': category,
      'propertyType': propertyType,
      'bhk': bhk,
      'areaInSqFt': areaInSqFt,
      'description': description,
      'images': images,
      'amenities': amenities,
      'dealerId': dealerId,
      'dealerName': dealerName,
      'dealerPhone': dealerPhone,
      'isFeatured': isFeatured,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // From JSON
  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'],
      title: json['title'],
      price: json['price'].toDouble(),
      city: json['city'],
      location: json['location'],
      category: json['category'],
      propertyType: json['propertyType'],
      bhk: json['bhk'],
      areaInSqFt: json['areaInSqFt'].toDouble(),
      description: json['description'],
      images: List<String>.from(json['images']),
      amenities: List<String>.from(json['amenities']),
      dealerId: json['dealerId'],
      dealerName: json['dealerName'],
      dealerPhone: json['dealerPhone'],
      isFeatured: json['isFeatured'] ?? false,
      isVerified: json['isVerified'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
  
  // Format price in Indian currency format
  String get formattedPrice {
    if (price >= 10000000) {
      return '₹${(price / 10000000).toStringAsFixed(2)} Cr';
    } else if (price >= 100000) {
      return '₹${(price / 100000).toStringAsFixed(2)} L';
    } else {
      return '₹${price.toStringAsFixed(0)}';
    }
  }
  
  // Format area
  String get formattedArea {
    return '${areaInSqFt.toStringAsFixed(0)} sq.ft';
  }
}
