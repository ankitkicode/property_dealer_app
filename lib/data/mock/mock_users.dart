import '../models/user_model.dart';

/// Mock Users Data
class MockUsers {
  // Demo Customers
  static final List<UserModel> customers = [
    UserModel(
      id: 'customer_1',
      name: 'Rahul Kumar',
      email: 'customer@demo.com',
      phone: '+91 98765 11111',
      role: 'customer',
    ),
    UserModel(
      id: 'customer_2',
      name: 'Priya Sharma',
      email: 'priya@example.com',
      phone: '+91 98765 22222',
      role: 'customer',
    ),
  ];
  
  // Demo Dealers
  static final List<DealerModel> dealers = [
    DealerModel(
      id: 'dealer_1',
      name: 'Amit Patel',
      email: 'dealer@demo.com',
      phone: '+91 98765 33333',
      companyName: 'Patel Properties',
      licenseNumber: 'DL-RERA-12345',
      propertiesCount: 8,
      rating: 4.8,
    ),
    DealerModel(
      id: 'dealer_2',
      name: 'Sunita Verma',
      email: 'sunita@realestate.com',
      phone: '+91 98765 44444',
      companyName: 'Verma Real Estate',
      licenseNumber: 'MH-RERA-67890',
      propertiesCount: 6,
      rating: 4.6,
    ),
    DealerModel(
      id: 'dealer_3',
      name: 'Rajesh Gupta',
      email: 'rajesh@gupta.com',
      phone: '+91 98765 55555',
      companyName: 'Gupta Builders',
      licenseNumber: 'KA-RERA-11111',
      propertiesCount: 5,
      rating: 4.7,
    ),
    DealerModel(
      id: 'dealer_4',
      name: 'Neha Singh',
      email: 'neha@homemakers.com',
      phone: '+91 98765 66666',
      companyName: 'HomeMakers Realty',
      licenseNumber: 'HR-RERA-22222',
      propertiesCount: 4,
      rating: 4.5,
    ),
    DealerModel(
      id: 'dealer_5',
      name: 'Vikram Mehta',
      email: 'vikram@premium.com',
      phone: '+91 98765 77777',
      companyName: 'Premium Properties',
      licenseNumber: 'DL-RERA-33333',
      propertiesCount: 3,
      rating: 4.9,
    ),
  ];
  
  // Get dealer by ID
  static DealerModel? getDealerById(String id) {
    try {
      return dealers.firstWhere((dealer) => dealer.id == id);
    } catch (e) {
      return null;
    }
  }
  
  // Demo credentials map
  static final Map<String, String> demoCredentials = {
    'customer@demo.com': 'customer123',
    'dealer@demo.com': 'dealer123',
  };
}
