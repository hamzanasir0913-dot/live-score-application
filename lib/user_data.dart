// Simple in-memory storage for user data
// In production, use Firebase, SQLite, or API

class UserData {
  static final Map<String, Map<String, dynamic>> _users = {};
  static String? _currentUserEmail; // Track logged in user
  
  // App Preferences (global for all users)
  static String _selectedLanguage = 'English';
  static String _selectedFontSize = 'Medium';
  static String _selectedColorTheme = 'Green';

  // Getters for preferences
  static String get selectedLanguage => _selectedLanguage;
  static String get selectedFontSize => _selectedFontSize;
  static String get selectedColorTheme => _selectedColorTheme;

  // Setters for preferences
  static void setLanguage(String language) {
    _selectedLanguage = language;
  }

  static void setFontSize(String fontSize) {
    _selectedFontSize = fontSize;
  }

  static void setColorTheme(String theme) {
    _selectedColorTheme = theme;
  }

  // Save user data during signup
  static void saveUser({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) {
    _users[email.toLowerCase()] = {
      'password': password,
      'name': name,
      'phone': phone,
      'email': email,
      'dob': '', // Empty by default
      'location': '', // Empty by default
      'profileImage': '', // Empty by default
    };
  }

  // Set current logged-in user
  static void setCurrentUser(String email) {
    _currentUserEmail = email.toLowerCase();
  }

  // Get current logged-in user email
  static String? getCurrentUserEmail() {
    return _currentUserEmail;
  }

  // Get current user data
  static Map<String, dynamic>? getCurrentUserData() {
    if (_currentUserEmail == null) return null;
    return _users[_currentUserEmail];
  }

  // Update current user profile
  static void updateCurrentUserProfile({
    String? name,
    String? phone,
    String? dob,
    String? location,
    String? profileImage,
  }) {
    if (_currentUserEmail == null) {
      print('❌ No current user logged in!');
      return;
    }
    
    final user = _users[_currentUserEmail];
    if (user != null) {
      print('✅ Updating profile for: $_currentUserEmail');
      if (name != null) {
        user['name'] = name;
        print('  - Name updated to: $name');
      }
      if (phone != null) {
        user['phone'] = phone;
        print('  - Phone updated to: $phone');
      }
      if (dob != null) {
        user['dob'] = dob;
        print('  - DOB updated to: $dob');
      }
      if (location != null) {
        user['location'] = location;
        print('  - Location updated to: $location');
      }
      if (profileImage != null) {
        user['profileImage'] = profileImage;
        print('  - Profile image updated');
      }
      print('📊 Current user data: $user');
    } else {
      print('❌ User not found in database!');
    }
  }

  // Logout
  static void logout() {
    _currentUserEmail = null;
  }

  // Check if user exists
  static bool userExists(String email) {
    return _users.containsKey(email.toLowerCase());
  }

  // Validate login credentials
  static bool validateLogin(String email, String password) {
    final user = _users[email.toLowerCase()];
    if (user == null) return false;
    return user['password'] == password;
  }

  // Get user data by email
  static Map<String, dynamic>? getUserData(String email) {
    return _users[email.toLowerCase()];
  }

  // Get all registered emails (for debugging)
  static List<String> getAllUsers() {
    return _users.keys.toList();
  }

  // Clear all data (for testing)
  static void clearAllUsers() {
    _users.clear();
    _currentUserEmail = null;
  }

  // Update password
  static void updatePassword(String email, String newPassword) {
    final user = _users[email.toLowerCase()];
    if (user != null) {
      user['password'] = newPassword;
      print('✅ Password updated for: $email');
    }
  }

  // Update email
  static void updateEmail(String oldEmail, String newEmail) {
    final user = _users[oldEmail.toLowerCase()];
    if (user != null) {
      // Copy user data with new email
      final userData = Map<String, dynamic>.from(user);
      userData['email'] = newEmail;
      
      // Remove old email entry
      _users.remove(oldEmail.toLowerCase());
      
      // Add new email entry
      _users[newEmail.toLowerCase()] = userData;
      
      // Update current user email if it's the logged in user
      if (_currentUserEmail == oldEmail.toLowerCase()) {
        _currentUserEmail = newEmail.toLowerCase();
      }
      
      print('✅ Email updated from $oldEmail to $newEmail');
    }
  }
}
