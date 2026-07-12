import 'package:flutter/material.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/core/widgets/notification_widget.dart';
class customHomeAppBar extends StatelessWidget {
  const customHomeAppBar({
    super.key,
    required this.userName,
    this.profileImageUrl,
  });

  final String userName;
  final String? profileImageUrl;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'صباح الخير !..';
    if (hour < 17) return 'مساء الخير !..';
    return 'مساء الخير !..';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const NotificationWidget(),
      trailing: CircleAvatar(
        radius: 24,
        backgroundColor: const Color(0xFFEEF8ED),
        backgroundImage: profileImageUrl != null && profileImageUrl!.isNotEmpty
            ? NetworkImage(profileImageUrl!)
            : null,
        child: profileImageUrl == null || profileImageUrl!.isEmpty
            ? const Icon(Icons.person, color: AppColors.primaryColor)
            : null,
      ),
      title: Text(
        _greeting,
        textAlign: TextAlign.right,
        style: TextStyles.regular16.copyWith(color: const Color(0xFF949D9E)),
      ),
      subtitle: Text(
        userName,
        textAlign: TextAlign.right,
        style: TextStyles.bold16,
      ),
    );
  }
}
