import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'user_data.dart';
import 'main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Account Settings Section
              _buildSettingsSection(
                context: context,
                title: 'Account Settings',
                icon: Icons.person,
                items: [
                  _buildSettingItem(
                    icon: Icons.lock,
                    title: 'Change Password',
                    onTap: () {
                      _showChangePasswordDialog(context);
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.email,
                    title: 'Change Email',
                    onTap: () {
                      _showChangeEmailDialog(context);
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.delete_forever,
                    title: 'Delete Account',
                    onTap: () {
                      _showDeleteAccountDialog(context);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // App Preferences Section
              _buildSettingsSection(
                context: context,
                title: 'App Preferences',
                icon: Icons.tune,
                items: [
                  _buildSettingItem(
                    icon: Icons.language,
                    title: 'Language Selection',
                    subtitle: UserData.selectedLanguage,
                    onTap: () async {
                      _showLanguageDialog(context);
                      setState(() {}); // Refresh to show updated value
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.text_fields,
                    title: 'Font Size',
                    subtitle: UserData.selectedFontSize,
                    onTap: () async {
                      _showFontSizeDialog(context);
                      setState(() {}); // Refresh to show updated value
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.palette,
                    title: 'Color Theme',
                    subtitle: UserData.selectedColorTheme,
                    onTap: () async {
                      _showColorThemeDialog(context);
                      setState(() {}); // Refresh to show updated value
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Privacy & Security Section
              _buildSettingsSection(
                context: context,
                title: 'Privacy & Security',
                icon: Icons.security,
                items: [
                  _buildSettingItem(
                    icon: Icons.verified_user,
                    title: 'Two-Factor Authentication',
                    onTap: () {
                      _showComingSoonDialog(
                          context, 'Two-Factor Authentication');
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.privacy_tip,
                    title: 'Privacy Policy',
                    onTap: () {
                      _showInfoDialog(
                        context,
                        'Privacy Policy',
                        'Your privacy is important to us. We collect and use your data to provide better cricket experience.',
                      );
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.description,
                    title: 'Terms & Conditions',
                    onTap: () {
                      _showInfoDialog(
                        context,
                        'Terms & Conditions',
                        'By using this app, you agree to our terms and conditions.',
                      );
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.data_usage,
                    title: 'Data Usage Settings',
                    onTap: () {
                      _showComingSoonDialog(context, 'Data Usage Settings');
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // About Section
              _buildSettingsSection(
                context: context,
                title: 'About',
                icon: Icons.info,
                items: [
                  _buildSettingItem(
                    icon: Icons.info_outline,
                    title: 'App Version',
                    subtitle: '1.0.0',
                    onTap: () {},
                  ),
                  _buildSettingItem(
                    icon: Icons.code,
                    title: 'Developer Info',
                    onTap: () {
                      _showInfoDialog(
                        context,
                        'Developer Info',
                        'Developed by: Hamza Nasir\nEmail: hamzafortiktok6@gmail.com\n\nCricket App - Your ultimate cricket companion!',
                      );
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.star,
                    title: 'Rate App',
                    onTap: () {
                      _showComingSoonDialog(context, 'Rate App');
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.share,
                    title: 'Share App',
                    onTap: () {
                      _showComingSoonDialog(context, 'Share App');
                    },
                  ),
                  _buildSettingItem(
                    icon: Icons.support_agent,
                    title: 'Contact Support',
                    onTap: () {
                      _showInfoDialog(
                        context,
                        'Contact Support',
                        'Email: support@cricketapp.com\nPhone: +92 334 7322958',
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Logout Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _showLogoutDialog(context);
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required List<Widget> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.green, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          // Section Items
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            )
          : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Logout user
              UserData.logout();

              // Navigate to Welcome Page
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const WelcomePage(),
                ),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Account deletion is coming soon!'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(feature),
        content: const Text('This feature is coming soon!'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          final currentLanguage = UserData.selectedLanguage;

          return AlertDialog(
            title: const Text('Select Language'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    currentLanguage == 'English'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentLanguage == 'English' ? Colors.green : null,
                  ),
                  title: const Text('English'),
                  onTap: () {
                    UserData.setLanguage('English');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Language: English selected'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    currentLanguage == 'Urdu'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentLanguage == 'Urdu' ? Colors.green : null,
                  ),
                  title: const Text('اردو (Urdu)'),
                  onTap: () {
                    UserData.setLanguage('Urdu');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ زبان: اردو منتخب کی گئی'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showFontSizeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          final currentFontSize = UserData.selectedFontSize;

          return AlertDialog(
            title: const Text('Font Size'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    currentFontSize == 'Small'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentFontSize == 'Small' ? Colors.green : null,
                  ),
                  title: const Text('Small', style: TextStyle(fontSize: 14)),
                  onTap: () {
                    UserData.setFontSize('Small');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Font Size: Small selected'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    currentFontSize == 'Medium'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentFontSize == 'Medium' ? Colors.green : null,
                  ),
                  title: const Text('Medium', style: TextStyle(fontSize: 16)),
                  onTap: () {
                    UserData.setFontSize('Medium');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Font Size: Medium selected'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    currentFontSize == 'Large'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentFontSize == 'Large' ? Colors.green : null,
                  ),
                  title: const Text('Large', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    UserData.setFontSize('Large');
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Font Size: Large selected'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showColorThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          final currentTheme = UserData.selectedColorTheme;

          return AlertDialog(
            title: const Text('Color Theme'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    currentTheme == 'Green'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentTheme == 'Green' ? Colors.green : Colors.grey,
                  ),
                  title: const Text('Green'),
                  trailing: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  onTap: () {
                    UserData.setColorTheme('Green');
                    Navigator.pop(context);

                    // Update the entire app theme
                    final appState =
                        context.findAncestorStateOfType<MyAppState>();
                    appState?.updateTheme();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Theme: Green selected'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    currentTheme == 'Blue'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentTheme == 'Blue' ? Colors.blue : Colors.grey,
                  ),
                  title: const Text('Blue'),
                  trailing: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                  onTap: () {
                    UserData.setColorTheme('Blue');
                    Navigator.pop(context);

                    // Update the entire app theme
                    final appState =
                        context.findAncestorStateOfType<MyAppState>();
                    appState?.updateTheme();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Theme: Blue selected'),
                        backgroundColor: Colors.blue,
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    currentTheme == 'Red'
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: currentTheme == 'Red' ? Colors.red : Colors.grey,
                  ),
                  title: const Text('Red'),
                  trailing: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  onTap: () {
                    UserData.setColorTheme('Red');
                    Navigator.pop(context);

                    // Update the entire app theme
                    final appState =
                        context.findAncestorStateOfType<MyAppState>();
                    appState?.updateTheme();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Theme: Red selected'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Current Password',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: newPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm New Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              currentPasswordController.dispose();
              newPasswordController.dispose();
              confirmPasswordController.dispose();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final currentPassword = currentPasswordController.text.trim();
              final newPassword = newPasswordController.text.trim();
              final confirmPassword = confirmPasswordController.text.trim();

              // Validation
              if (currentPassword.isEmpty ||
                  newPassword.isEmpty ||
                  confirmPassword.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ All fields are required!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              if (newPassword.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ Password must be at least 6 characters!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              if (newPassword != confirmPassword) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ Passwords do not match!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Get current user
              final userData = UserData.getCurrentUserData();
              if (userData == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ No user logged in!'),
                    backgroundColor: Colors.red,
                  ),
                );
                Navigator.pop(context);
                return;
              }

              // Verify current password
              final email = userData['email'];
              if (!UserData.validateLogin(email, currentPassword)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ Current password is incorrect!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Update password
              UserData.updatePassword(email, newPassword);

              currentPasswordController.dispose();
              newPasswordController.dispose();
              confirmPasswordController.dispose();

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Password changed successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Change Password'),
          ),
        ],
      ),
    );
  }

  void _showChangeEmailDialog(BuildContext context) {
    final newEmailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Email'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: newEmailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'New Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password (for verification)',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              newEmailController.dispose();
              passwordController.dispose();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newEmail = newEmailController.text.trim();
              final password = passwordController.text.trim();

              // Validation
              if (newEmail.isEmpty || password.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ All fields are required!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Email format validation
              if (!newEmail.contains('@') || !newEmail.contains('.')) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ Please enter a valid email!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Get current user
              final userData = UserData.getCurrentUserData();
              if (userData == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ No user logged in!'),
                    backgroundColor: Colors.red,
                  ),
                );
                Navigator.pop(context);
                return;
              }

              final oldEmail = userData['email'];

              // Verify password
              if (!UserData.validateLogin(oldEmail, password)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ Password is incorrect!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Check if new email already exists
              if (UserData.userExists(newEmail)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('❌ This email is already registered!'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              // Update email
              UserData.updateEmail(oldEmail, newEmail);

              newEmailController.dispose();
              passwordController.dispose();

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('✅ Email changed successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Change Email'),
          ),
        ],
      ),
    );
  }
}
