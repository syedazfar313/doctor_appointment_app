import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _messageOption = false;
  bool _callOption = true;
  bool _videoCallOption = false;
  bool _darkMode = false;
  bool _locationAccess = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Settings', style: AppTextStyles.h3),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMD),
        children: [
          _buildSection('Notifications', [
            _SettingTile(
              label: 'Notifications',
              icon: Icons.notifications_outlined,
              value: _notifications,
              onChanged: (v) => setState(() => _notifications = v),
            ),
            _SettingTile(
              label: 'Message Option',
              icon: Icons.chat_bubble_outline,
              value: _messageOption,
              onChanged: (v) => setState(() => _messageOption = v),
            ),
          ]),
          const SizedBox(height: 16),
          _buildSection('Communication', [
            _SettingTile(
              label: 'Call Option',
              icon: Icons.call_outlined,
              value: _callOption,
              onChanged: (v) => setState(() => _callOption = v),
            ),
            _SettingTile(
              label: 'Video Call Option',
              icon: Icons.videocam_outlined,
              value: _videoCallOption,
              onChanged: (v) => setState(() => _videoCallOption = v),
            ),
          ]),
          const SizedBox(height: 16),
          _buildSection('Preferences', [
            _SettingTile(
              label: 'Dark Mode',
              icon: Icons.dark_mode_outlined,
              value: _darkMode,
              onChanged: (v) => setState(() => _darkMode = v),
            ),
            _SettingTile(
              label: 'Location Access',
              icon: Icons.location_on_outlined,
              value: _locationAccess,
              onChanged: (v) => setState(() => _locationAccess = v),
            ),
          ]),
          const SizedBox(height: 16),
          _buildSection('Account', [
            _NavigationTile(
                label: 'Change Password', icon: Icons.lock_outline),
            _NavigationTile(
                label: 'Privacy Policy', icon: Icons.privacy_tip_outlined),
            _NavigationTile(
                label: 'Terms of Service',
                icon: Icons.description_outlined),
            _NavigationTile(
                label: 'Help & Support',
                icon: Icons.help_outline),
          ]),
          const SizedBox(height: 24),
          Center(
            child: Text('Version 1.0.0', style: AppTextStyles.caption),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(title, style: AppTextStyles.label.copyWith(color: AppColors.textSecondary)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
            boxShadow: [
              BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 3)),
            ],
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tiles.length,
            separatorBuilder: (_, __) =>
                const Divider(color: AppColors.divider, height: 1, indent: 56),
            itemBuilder: (_, i) => tiles[i],
          ),
        ),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingTile({
    required this.label,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18),
      ),
      title: Text(label, style: AppTextStyles.label),
      trailing: Transform.scale(
        scale: 0.8,
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primary,
          activeTrackColor: AppColors.primaryLight.withOpacity(0.4),
        ),
      ),
    );
  }
}

class _NavigationTile extends StatelessWidget {
  final String label;
  final IconData icon;

  const _NavigationTile({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18),
      ),
      title: Text(label, style: AppTextStyles.label),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textHint, size: 20),
      onTap: () {},
    );
  }
}
