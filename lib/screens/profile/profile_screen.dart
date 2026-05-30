import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:my_gradeapp/screens/auth/login_screen.dart';
import 'package:my_gradeapp/screens/profile/edit_profile_screen.dart';
import 'package:my_gradeapp/screens/profile/language_screen.dart';
import 'package:my_gradeapp/screens/profile/notifications_screen.dart';
import 'package:my_gradeapp/screens/profile/privacy_policy_screen.dart';
import 'package:my_gradeapp/widgets/profile_avatar.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final profile = state.profile;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const NotificationsScreen(),
                      ),
                    ),
                  ),
                ],
              ),
              ProfileAvatar(
                name: profile.fullName,
                imagePath: profile.avatarUrl,
                radius: 48,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfileScreen()),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                profile.fullName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                profile.email,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 4),
              Text(
                profile.phone,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 28),
              _menuItem(
                context,
                icon: Icons.person_outline,
                title: 'Edit profile information',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfileScreen()),
                ),
              ),
              _menuItem(
                context,
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                trailing: state.notifications.generalNotification
                    ? 'ON'
                    : 'OFF',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
              ),
              _menuItem(
                context,
                icon: Icons.language,
                title: 'Language',
                trailing: state.selectedLanguage,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LanguageScreen()),
                ),
              ),
              _menuItem(
                context,
                icon: Icons.security,
                title: 'Security',
                onTap: () => _showPlaceholder(context, 'Security'),
              ),
              _menuItem(
                context,
                icon: Icons.palette_outlined,
                title: 'Theme',
                trailing: 'Light mode',
                onTap: () => _showPlaceholder(context, 'Theme'),
              ),
              _menuItem(
                context,
                icon: Icons.help_outline,
                title: 'Help & Support',
                onTap: () => _showPlaceholder(context, 'Help & Support'),
              ),
              _menuItem(
                context,
                icon: Icons.mail_outline,
                title: 'Contact us',
                onTap: () => _showPlaceholder(context, 'Contact us'),
              ),
              _menuItem(
                context,
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy policy',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PrivacyPolicyScreen(),
                  ),
                ),
              ),
              _logoutItem(context, state),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.navy,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null)
            Text(
              trailing,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _logoutItem(BuildContext context, AppState state) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: const Icon(Icons.logout, color: Colors.red),
      title: const Text(
        'Log out',
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        state.logout();
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        );
      },
    );
  }

  void _showPlaceholder(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature — coming soon')),
    );
  }
}
