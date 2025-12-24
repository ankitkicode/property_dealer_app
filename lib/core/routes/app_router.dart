import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/property/presentation/property_details_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/wishlist/presentation/wishlist_screen.dart';
import '../../features/contact/presentation/contact_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/dealer/presentation/dealer_main_screen.dart';
import '../constants/app_constants.dart';

/// App Router Configuration using GoRouter
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeSplash,
    routes: [
      // Splash Screen
      GoRoute(
        path: AppConstants.routeSplash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Routes
      GoRoute(
        path: AppConstants.routeLogin,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppConstants.routeRegister,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppConstants.routeForgotPassword,
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      
      // Home Screen
      GoRoute(
        path: AppConstants.routeHome,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      
      // Property Details
      GoRoute(
        path: '${AppConstants.routePropertyDetails}/:id',
        name: 'property-details',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PropertyDetailsScreen(propertyId: id);
        },
      ),
      
      // Search
      GoRoute(
        path: AppConstants.routeSearch,
        name: 'search',
        builder: (context, state) => const SearchScreen(),
      ),
      
      // Wishlist
      GoRoute(
        path: AppConstants.routeWishlist,
        name: 'wishlist',
        builder: (context, state) => const WishlistScreen(),
      ),
      
      // Contact
      GoRoute(
        path: AppConstants.routeContact,
        name: 'contact',
        builder: (context, state) => const ContactScreen(),
      ),
      
      // Profile
      GoRoute(
        path: AppConstants.routeProfile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      
      // Dealer Dashboard
      GoRoute(
        path: AppConstants.routeDealerDashboard,
        name: 'dealer-dashboard',
        builder: (context, state) => const DealerMainScreen(),
      ),
    ],
  );
}
