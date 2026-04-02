import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import '../models/models.dart' as app_models;
import '../utils/mock_data.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        shadowColor: Colors.black12,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Notification Center', style: AppTextStyles.h3),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Clear All',
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.primary),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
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
              labelStyle: AppTextStyles.label,
              unselectedLabelStyle: AppTextStyles.bodyMedium,
              dividerColor: Colors.transparent,
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.notifications_outlined, size: 16),
                      const SizedBox(width: 6),
                      const Text('Notifications'),
                      const SizedBox(width: 4),
                      _Badge(
                          count: MockData.notifications
                              .where((n) => !n.isRead)
                              .length),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.warning_amber_rounded, size: 16),
                      const SizedBox(width: 6),
                      const Text('Alerts'),
                      const SizedBox(width: 4),
                      _Badge(count: 2, color: AppColors.error),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _NotificationsTab(),
          const _AlertsTab(),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final int count;
  final Color color;

  const _Badge({required this.count, this.color = AppColors.accent});

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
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

class _NotificationsTab extends StatelessWidget {
  final _notifications = MockData.notifications;

  @override
  Widget build(BuildContext context) {
    final today = _notifications.where((n) => !n.isRead).toList();
    final yesterday = _notifications.where((n) => n.isRead).toList();

    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingMD),
      children: [
        if (today.isNotEmpty) ...[
          _SectionLabel(label: 'Aaj'),
          ...today.map((n) => _NotificationTile(notification: n)),
        ],
        if (yesterday.isNotEmpty) ...[
          const SizedBox(height: 8),
          _SectionLabel(label: 'Kal'),
          ...yesterday.map((n) => _NotificationTile(notification: n)),
        ],
      ],
    );
  }
}

class _AlertsTab extends StatelessWidget {
  const _AlertsTab();

  @override
  Widget build(BuildContext context) {
    final alerts = [
      _AlertData(
        title: 'Blood Pressure Alert',
        body: 'Aapka blood pressure high hai. Foran doctor se rabta karein.',
        time: '10 mins pehle',
        severity: AlertSeverity.high,
      ),
      _AlertData(
        title: 'Dawai Miss Ho Gayi',
        body: 'Aap ne aaj subah ki dawai nahi li. Abhi lein.',
        time: '1 ghanta pehle',
        severity: AlertSeverity.medium,
      ),
      _AlertData(
        title: 'Lab Results Ready',
        body: 'Aapki blood test ki report tayyar hai. Clinic se le jayein.',
        time: '3 ghante pehle',
        severity: AlertSeverity.low,
      ),
      _AlertData(
        title: 'Appointment Reminder',
        body: 'Kal Dr. Ayesha Raza ke saath 10 baje appointment hai.',
        time: 'Kal',
        severity: AlertSeverity.low,
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingMD),
      itemCount: alerts.length,
      itemBuilder: (_, i) => _AlertTile(alert: alerts[i]),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(label,
          style: AppTextStyles.label
              .copyWith(color: AppColors.textSecondary)),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final app_models.Notification notification;

  const _NotificationTile({required this.notification});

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
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: notification.isRead
            ? AppColors.cardBackground
            : AppColors.primary.withOpacity(0.04),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        border: Border.all(
          color: notification.isRead
              ? AppColors.divider
              : AppColors.primary.withOpacity(0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _iconColor.withOpacity(0.12),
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
                      child: Text(notification.title,
                          style: AppTextStyles.label
                              .copyWith(fontSize: 13)),
                    ),
                    Text(notification.time,
                        style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  notification.body,
                  style: AppTextStyles.bodySmall,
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
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

enum AlertSeverity { high, medium, low }

class _AlertData {
  final String title;
  final String body;
  final String time;
  final AlertSeverity severity;

  _AlertData({
    required this.title,
    required this.body,
    required this.time,
    required this.severity,
  });
}

class _AlertTile extends StatelessWidget {
  final _AlertData alert;

  const _AlertTile({required this.alert});

  Color get _color {
    switch (alert.severity) {
      case AlertSeverity.high:
        return AppColors.error;
      case AlertSeverity.medium:
        return AppColors.warning;
      case AlertSeverity.low:
        return AppColors.info;
    }
  }

  String get _label {
    switch (alert.severity) {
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
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        border: Border.all(color: _color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: _color.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                Icon(Icons.warning_rounded, color: _color, size: 22),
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
                          style: AppTextStyles.label
                              .copyWith(fontSize: 13)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: _color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _label,
                        style: TextStyle(
                          color: _color,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(alert.body,
                    style: AppTextStyles.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Text(alert.time,
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.textHint)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}