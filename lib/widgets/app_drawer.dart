import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../routes/app_routes.dart';

// No underscore — public class so main_screen.dart can use it
class AppDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const AppDrawer({super.key, required this.scaffoldKey});

  void _close(BuildContext context) => Navigator.pop(context);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      width: MediaQuery.of(context).size.width * 0.82,
      child: Column(
        children: [
          _buildHeader(context),
          _buildStats(),
          Expanded(child: _buildMenu(context)),
          _buildLogout(context),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 24,
        right: 24,
        bottom: 24,
      ),
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Center(
                      child: Text(
                        'J',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Das Michl',
                      style:
                          AppTextStyles.h4White.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'johndummy@gmail.com',
                      style: AppTextStyles.captionWhite
                          .copyWith(fontSize: 11),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: Colors.white.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified_rounded,
                    color: AppColors.accent, size: 14),
                const SizedBox(width: 5),
                Text(
                  'Premium Member',
                  style: AppTextStyles.captionWhite.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      color: AppColors.primarySurface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatItem(value: '24', label: 'Visits'),
          Container(width: 1, height: 28, color: AppColors.border),
          _StatItem(value: '8', label: 'Doctors'),
          Container(width: 1, height: 28, color: AppColors.border),
          _StatItem(value: '16', label: 'Reviews'),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 12),
      children: [
        _DrawerSection(title: 'ACCOUNT'),
        _DrawerTile(
          icon: Icons.person_outline_rounded,
          label: 'My Profile',
          onTap: () {
            _close(context);
            Navigator.pushNamed(context, AppRoutes.profile);
          },
        ),
        _DrawerTile(
          icon: Icons.favorite_border_rounded,
          label: 'Favourite Doctors',
          badge: '3',
          onTap: () => _close(context),
        ),
        _DrawerTile(
          icon: Icons.history_rounded,
          label: 'Medical History',
          onTap: () => _close(context),
        ),
        _DrawerTile(
          icon: Icons.card_membership_outlined,
          label: 'Insurance Card',
          onTap: () => _close(context),
        ),
        const SizedBox(height: 8),
        _DrawerSection(title: 'GENERAL'),
        _DrawerTile(
          icon: Icons.settings_outlined,
          label: 'Settings',
          onTap: () {
            _close(context);
            Navigator.pushNamed(context, AppRoutes.settings);
          },
        ),
        _DrawerTile(
          icon: Icons.help_outline_rounded,
          label: 'Help & Support',
          onTap: () => _close(context),
        ),
        _DrawerTile(
          icon: Icons.privacy_tip_outlined,
          label: 'Privacy Policy',
          onTap: () => _close(context),
        ),
      ],
    );
  }

  Widget _buildLogout(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: OutlinedButton.icon(
        onPressed: () {
          HapticFeedback.lightImpact();
          _close(context);
          Navigator.pushNamedAndRemoveUntil(
              context, AppRoutes.login, (_) => false);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.error,
          side:
              BorderSide(color: AppColors.error.withOpacity(0.3)),
          minimumSize: const Size(double.infinity, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.logout_rounded, size: 18),
        label: Text(
          'Log Out',
          style: AppTextStyles.labelMd
              .copyWith(color: AppColors.error),
        ),
      ),
    );
  }
}

// ── Private helper widgets (private to this file only) ────────────────────────

class _StatItem extends StatelessWidget {
  final String value, label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style:
                AppTextStyles.h4.copyWith(color: AppColors.primary)),
        const SizedBox(height: 1),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _DrawerSection extends StatelessWidget {
  final String title;
  const _DrawerSection({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
      child: Text(
        title,
        style: AppTextStyles.overline
            .copyWith(color: AppColors.textTertiary),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? badge;

  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      horizontalTitleGap: 0,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Text(
          label,
          style: AppTextStyles.labelMd.copyWith(fontSize: 13),
        ),
      ),
      trailing: badge != null
          ? Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : const Icon(Icons.chevron_right_rounded,
              color: AppColors.textTertiary, size: 18),
    );
  }
}