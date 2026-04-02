import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import '../models/models.dart' as app_models;
import '../utils/mock_data.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Local mutable copy so we can mark as read
  late List<app_models.Notification> _notifications;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // Deep-copy so mutations don't affect MockData
    _notifications = MockData.notifications
        .map((n) => app_models.Notification(
              id: n.id,
              title: n.title,
              body: n.body,
              time: n.time,
              isRead: n.isRead,
              type: n.type,
            ))
        .toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _markAllRead() {
    HapticFeedback.lightImpact();
    setState(() {
      _notifications = _notifications
          .map((n) => app_models.Notification(
                id: n.id,
                title: n.title,
                body: n.body,
                time: n.time,
                isRead: true,
                type: n.type,
              ))
          .toList();
    });
  }

  void _markOneRead(String id) {
    setState(() {
      _notifications = _notifications.map((n) {
        if (n.id == id) {
          return app_models.Notification(
            id: n.id,
            title: n.title,
            body: n.body,
            time: n.time,
            isRead: true,
            type: n.type,
          );
        }
        return n;
      }).toList();
    });
  }

  int get _unreadCount =>
      _notifications.where((n) => !n.isRead).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Notifications', style: AppTextStyles.h3),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Mark all read',
                style: AppTextStyles.labelMd
                    .copyWith(color: AppColors.primary),
              ),
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: AppTextStyles.labelMd,
                dividerColor: Colors.transparent,
                padding: const EdgeInsets.all(3),
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                            Icons.notifications_outlined,
                            size: 15),
                        const SizedBox(width: 5),
                        const Text('Notifications'),
                        if (_unreadCount > 0) ...[
                          const SizedBox(width: 5),
                          _Chip(count: _unreadCount),
                        ],
                      ],
                    ),
                  ),
                  const Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning_amber_rounded, size: 15),
                        SizedBox(width: 5),
                        Text('Alerts'),
                        SizedBox(width: 5),
                        _Chip(count: 2, color: AppColors.error),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _NotifTab(
            notifications: _notifications,
            onTap: _markOneRead,
          ),
          const _AlertTab(),
        ],
      ),
    );
  }
}

// ── Chip ──────────────────────────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  final int count;
  final Color color;

  const _Chip({required this.count, this.color = AppColors.accent});

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ── Notifications Tab ─────────────────────────────────────────────────────────
class _NotifTab extends StatelessWidget {
  final List<app_models.Notification> notifications;
  final void Function(String id) onTap;

  const _NotifTab(
      {required this.notifications, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final today = notifications.where((n) => !n.isRead).toList();
    final old = notifications.where((n) => n.isRead).toList();

    if (notifications.isEmpty) {
      return const _EmptyState(
        icon: Icons.notifications_off_outlined,
        title: 'No notifications',
        subtitle: 'You\'re all caught up!',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingMD),
      children: [
        if (today.isNotEmpty) ...[
          _GroupLabel('New'),
          const SizedBox(height: 8),
          ...today.map((n) => _NotifTile(
                notification: n,
                onTap: () => onTap(n.id),
              )),
          const SizedBox(height: 8),
        ],
        if (old.isNotEmpty) ...[
          _GroupLabel('Earlier'),
          const SizedBox(height: 8),
          ...old.map((n) => _NotifTile(
                notification: n,
                onTap: () => onTap(n.id),
              )),
        ],
      ],
    );
  }
}

// ── Alerts Tab ────────────────────────────────────────────────────────────────
class _AlertTab extends StatelessWidget {
  const _AlertTab();

  @override
  Widget build(BuildContext context) {
    final alerts = [
      _AlertData(
        title: 'Blood Pressure Alert',
        body:
            'Aapka BP high hai. Foran doctor se rabta karein aur aaraam karein.',
        time: '10 min ago',
        sev: AlertSeverity.high,
      ),
      _AlertData(
        title: 'Missed Medication',
        body:
            'Aap ne subah ki dawai nahi li. Khana kha kar abhi le lein.',
        time: '1 hour ago',
        sev: AlertSeverity.medium,
      ),
      _AlertData(
        title: 'Lab Results Ready',
        body:
            'Aapki blood test ki report tayyar hai. Clinic se le jayein.',
        time: '3 hours ago',
        sev: AlertSeverity.low,
      ),
      _AlertData(
        title: 'Appointment Tomorrow',
        body:
            'Reminder: Dr. Ayesha Raza ke saath kal subah 10 baje appointment hai.',
        time: 'Yesterday',
        sev: AlertSeverity.low,
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingMD),
      itemCount: alerts.length,
      itemBuilder: (_, i) => _AlertTile(alert: alerts[i]),
    );
  }
}

// ── Group Label ───────────────────────────────────────────────────────────────
class _GroupLabel extends StatelessWidget {
  final String text;
  const _GroupLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: AppTextStyles.overline
          .copyWith(color: AppColors.textTertiary),
    );
  }
}

// ── Notification Tile ─────────────────────────────────────────────────────────
class _NotifTile extends StatelessWidget {
  final app_models.Notification notification;
  final VoidCallback onTap;

