class ApiConfig {
  // Replace with your actual API base URL
  // For development, you might use: http://localhost:8080 or http://10.0.2.2:8080 (for Android emulator)
  // For production, use your actual domain like: https://api.yourdomain.com
  static const String baseUrl = 'https://struck-outlined-kenny-salvador.trycloudflare.com';
  
  // API endpoints
  static const String checkAvailability = '/api/Booking/available';
  
  // Helper method to get full URL
  static String getFullUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }
} 