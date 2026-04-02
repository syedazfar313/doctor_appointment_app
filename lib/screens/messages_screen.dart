import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
//import '../constants/app_constants.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';
import '../routes/app_routes.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = MockData.messages;
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: canPop
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textPrimary, size: 20),
                onPressed: () => Navigator.pop(context),
              )
            : Builder(
                builder: (ctx) => IconButton(
                  icon: const Icon(Icons.menu_rounded,
                      color: AppColors.textPrimary),
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                ),
              ),
        title: Text('Messages', style: AppTextStyles.h3),
        actions: [
          IconButton(
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.search_rounded,
                  color: AppColors.textPrimary, size: 18),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.edit_outlined,
                  color: AppColors.textPrimary, size: 18),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Online Doctors',
                    style: AppTextStyles.label.copyWith(
                        color: AppColors.textSecondary, fontSize: 12)),
                const SizedBox(height: 10),
                SizedBox(
                  height: 74,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockData.messages.length,
                    itemBuilder: (_, i) {
                      final msg = MockData.messages[i];
                      return _OnlineAvatar(name: msg.senderName);
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.divider, height: 1),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 4),
              itemCount: messages.length,
              separatorBuilder: (_, __) => const Divider(
                  color: AppColors.divider, height: 1, indent: 76),
              itemBuilder: (_, i) => _MessageTile(
                message: messages[i],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.chat,
                  arguments: {
                    'doctorName': messages[i].senderName,
                    'doctorSpecialty': 'Specialist',
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnlineAvatar extends StatelessWidget {
  final String name;

  const _OnlineAvatar({required this.name});

  @override
  Widget build(BuildContext context) {
    final initials = name.split(' ').last[0];
    return Container(
      margin: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.surfaceLight,
                child: Text(initials,
                    style: AppTextStyles.h4
                        .copyWith(color: AppColors.primary)),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            name.split(' ').last,
            style: AppTextStyles.caption.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  final Message message;
  final VoidCallback onTap;

  const _MessageTile({required this.message, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      onTap: onTap,
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.surfaceLight,
            child: Text(
              message.senderName.split(' ').last[0],
              style: AppTextStyles.h4.copyWith(color: AppColors.primary),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
      title: Text(message.senderName, style: AppTextStyles.label),
      subtitle: Text(
        message.lastMessage,
        style: AppTextStyles.bodySmall,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(message.time, style: AppTextStyles.caption),
          const SizedBox(height: 5),
          if (message.unreadCount > 0)
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${message.unreadCount}',
                  style: AppTextStyles.caption
                      .copyWith(color: Colors.white, fontSize: 10),
                ),
              ),
            )
          else
            const Icon(Icons.done_all_rounded,
                color: AppColors.primary, size: 16),
        ],
      ),
    );
  }
}