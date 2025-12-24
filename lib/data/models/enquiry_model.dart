import 'package:uuid/uuid.dart';

/// Enquiry Model
class EnquiryModel {
  final String id;
  final String propertyId;
  final String propertyTitle;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String message;
  final String dealerId;
  final DateTime createdAt;
  final bool isRead;
  
  EnquiryModel({
    String? id,
    required this.propertyId,
    required this.propertyTitle,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.message,
    required this.dealerId,
    DateTime? createdAt,
    this.isRead = false,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
  
  // Copy with
  EnquiryModel copyWith({
    String? id,
    String? propertyId,
    String? propertyTitle,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
    String? message,
    String? dealerId,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return EnquiryModel(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      propertyTitle: propertyTitle ?? this.propertyTitle,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      customerPhone: customerPhone ?? this.customerPhone,
      message: message ?? this.message,
      dealerId: dealerId ?? this.dealerId,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
  
  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'propertyId': propertyId,
      'propertyTitle': propertyTitle,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'message': message,
      'dealerId': dealerId,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
    };
  }
  
  // From JSON
  factory EnquiryModel.fromJson(Map<String, dynamic> json) {
    return EnquiryModel(
      id: json['id'],
      propertyId: json['propertyId'],
      propertyTitle: json['propertyTitle'],
      customerName: json['customerName'],
      customerEmail: json['customerEmail'],
      customerPhone: json['customerPhone'],
      message: json['message'],
      dealerId: json['dealerId'],
      createdAt: DateTime.parse(json['createdAt']),
      isRead: json['isRead'] ?? false,
    );
  }
}
