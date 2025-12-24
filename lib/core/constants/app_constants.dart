/// Application Constants
class AppConstants {
  // App Information
  static const String appName = 'PropertyHub';
  static const String tagline = 'Find Your Dream Home';
  static const String businessType = 'Real Estate Platform';
  
  // Company Contact Information
  static const String companyPhone = '+91 98765 43210';
  static const String companyEmail = 'info@propertyhub.in';
  static const String companyWhatsApp = '+919876543210';
  static const String officeAddress = 'Andheri West, Mumbai, Maharashtra 400053, India';
  
  // Routes
  static const String routeSplash = '/';
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeForgotPassword = '/forgot-password';
  static const String routeHome = '/home';
  static const String routePropertyDetails = '/property';
  static const String routeSearch = '/search';
  static const String routeWishlist = '/wishlist';
  static const String routeContact = '/contact';
  static const String routeProfile = '/profile';
  static const String routeDealerDashboard = '/dealer-dashboard';
  
  // Demo Credentials
  static const String demoCustomerEmail = 'customer@demo.com';
  static const String demoCustomerPassword = 'customer123';
  static const String demoDealerEmail = 'dealer@demo.com';
  static const String demoDealerPassword = 'dealer123';
  
  // Property Categories
  static const List<String> propertyCategories = [
    'Buy',
    'Rent',
    'Commercial',
    'Plot',
  ];
  
  // Property Types
  static const List<String> propertyTypes = [
    'Apartment',
    'Villa',
    'Plot',
    'House',
    'Office',
    'Shop',
    'Warehouse',
    'Farm House',
  ];
  
  // Cities
  static const List<String> cities = [
    'Mumbai',
    'Delhi',
    'Bangalore',
    'Hyderabad',
    'Pune',
    'Chennai',
    'Kolkata',
    'Ahmedabad',
    'Surat',
    'Jaipur',
    'Lucknow',
    'Chandigarh',
    'Gurgaon',
  ];
  
  // BHK Options
  static const List<String> bhkOptions = [
    '1 BHK',
    '2 BHK',
    '3 BHK',
    '4 BHK',
    '5+ BHK',
  ];
  
  // Sort Options
  static const List<String> sortOptions = [
    'Latest',
    'Price: Low to High',
    'Price: High to Low',
    'Most Popular',
  ];
}
