import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/models/conversation_model.dart';
import '../../core/providers/home_provider.dart';
import '../../core/themes/app_colors.dart';
import '../../core/themes/app_typography.dart';
import '../../core/widgets/connectivity_banner.dart';
import '../../core/widgets/error_display.dart';
import '../../core/widgets/loading_indicator.dart';
import '../../core/widgets/user_avatar.dart';
import 'widgets/conversation_item.dart';

/// Home screen with conversation list
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversationsState = ref.watch(conversationsProvider);
    final translate = AppLocalizations.of(context)!;

    return ConnectivityScaffold(
      appBar: AppBar(
        title: Text(translate.messages),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Navigate to search
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // Show menu
            },
          ),
        ],
      ),
      body: _buildBody(context, ref, conversationsState),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to new conversation
        },
        child: const Icon(Icons.edit),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    ConversationsState state,
  ) {
    if (state.isLoading && state.conversations.isEmpty) {
      return const Center(child: LoadingIndicator());
    }

    if (state.errorMessage != null && state.conversations.isEmpty) {
      return ErrorDisplay(
        message: state.errorMessage!,
        onRetry: () => ref.read(conversationsProvider.notifier).refresh(),
      );
    }

    // Demo data for UI preview
    final demoConversations = [
      ConversationModel(
        id: '1',
        name: 'John Doe',
        lastMessage: 'Hey! How are you doing?',
        lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
        unreadCount: 2,
      ),
      ConversationModel(
        id: '2',
        name: 'Jane Smith',
        lastMessage: 'The meeting is scheduled for tomorrow',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
        unreadCount: 0,
      ),
      ConversationModel(
        id: '3',
        name: 'Team Flutter',
        lastMessage: 'Mike: Great work on the new feature!',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
        unreadCount: 5,
        isGroup: true,
      ),
      ConversationModel(
        id: '4',
        name: 'Alex Johnson',
        lastMessage: 'Thanks for the help!',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
        unreadCount: 0,
      ),
      ConversationModel(
        id: '5',
        name: 'Project Updates',
        lastMessage: 'Sarah: Let\'s sync up on Monday',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
        unreadCount: 12,
        isGroup: true,
      ),
    ];

    final conversations = state.conversations.isEmpty
        ? demoConversations
        : state.conversations;

    return RefreshIndicator(
      onRefresh: () => ref.read(conversationsProvider.notifier).refresh(),
      child: Column(
        children: [
          // Online users horizontal list
          _buildOnlineUsers(),
          const Divider(height: 1),
          // Conversations list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: conversations.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, indent: 84),
              itemBuilder: (context, index) {
                final conversation = conversations[index];
                return ConversationItem(
                  conversation: conversation,
                  onLongPress: () {
                    _showConversationOptions(context, ref, conversation);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnlineUsers() {
    // Demo online users
    final onlineUsers = ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: onlineUsers.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                UserAvatar(
                  name: onlineUsers[index],
                  size: 56,
                  showOnlineIndicator: true,
                  isOnline: true,
                ),
                const SizedBox(height: 4),
                Text(onlineUsers[index], style: AppTypography.labelSmall),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showConversationOptions(
    BuildContext context,
    WidgetRef ref,
    ConversationModel conversation,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.push_pin_outlined),
              title: const Text('Pin conversation'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: const Text('Mute notifications'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.archive_outlined),
              title: const Text('Archive'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: AppColors.error),
              title: const Text(
                'Delete',
                style: TextStyle(color: AppColors.error),
              ),
              onTap: () {
                Navigator.pop(context);
                ref
                    .read(conversationsProvider.notifier)
                    .deleteConversation(conversation.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
