enum NotificationCategory { policy, personal, holiday, system, leaves }

class NotificationItem {
  final String id;
  final String title;
  final String description;
  final String timeAgo;
  final bool isUnread;
  final NotificationCategory category;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.isUnread,
    required this.category,
  });
}