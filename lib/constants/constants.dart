class AppConstants {
  factory AppConstants() {
    return _singleton;
  }

  AppConstants._internal();

  static final AppConstants _singleton = AppConstants._internal();

  static const placeholderUserAvatar =
      'https://rentmebeach-backend.onrender.com/assets/placeholder.png';
  static const placeholderUserName = 'Unknown User';
  static const placeholderUserEmail = 'Unknown Email';
  static const restaurantPlaceHolder =
      'assets/images/placeholder_restaurant.png';

  static const driverPlaceholderImage =
      'https://platform.vox.com/wp-content/uploads/sites/2/chorus/uploads/chorus_asset/file/15329653/Jon_snow.0.1536999998.jpg?quality=90&strip=all&crop=21.875,0,56.25,100';

  // Pagination limits for different list types
  static const paginationPageLimit = 15;

  // External URLs
  static const privacyPolicyUrl = 'https://google.com';
  static const termsAndConditionsUrl = 'https://google.com';
}
