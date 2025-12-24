import 'package:uuid/uuid.dart';

/// User Model
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role; // customer, dealer, admin
  final String? profileImage;
  final DateTime createdAt;
  
  UserModel({
    String? id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
  
  // Copy with
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role,
    String? profileImage,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
  
  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'profileImage': profileImage,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // From JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      role: json['role'],
      profileImage: json['profileImage'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

/// Dealer Model (extends User with dealer-specific fields)
class DealerModel extends UserModel {
  final String? companyName;
  final String? licenseNumber;
  final int propertiesCount;
  final double rating;
  
  DealerModel({
    String? id,
    required String name,
    required String email,
    required String phone,
    String? profileImage,
    DateTime? createdAt,
    this.companyName,
    this.licenseNumber,
    this.propertiesCount = 0,
    this.rating = 4.5,
  }) : super(
          id: id,
          name: name,
          email: email,
          phone: phone,
          role: 'dealer',
          profileImage: profileImage,
          createdAt: createdAt,
        );
  
  @override
  DealerModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role, // Required by parent but ignored (dealers always have role='dealer')
    String? profileImage,
    DateTime? createdAt,
    String? companyName,
    String? licenseNumber,
    int? propertiesCount,
    double? rating,
  }) {
    return DealerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
      companyName: companyName ?? this.companyName,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      propertiesCount: propertiesCount ?? this.propertiesCount,
      rating: rating ?? this.rating,
    );
  }
  
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json.addAll({
      'companyName': companyName,
      'licenseNumber': licenseNumber,
      'propertiesCount': propertiesCount,
      'rating': rating,
    });
    return json;
  }
  
  factory DealerModel.fromJson(Map<String, dynamic> json) {
    return DealerModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profileImage'],
      createdAt: DateTime.parse(json['createdAt']),
      companyName: json['companyName'],
      licenseNumber: json['licenseNumber'],
      propertiesCount: json['propertiesCount'] ?? 0,
      rating: json['rating']?.toDouble() ?? 4.5,
    );
  }
}
