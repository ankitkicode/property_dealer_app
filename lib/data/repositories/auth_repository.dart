import '../models/user_model.dart';
import '../mock/mock_users.dart';

/// Authentication Repository - Mock Implementation
class AuthRepository {
  UserModel? _currentUser;
  
  // Get current user
  UserModel? get currentUser => _currentUser;
  
  // Login
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    // Check demo credentials
    if (MockUsers.demoCredentials[email] == password) {
      // Find user
      if (email == 'customer@demo.com') {
        _currentUser = MockUsers.customers[0];
        return _currentUser;
      } else if (email == 'dealer@demo.com') {
        _currentUser = MockUsers.dealers[0];
        return _currentUser;
      }
    }
    
    return null; // Login failed
  }
  
  // Register
  Future<UserModel?> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
    String? companyName,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Create new user
    if (role == 'dealer') {
      _currentUser = DealerModel(
        name: name,
        email: email,
        phone: phone,
        companyName: companyName,
      );
    } else {
      _currentUser = UserModel(
        name: name,
        email: email,
        phone: phone,
        role: role,
      );
    }
    
    return _currentUser;
  }
  
  // Logout
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }
  
  // Forgot password (mock)
  Future<bool> forgotPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    // Mock success
    return true;
  }
  
  // Check if user is logged in
  bool get isLoggedIn => _currentUser != null;
  
  // Check if user is dealer
  bool get isDealer => _currentUser?.role == 'dealer';
  
  // Check if user is customer
  bool get isCustomer => _currentUser?.role == 'customer';
}
