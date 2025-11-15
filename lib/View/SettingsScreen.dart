import 'package:diabuddydiaryapp/View/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../const/AppColors.dart';
import 'ChangePasswordScreen.dart';
import 'HelpSupportScreen.dart';
import 'PrivacyPolicyScreen.dart';
import 'TermsConditionsScreen.dart';
import 'UserProfileScreen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _biometricsEnabled = false;
  String _selectedLanguage = 'English';
  String _selectedUnits = 'Metric (mg/dL, kg)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryNavy,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.white,
                        width: 3,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.softSkyBlue,
                      child: const Text(
                        'M',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryNavy,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Muneeb',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'muneeb@example.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.softSkyBlue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Settings Menu Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildMenuSection(
                    title: 'Account',
                    items: [
                      _SettingsItem(
                        icon: Icons.person_outline_rounded,
                        title: 'User Profile',
                        subtitle: 'View and edit your profile',
                        color: AppColors.primarySkyBlue,
                        onTap: () {
                          // Navigate to User Profile
                          Get.to(
                              ()=>  UserProfileScreen(),
                            transition:  Transition.rightToLeft
                          );


                        },
                      ),
                      _SettingsItem(
                        icon: Icons.lock_outline_rounded,
                        title: 'Change Password',
                        subtitle: 'Update your password',
                        color: AppColors.warning,
                        onTap: () {
                          // Navigate to Change Password
                          Get.to(
                                  ()=>  ChangePasswordScreen(),
                              transition:  Transition.rightToLeft
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  _buildMenuSection(
                    title: 'Preferences',
                    items: [
                      _SettingsItem(
                        icon: Icons.language_rounded,
                        title: 'Language',
                        subtitle: _selectedLanguage,
                        color: AppColors.primarySkyBlue,
                        onTap: () {
                          _showLanguageDialog(context);
                        },
                      ),

                    ],
                  ),



                  const SizedBox(height: 24),

                  _buildMenuSection(
                    title: 'Support',
                    items: [
                      _SettingsItem(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & Support',
                        subtitle: 'Get help and contact us',
                        color: AppColors.primarySkyBlue,
                        onTap: () {
                          // Navigate to Help & Support
                          Get.to(
                                  ()=>  HelpSupportScreen(),
                              transition:  Transition.rightToLeft
                          );
                        },
                      ),
                      _SettingsItem(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        subtitle: 'Read our privacy policy',
                        color: const Color(0xFF06B6D4),
                        onTap: () {
                          // Navigate to Privacy Policy
                          Get.to(
                                  ()=>  PrivacyPolicyScreen(),
                              transition:  Transition.rightToLeft
                          );
                        },
                      ),
                      _SettingsItem(
                        icon: Icons.description_outlined,
                        title: 'Terms of Service',
                        subtitle: 'View terms and conditions',
                        color: AppColors.mediumGrey,
                        onTap: () {
                          // Navigate to Terms of Service
                          Get.to(
                                  ()=>  TermsConditionsScreen(),
                              transition:  Transition.rightToLeft
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  _buildMenuSection(
                    title: 'Danger Zone',
                    items: [
                      _SettingsItem(
                        icon: Icons.delete_outline_rounded,
                        title: 'Delete Account',
                        subtitle: 'Permanently delete your account',
                        color: AppColors.error,
                        onTap: () {
                          _showDeleteAccountDialog(context);
                        },
                      ),
                      _SettingsItem(
                        icon: Icons.logout_rounded,
                        title: 'Logout',
                        subtitle: 'Sign out of your account',
                        color: AppColors.mediumGrey,
                        onTap: () {
                          _showLogoutDialog(context);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // App Version
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: AppColors.mediumGrey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }




  void _showLanguageDialog(BuildContext context) {
    final languages = ['English', 'Urdu', 'Arabic', 'Spanish', 'French'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Select Language',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.map((lang) {
              return RadioListTile<String>(
                title: Text(lang),
                value: lang,
                groupValue: _selectedLanguage,
                activeColor: AppColors.primaryNavy,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.of(context).pop();
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }


  Widget _buildMenuSection({
    required String title,
    required List<_SettingsItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.darkGrey,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.darkGrey.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isLast = index == items.length - 1;

              return Column(
                children: [
                  _buildMenuItem(item),
                  if (!isLast)
                    const Divider(
                      height: 1,
                      indent: 72,
                      color: AppColors.lightGrey,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(_SettingsItem item) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: item.color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGrey,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.mediumGrey,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: AppColors.darkGrey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.mediumGrey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform logout action

                Get.offAll(()=> LoginScreen(),
                    transition: Transition.fade
                );
              },
              child: const Text(
                'Logout',
                style: TextStyle(
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_rounded, color: AppColors.error, size: 28),
              SizedBox(width: 8),
              Text(
                'Delete Account',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
          content: const Text(
            'This action is permanent and cannot be undone. All your data will be deleted.',
            style: TextStyle(color: AppColors.darkGrey),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.mediumGrey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform delete account action
                Get.offAll(()=> LoginScreen(),
                transition: Transition.fade
                );

              },
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Toggle Item Model
class _ToggleItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool value;
  final ValueChanged<bool> onChanged;

  _ToggleItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.value,
    required this.onChanged,
  });
}

// Settings Item Model
class _SettingsItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });
}

