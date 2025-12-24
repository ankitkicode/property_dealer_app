import '../models/property_model.dart';

/// Mock Properties Data - 20+ Realistic Property Listings
class MockProperties {
  static final List<PropertyModel> properties = [
    // Featured Properties
    PropertyModel(
      id: 'prop_1',
      title: 'Luxury 3 BHK Apartment in Cyber City',
      price: 8500000, // 85 Lakhs
      city: 'Gurugram',
      location: 'Cyber City, Sector 29',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '3 BHK',
      areaInSqFt: 1850,
      description: 'Spacious 3 BHK apartment with modern amenities, prime location near IT hub, excellent connectivity.',
      images: ['https://via.placeholder.com/600x400/1A237E/FFFFFF?text=Luxury+3BHK'],
      amenities: ['Swimming Pool', 'Gym/Fitness Center', 'Security 24/7', 'Power Backup', 'Lift/Elevator', 'Parking', 'CCTV Surveillance'],
      dealerId: 'dealer_1',
      dealerName: 'Amit Patel',
      dealerPhone: '+91 98765 33333',
      isFeatured: true,
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_2',
      title: 'Premium 4 BHK Villa with Private Garden',
      price: 25000000, // 2.5 Cr
      city: 'Bangalore',
      location: 'Whitefield, Phase 2',
      category: 'Buy',
      propertyType: 'Villa',
      bhk: '4 BHK',
      areaInSqFt: 3200,
      description: 'Independent villa with private garden, swimming pool, and world-class amenities in gated community.',
      images: ['https://via.placeholder.com/600x400/FF6F00/FFFFFF?text=Premium+Villa'],
      amenities: ['Swimming Pool', 'Private Garden', 'Gym/Fitness Center', 'Club House', 'Security 24/7', 'Power Backup', 'Parking', 'Children\'s Play Area'],
      dealerId: 'dealer_5',
      dealerName: 'Vikram Mehta',
      dealerPhone: '+91 98765 77777',
      isFeatured: true,
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_3',
      title: 'Commercial Office Space in Business Park',
      price: 12000000, // 1.2 Cr
      city: 'Pune',
      location: 'Hinjewadi IT Park',
      category: 'Commercial',
      propertyType: 'Office Space',
      bhk: 'N/A',
      areaInSqFt: 2500,
      description: 'Ready-to-move office space in prime IT park, fully furnished, excellent infrastructure.',
      images: ['https://via.placeholder.com/600x400/9C27B0/FFFFFF?text=Office+Space'],
      amenities: ['Power Backup', 'Lift/Elevator', 'Parking', 'Security 24/7', 'Wi-Fi', 'CCTV Surveillance', 'Cafeteria'],
      dealerId: 'dealer_2',
      dealerName: 'Sunita Verma',
      dealerPhone: '+91 98765 44444',
      isFeatured: true,
      isVerified: true,
    ),
    
    // Buy Properties
    PropertyModel(
      id: 'prop_4',
      title: 'Spacious 2 BHK Flat in Prime Location',
      price: 4500000, // 45 Lakhs
      city: 'Mumbai',
      location: 'Andheri West',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '2 BHK',
      areaInSqFt: 1100,
      description: 'Well-maintained 2 BHK apartment, close to metro station, schools, and shopping centers.',
      images: ['https://via.placeholder.com/600x400/4CAF50/FFFFFF?text=2BHK+Flat'],
      amenities: ['Lift/Elevator', 'Parking', 'Security 24/7', 'Power Backup', 'Water Supply'],
      dealerId: 'dealer_2',
      dealerName: 'Sunita Verma',
      dealerPhone: '+91 98765 44444',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_5',
      title: 'Modern 3 BHK Apartment with Balcony',
      price: 6800000, // 68 Lakhs
      city: 'Delhi',
      location: 'Dwarka Sector 12',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '3 BHK',
      areaInSqFt: 1650,
      description: 'Contemporary design, spacious rooms, excellent natural light, near metro and markets.',
      images: ['https://via.placeholder.com/600x400/2196F3/FFFFFF?text=Modern+3BHK'],
      amenities: ['Gym/Fitness Center', 'Lift/Elevator', 'Parking', 'Security 24/7', 'Garden/Park', 'Children\'s Play Area'],
      dealerId: 'dealer_1',
      dealerName: 'Amit Patel',
      dealerPhone: '+91 98765 33333',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_6',
      title: 'Elegant 5 BHK Penthouse',
      price: 35000000, // 3.5 Cr
      city: 'Hyderabad',
      location: 'Banjara Hills',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '5+ BHK',
      areaInSqFt: 4500,
      description: 'Luxurious penthouse with panoramic city views, private terrace, imported fittings.',
      images: ['https://via.placeholder.com/600x400/FFD700/000000?text=Penthouse'],
      amenities: ['Swimming Pool', 'Gym/Fitness Center', 'Club House', 'Security 24/7', 'Lift/Elevator', 'Parking', 'Concierge Service'],
      dealerId: 'dealer_5',
      dealerName: 'Vikram Mehta',
      dealerPhone: '+91 98765 77777',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_7',
      title: 'Budget 1 BHK Apartment for First-Time Buyers',
      price: 2800000, // 28 Lakhs
      city: 'Noida',
      location: 'Sector 62',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '1 BHK',
      areaInSqFt: 650,
      description: 'Affordable housing option, good connectivity, ideal for young professionals.',
      images: ['https://via.placeholder.com/600x400/FF9800/FFFFFF?text=1BHK+Apartment'],
      amenities: ['Lift/Elevator', 'Parking', 'Security 24/7', 'Power Backup'],
      dealerId: 'dealer_3',
      dealerName: 'Rajesh Gupta',
      dealerPhone: '+91 98765 55555',
      isVerified: true,
    ),
    
    // Rent Properties
    PropertyModel(
      id: 'prop_8',
      title: '2 BHK Fully Furnished Flat for Rent',
      price: 35000, // Monthly rent
      city: 'Bangalore',
      location: 'Koramangala',
      category: 'Rent',
      propertyType: 'Flat/Apartment',
      bhk: '2 BHK',
      areaInSqFt: 1200,
      description: 'Ready-to-move flat with all furniture and appliances, perfect for working professionals.',
      images: ['https://via.placeholder.com/600x400/2196F3/FFFFFF?text=Furnished+Flat'],
      amenities: ['Gym/Fitness Center', 'Lift/Elevator', 'Parking', 'Security 24/7', 'Power Backup'],
      dealerId: 'dealer_3',
      dealerName: 'Rajesh Gupta',
      dealerPhone: '+91 98765 55555',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_9',
      title: '3 BHK Apartment for Family Rental',
      price: 45000,
      city: 'Pune',
      location: 'Wakad',
      category: 'Rent',
      propertyType: 'Flat/Apartment',
      bhk: '3 BHK',
      areaInSqFt: 1500,
      description: 'Spacious semi-furnished apartment in family-friendly community, near schools.',
      images: ['https://via.placeholder.com/600x400/4CAF50/FFFFFF?text=Family+Rental'],
      amenities: ['Children\'s Play Area', 'Garden/Park', 'Security 24/7', 'Parking', 'Lift/Elevator'],
      dealerId: 'dealer_4',
      dealerName: 'Neha Singh',
      dealerPhone: '+91 98765 66666',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_10',
      title: '1 RK Studio Apartment',
      price: 15000,
      city: 'Mumbai',
      location: 'Malad East',
      category: 'Rent',
      propertyType: 'Flat/Apartment',
      bhk: '1 RK',
      areaInSqFt: 350,
      description: 'Compact studio for single person, close to railway station.',
      images: ['https://via.placeholder.com/600x400/9C27B0/FFFFFF?text=Studio'],
      amenities: ['Security 24/7', 'Water Supply'],
      dealerId: 'dealer_2',
      dealerName: 'Sunita Verma',
      dealerPhone: '+91 98765 44444',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_11',
      title: 'Luxury Villa for Long-Term Rent',
      price: 120000,
      city: 'Gurugram',
      location: 'Golf Course Road',
      category: 'Rent',
      propertyType: 'Villa',
      bhk: '4 BHK',
      areaInSqFt: 3500,
      description: 'Premium villa with private pool, garden, and luxury amenities.',
      images: ['https://via.placeholder.com/600x400/FFD700/000000?text=Luxury+Villa'],
      amenities: ['Swimming Pool', 'Private Garden', 'Gym/Fitness Center', 'Security 24/7', 'Parking', 'Club House'],
      dealerId: 'dealer_5',
      dealerName: 'Vikram Mehta',
      dealerPhone: '+91 98765 77777',
      isVerified: true,
    ),
    
    // Plot/Land Properties
    PropertyModel(
      id: 'prop_12',
      title: 'Residential Plot in Developing Area',
      price: 5500000, // 55 Lakhs
      city: 'Jaipur',
      location: 'Jagatpura',
      category: 'Plot',
      propertyType: 'Plot/Land',
      bhk: 'N/A',
      areaInSqFt: 2400,
      description: 'RERA approved plot, clear title, ready for construction, good investment opportunity.',
      images: ['https://via.placeholder.com/600x400/FF9800/FFFFFF?text=Residential+Plot'],
      amenities: ['Water Supply', 'Electricity Connection', 'Road Access'],
      dealerId: 'dealer_3',
      dealerName: 'Rajesh Gupta',
      dealerPhone: '+91 98765 55555',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_13',
      title: 'Agricultural Land for Sale',
      price: 8000000, // 80 Lakhs
      city: 'Pune',
      location: 'Mulshi',
      category: 'Plot',
      propertyType: 'Farm House',
      bhk: 'N/A',
      areaInSqFt: 43560, // 1 acre
      description: 'Fertile agricultural land with water source, scenic location.',
      images: ['https://via.placeholder.com/600x400/4CAF50/FFFFFF?text=Agricultural+Land'],
      amenities: ['Water Supply', 'Road Access'],
      dealerId: 'dealer_4',
      dealerName: 'Neha Singh',
      dealerPhone: '+91 98765 66666',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_14',
      title: 'Commercial Plot in Prime Location',
      price: 18000000, // 1.8 Cr
      city: 'Ahmedabad',
      location: 'S.G. Highway',
      category: 'Plot',
      propertyType: 'Plot/Land',
      bhk: 'N/A',
      areaInSqFt: 3600,
      description: 'Corner plot on main highway, ideal for showroom or commercial building.',
      images: ['https://via.placeholder.com/600x400/1A237E/FFFFFF?text=Commercial+Plot'],
      amenities: ['Road Access', 'Electricity Connection'],
      dealerId: 'dealer_1',
      dealerName: 'Amit Patel',
      dealerPhone: '+91 98765 33333',
      isVerified: true,
    ),
    
    // Commercial Properties
    PropertyModel(
      id: 'prop_15',
      title: 'Retail Shop in Shopping Complex',
      price: 6500000, // 65 Lakhs
      city: 'Chennai',
      location: 'T. Nagar',
      category: 'Commercial',
      propertyType: 'Shop/Retail',
      bhk: 'N/A',
      areaInSqFt: 800,
      description: 'Prime retail space in busy shopping area, high footfall.',
      images: ['https://via.placeholder.com/600x400/9C27B0/FFFFFF?text=Retail+Shop'],
      amenities: ['Parking', 'Security 24/7', 'Power Backup', 'CCTV Surveillance'],
      dealerId: 'dealer_2',
      dealerName: 'Sunita Verma',
      dealerPhone: '+91 98765 44444',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_16',
      title: 'Warehouse/Godown for Rent',
      price: 80000, // Monthly rent
      city: 'Delhi',
      location: 'Okhla Industrial Area',
      category: 'Commercial',
      propertyType: 'Warehouse',
      bhk: 'N/A',
      areaInSqFt: 5000,
      description: 'Spacious warehouse with loading facility, ideal for storage and distribution.',
      images: ['https://via.placeholder.com/600x400/FF6F00/FFFFFF?text=Warehouse'],
      amenities: ['Security 24/7', 'Power Backup', 'Parking', 'Loading Dock'],
      dealerId: 'dealer_1',
      dealerName: 'Amit Patel',
      dealerPhone: '+91 98765 33333',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_17',
      title: 'IT Office Space for Lease',
      price: 150000,
      city: 'Bangalore',
      location: 'Electronic City',
      category: 'Commercial',
      propertyType: 'Office Space',
      bhk: 'N/A',
      areaInSqFt: 4000,
      description: 'Modern office space with cubicles, meeting rooms, and cafeteria.',
      images: ['https://via.placeholder.com/600x400/2196F3/FFFFFF?text=IT+Office'],
      amenities: ['Lift/Elevator', 'Parking', 'Power Backup', 'Wi-Fi', 'CCTV Surveillance', 'Cafeteria'],
      dealerId: 'dealer_4',
      dealerName: 'Neha Singh',
      dealerPhone: '+91 98765 66666',
      isVerified: true,
    ),
    
    // More Buy Properties
    PropertyModel(
      id: 'prop_18',
      title: 'Cozy 2 BHK in Gated Community',
      price: 5200000, // 52 Lakhs
      city: 'Chandigarh',
      location: 'Sector 43',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '2 BHK',
      areaInSqFt: 1250,
      description: 'Beautiful apartment in well-maintained gated community with modern amenities.',
      images: ['https://via.placeholder.com/600x400/4CAF50/FFFFFF?text=Gated+Community'],
      amenities: ['Swimming Pool', 'Gym/Fitness Center', 'Club House', 'Security 24/7', 'Children\'s Play Area', 'Garden/Park'],
      dealerId: 'dealer_3',
      dealerName: 'Rajesh Gupta',
      dealerPhone: '+91 98765 55555',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_19',
      title: 'Independent 3 BHK Builder Floor',
      price: 9500000, // 95 Lakhs
      city: 'Noida',
      location: 'Sector 50',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '3 BHK',
      areaInSqFt: 2000,
      description: 'Spacious builder floor with separate entrance, terrace, and parking.',
      images: ['https://via.placeholder.com/600x400/FF9800/FFFFFF?text=Builder+Floor'],
      amenities: ['Parking', 'Power Backup', 'Water Supply', 'Terrace'],
      dealerId: 'dealer_5',
      dealerName: 'Vikram Mehta',
      dealerPhone: '+91 98765 77777',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_20',
      title: 'Duplex Villa with Modern Interiors',
      price: 18500000, // 1.85 Cr
      city: 'Kolkata',
      location: 'New Town',
      category: 'Buy',
      propertyType: 'Villa',
      bhk: '4 BHK',
      areaInSqFt: 2800,
      description: 'Beautifully designed duplex with contemporary interiors and smart home features.',
      images: ['https://via.placeholder.com/600x400/1A237E/FFFFFF?text=Duplex+Villa'],
      amenities: ['Private Garden', 'Gym/Fitness Center', 'Security 24/7', 'Smart Home', 'Parking'],
      dealerId: 'dealer_2',
      dealerName: 'Sunita Verma',
      dealerPhone: '+91 98765 44444',
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_21',
      title: 'Sea-Facing 3 BHK Apartment',
      price: 15000000, // 1.5 Cr
      city: 'Mumbai',
      location: 'Worli Sea Face',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '3 BHK',
      areaInSqFt: 1900,
      description: 'Premium apartment with stunning sea views, luxury amenities, and prime location.',
      images: ['https://via.placeholder.com/600x400/2196F3/FFFFFF?text=Sea+Facing'],
      amenities: ['Swimming Pool', 'Gym/Fitness Center', 'Club House', 'Security 24/7', 'Lift/Elevator', 'Parking', 'Sea View'],
      dealerId: 'dealer_5',
      dealerName: 'Vikram Mehta',
      dealerPhone: '+91 98765 77777',
      isFeatured: true,
      isVerified: true,
    ),
    
    PropertyModel(
      id: 'prop_22',
      title: 'Budget 2 BHK Flat in Suburbs',
      price: 3200000, // 32 Lakhs
      city: 'Indore',
      location: 'Vijay Nagar',
      category: 'Buy',
      propertyType: 'Flat/Apartment',
      bhk: '2 BHK',
      areaInSqFt: 950,
      description: 'Affordable housing with basic amenities, good for investment.',
      images: ['https://via.placeholder.com/600x400/4CAF50/FFFFFF?text=Budget+Flat'],
      amenities: ['Lift/Elevator', 'Parking', 'Security 24/7'],
      dealerId: 'dealer_4',
      dealerName: 'Neha Singh',
      dealerPhone: '+91 98765 66666',
      isVerified: true,
    ),
    
    // More Rent Properties
    PropertyModel(
      id: 'prop_23',
      title: 'PG Accommodation for Students',
      price: 8000,
      city: 'Pune',
      location: 'Kothrud',
      category: 'Rent',
      propertyType: 'Flat/Apartment',
      bhk: '1 RK',
      areaInSqFt: 200,
      description: 'Comfortable PG with meals, Wi-Fi, near colleges.',
      images: ['https://via.placeholder.com/600x400/9C27B0/FFFFFF?text=PG+Accommodation'],
      amenities: ['Wi-Fi', 'Security 24/7', 'Meals Included'],
      dealerId: 'dealer_3',
      dealerName: 'Rajesh Gupta',
      dealerPhone: '+91 98765 55555',
      isVerified: true,
    ),
  ];
  
  // Filter methods
  static List<PropertyModel> getFeaturedProperties() {
    return properties.where((p) => p.isFeatured).toList();
  }
  
  static List<PropertyModel> getPropertiesByCategory(String category) {
    return properties.where((p) => p.category == category).toList();
  }
  
  static List<PropertyModel> getPropertiesByCity(String city) {
    return properties.where((p) => p.city == city).toList();
  }
  
  static List<PropertyModel> getPropertiesByDealer(String dealerId) {
    return properties.where((p) => p.dealerId == dealerId).toList();
  }
  
  static PropertyModel? getPropertyById(String id) {
    try {
      return properties.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
  
  static List<PropertyModel> getLatestProperties({int limit = 10}) {
    final sorted = List<PropertyModel>.from(properties);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }
}
