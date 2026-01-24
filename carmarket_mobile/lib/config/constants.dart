class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://10.0.2.2:3000/api'; // Android emulator localhost
  // Change to actual backend URL when deployed
  // static const String baseUrl = 'https://your-backend-url.com/api';
  
  static const String mlApiUrl = 'http://10.0.2.2:8000'; // ML service
  
  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String carsEndpoint = '/cars';
  static const String reservationsEndpoint = '/reservations';
  static const String purchasesEndpoint = '/purchases';
  static const String predictEndpoint = '/predict';
  static const String profileEndpoint = '/users/profile';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String favoritesKey = 'favorites';
  
  // Pagination
  static const int pageSize = 10;
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectTimeout = Duration(seconds: 15);
  
  // Payment (Stripe)
  static const String stripePublishableKey = 'YOUR_STRIPE_PUBLISHABLE_KEY';
  
  // App Info
  static const String appName = 'CarMarket Pro';
  static const String appVersion = '1.0.0';
}

class AppStrings {
  static const String welcomeMessage = 'Find your dream car';
  static const String loginTitle = 'Welcome Back';
  static const String registerTitle = 'Create Account';
  static const String searchHint = 'Search cars...';
  static const String noDataFound = 'No data found';
  static const String networkError = 'Network error. Please try again.';
  static const String somethingWentWrong = 'Something went wrong';
}

class AppColors {
  static const primary = 0xFF2196F3;
  static const secondary = 0xFFFF9800;
  static const success = 0xFF4CAF50;
  static const error = 0xFFF44336;
  static const warning = 0xFFFFC107;
}