  const _NotifTile({required this.notification, required this.onTap});

  Color get _iconColor {
    switch (notification.type) {
      case app_models.NotificationType.reminder:
        return AppColors.primary;
      case app_models.NotificationType.message:
        return AppColors.accent;
      case app_models.NotificationType.alert:
        return AppColors.error;
    }
    return AppColors.primary;
  }

  IconData get _icon {
    switch (notification.type) {
      case app_models.NotificationType.reminder:
        return Icons.alarm_rounded;
      case app_models.NotificationType.message:
        return Icons.chat_bubble_rounded;
      case app_models.NotificationType.alert:
        return Icons.warning_rounded;
    }
    return Icons.notifications_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
        // Show detail bottom sheet
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) =>
              _NotifDetailSheet(notification: notification),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: notification.isRead
              ? AppColors.cardBackground
              : AppColors.primarySurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: notification.isRead
                ? AppColors.border
                : AppColors.primary.withOpacity(0.2),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_icon, color: _iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: AppTextStyles.h5.copyWith(
                            fontSize: 13,
                            fontWeight: notification.isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(notification.time,
                          style: AppTextStyles.caption),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    notification.body,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontSize: 12,
                      color: notification.isRead
                          ? AppColors.textTertiary
                          : AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (!notification.isRead) ...[
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 4),
                decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Notification Detail Bottom Sheet ─────────────────────────────────────────
class _NotifDetailSheet extends StatelessWidget {
  final app_models.Notification notification;

  const _NotifDetailSheet({required this.notification});

  Color get _iconColor {
    switch (notification.type) {
      case app_models.NotificationType.reminder:
        return AppColors.primary;
      case app_models.NotificationType.message:
        return AppColors.accent;
      case app_models.NotificationType.alert:
        return AppColors.error;
    }
    return AppColors.primary;
  }

  IconData get _icon {
    switch (notification.type) {
      case app_models.NotificationType.reminder:
        return Icons.alarm_rounded;
      case app_models.NotificationType.message:
        return Icons.chat_bubble_rounded;
      case app_models.NotificationType.alert:
        return Icons.warning_rounded;
    }
    return Icons.notifications_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: _iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(_icon, color: _iconColor, size: 28),
          ),
          const SizedBox(height: 16),
          Text(notification.title,
              style: AppTextStyles.h3,
              textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            notification.time,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              notification.body,
              style: AppTextStyles.bodyMd.copyWith(height: 1.6),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Got it', style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Alert Tile ────────────────────────────────────────────────────────────────
enum AlertSeverity { high, medium, low }

class _AlertData {
  final String title, body, time;
  final AlertSeverity sev;
  _AlertData(
      {required this.title,
      required this.body,
      required this.time,
      required this.sev});
}

class _AlertTile extends StatelessWidget {
  final _AlertData alert;
  const _AlertTile({required this.alert});

  Color get _c {
    switch (alert.sev) {
      case AlertSeverity.high:
        return AppColors.error;
      case AlertSeverity.medium:
        return AppColors.warning;
      case AlertSeverity.low:
        return AppColors.info;
    }
  }

  String get _lbl {
    switch (alert.sev) {
      case AlertSeverity.high:
        return 'HIGH';
      case AlertSeverity.medium:
        return 'MEDIUM';
      case AlertSeverity.low:
        return 'LOW';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => _AlertDetailSheet(alert: alert, color: _c),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _c.withOpacity(0.25)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _c.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.warning_rounded, color: _c, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(alert.title,
                            style: AppTextStyles.h5
                                .copyWith(fontSize: 13)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: _c.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(_lbl,
                            style: TextStyle(
                                color: _c,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(alert.body,
                      style: AppTextStyles.bodyMd
                          .copyWith(fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 5),
                  Text(alert.time, style: AppTextStyles.caption),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textTertiary, size: 18),
          ],
        ),
      ),
    );
  }
}

// ── Alert Detail Sheet ────────────────────────────────────────────────────────
class _AlertDetailSheet extends StatelessWidget {
  final _AlertData alert;
  final Color color;

  const _AlertDetailSheet(
      {required this.alert, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.warning_rounded, color: color, size: 28),
          ),
          const SizedBox(height: 16),
          Text(alert.title,
              style: AppTextStyles.h3,
              textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(alert.time, style: AppTextStyles.caption),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: Text(
              alert.body,
              style: AppTextStyles.bodyMd.copyWith(height: 1.6),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Dismiss',
                      style: AppTextStyles.button
                          .copyWith(color: AppColors.primary)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    minimumSize: const Size(0, 48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Take Action',
                      style: AppTextStyles.button),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState(
      {required this.icon,
      required this.title,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppColors.surfaceLight,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 32, color: AppColors.textTertiary),
          ),
          const SizedBox(height: 16),
          Text(title, style: AppTextStyles.h4),
          const SizedBox(height: 6),
          Text(subtitle, style: AppTextStyles.bodyMd),
        ],
      ),
    );
  }
}