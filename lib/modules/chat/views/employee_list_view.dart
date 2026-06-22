import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_app_bar.dart';

class EmployeeListView extends StatelessWidget {
  const EmployeeListView({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Mock Chat Channel List Architecture
    final mockChats = [
      {
        "name": "Tech Core Team",
        "message": "Alexander: Just pushed the final Leave Module refactoring upstream.",
        "time": "14:22",
        "unread_count": 3,
        "is_group": true,
        "is_typing": false,
        "avatar": "https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=150&auto=format&fit=crop&q=60",
      },
      {
        "name": "Sarah Jenkins (Manager)",
        "message": "is typing...",
        "time": "Now",
        "unread_count": 0,
        "is_group": false,
        "is_typing": true,
        "avatar": "https://i.imgur.com/yV96C6t.png",
      },
      {
        "name": "HR Announcements",
        "message": "📢 Please complete your compliance logs before the weekend.",
        "time": "09:15 AM",
        "unread_count": 0,
        "is_group": true,
        "is_typing": false,
        "avatar": "https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=150&auto=format&fit=crop&q=60",
      },
      {
        "name": "Prakash Bhai",
        "message": "Sent an attachment 📄",
        "time": "Yesterday",
        "unread_count": 0,
        "is_group": false,
        "is_typing": false,
        "avatar": "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=60",
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: "Workspace Messages",
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note_rounded, color: AppColors.textPrimary, size: 26),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- SEARCH QUERY PORTAL ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                hintText: "Search messages, teams, or logs...",
                hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary, size: 20),
                filled: true,
                fillColor: AppColors.cardBackground,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.divider.withOpacity(0.3)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.divider.withOpacity(0.3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1),
                ),
              ),
            ),
          ),

          // --- HORIZONTAL CHANNEL SEGMENT TYPE FILTER ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _buildSegmentTab("All Chats", isSelected: true),
                const SizedBox(width: 8),
                _buildSegmentTab("Channels", isSelected: false),
                const SizedBox(width: 8),
                _buildSegmentTab("Direct", isSelected: false),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // --- VERTICAL CHAT TILES CANVAS ---
          Expanded(
            child: ListView.separated(
              itemCount: mockChats.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final chat = mockChats[index];
                final bool isUnread = (chat['unread_count'] as int) > 0;
                final bool isTyping = chat['is_typing'] as bool;

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.divider.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      // Avatar Shell with Dynamic Online / Group Indicators
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: AppColors.background,
                            backgroundImage: NetworkImage(chat['avatar'] as String),
                          ),
                          if (chat['is_group'] as bool)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                child: const Icon(Icons.groups_rounded, size: 10, color: Colors.white),
                              ),
                            )
                          else if (index == 1) // Online mock anchor indicator
                            Positioned(
                              right: 2,
                              bottom: 2,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.cardBackground, width: 1.5),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 14),

                      // Core Text Metadata Blocks
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  chat['name'] as String,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 14.5,
                                    fontWeight: isUnread ? FontWeight.w700 : FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  chat['time'] as String,
                                  style: TextStyle(
                                    color: isUnread ? AppColors.primary : AppColors.textSecondary.withOpacity(0.7),
                                    fontSize: 11,
                                    fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              chat['message'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isTyping
                                    ? AppColors.secondary
                                    : (isUnread ? AppColors.textPrimary : AppColors.textSecondary),
                                fontSize: 13,
                                fontWeight: isTyping || isUnread ? FontWeight.w600 : FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Unread Badge Column
                      if (isUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            chat['unread_count'].toString(),
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentTab(String title, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : AppColors.divider.withOpacity(0.4)),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textSecondary,
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
        ),
      ),
    );
  }
}