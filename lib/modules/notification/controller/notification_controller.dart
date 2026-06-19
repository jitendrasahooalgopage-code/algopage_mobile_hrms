import 'package:get/get.dart';
import '../model/notification_model.dart';

class NotificationsController extends GetxController {
  final selectedFilter = "All".obs;
  final notifications = <NotificationItem>[].obs;

  final List<String> filters = ["All", "Announcements", "Personal", "Leaves"];

  @override
  void onInit() {
    super.onInit();
    _loadMockNotifications();
  }

  void changeFilter(String filter) {
    selectedFilter.value = filter;
  }

  void markAllAsRead() {
    notifications.value = notifications.map((n) {
      return NotificationItem(
        id: n.id,
        title: n.title,
        description: n.description,
        timeAgo: n.timeAgo,
        isUnread: false,
        category: n.category,
      );
    }).toList();
  }

  List<NotificationItem> get filteredNotifications {
    if (selectedFilter.value == "All") return notifications;
    if (selectedFilter.value == "Announcements") {
      return notifications.where((n) => n.category == NotificationCategory.policy || n.category == NotificationCategory.holiday).toList();
    }
    if (selectedFilter.value == "Personal") {
      return notifications.where((n) => n.category == NotificationCategory.personal).toList();
    }
    if (selectedFilter.value == "Leaves") {
      return notifications.where((n) => n.category == NotificationCategory.leaves).toList();
    }
    return notifications;
  }

  void _loadMockNotifications() {
    notifications.assignAll([
      const NotificationItem(
        id: "1",
        title: "New Remote Work Policy",
        description: "The company has updated the remote work guidelines effective from next...",
        timeAgo: "10m ago",
        isUnread: true,
        category: NotificationCategory.policy,
      ),
      const NotificationItem(
        id: "2",
        title: "Salary Credited",
        description: "Your salary for the month of October has been processed and credited to your registered bank account.",
        timeAgo: "2h ago",
        isUnread: false,
        category: NotificationCategory.personal,
      ),
      const NotificationItem(
        id: "3",
        title: "Upcoming Public Holiday",
        description: "Reminder: The office will remain closed on Friday for the regional festival celebration. Enjoy your long weekend!",
        timeAgo: "5h ago",
        isUnread: true,
        category: NotificationCategory.holiday,
      ),
      const NotificationItem(
        id: "4",
        title: "Leave Request Approved",
        description: "Your casual leave request for November 12th has been approved by your reporting manager.",
        timeAgo: "Yesterday",
        isUnread: false,
        category: NotificationCategory.personal,
      ),
      const NotificationItem(
        id: "5",
        title: "Security Alert",
        description: "A new login was detected from a Chrome browser on Windows in San Francisco, CA. If this wasn't you, change your password.",
        timeAgo: "2 days ago",
        isUnread: false,
        category: NotificationCategory.system,
      ),
    ]);
  }
}