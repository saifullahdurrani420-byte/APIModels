class ApiConstants {
  ApiConstants._();

  static const String baseUrl = "https://dummyjson.com";

  static const int connectTimeoutSeconds = 20;

  // Users 
  static const String addUser = "/users/add";
  static const String allUser = "/users";
  static const String userWithParam = "users/search?q={{firstName}}";
  static const String userWithKeysSlected = "users?select=username,password";
  static const String userWithLimitandSkip = "users?limit=5&skip=10";

  // Product
  static const String userProfile = "/users";
}