import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/models/message_model.dart';
import '../../core/providers/chat_provider.dart';
import '../../core/themes/app_colors.dart';
import '../../core/widgets/connectivity_banner.dart';
import '../../core/widgets/error_display.dart';
import '../../core/widgets/loading_indicator.dart';
import '../../core/widgets/user_avatar.dart';
import 'widgets/chat_input.dart';
import 'widgets/message_bubble.dart';

/// Chat screen
class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;

  const ChatScreen({super.key, required this.conversationId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(chatProvider(widget.conversationId).notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProvider(widget.conversationId));

    // Demo messages for UI preview
    final demoMessages = [
      MessageModel(
        id: '1',
        conversationId: widget.conversationId,
        senderId: 'other',
        content: 'Hey! How are you?',
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '2',
        conversationId: widget.conversationId,
        senderId: 'me',
        content: 'I\'m doing great! Just finished the new chat UI.',
        createdAt: DateTime.now().subtract(const Duration(minutes: 28)),
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '3',
        conversationId: widget.conversationId,
        senderId: 'other',
        content: 'That sounds amazing! Can\'t wait to see it 🎉',
        createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '4',
        conversationId: widget.conversationId,
        senderId: 'me',
        content: 'Thanks! It has a clean architecture with Riverpod.',
        createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
        status: MessageStatus.delivered,
      ),
      MessageModel(
        id: '5',
        conversationId: widget.conversationId,
        senderId: 'other',
        content: 'Nice! Is it easy to scale?',
        createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
        status: MessageStatus.read,
      ),
      MessageModel(
        id: '6',
        conversationId: widget.conversationId,
        senderId: 'me',
        content:
            'Absolutely! The folder structure follows a clean architecture approach.',
        createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
        status: MessageStatus.sent,
      ),
    ];

    final messages = chatState.messages.isEmpty
        ? demoMessages
        : chatState.messages;
    final translate = AppLocalizations.of(context)!;

    return ConnectivityScaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const UserAvatar(
              name: 'John Doe',
              size: 40,
              showOnlineIndicator: true,
              isOnline: true,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('John Doe', style: TextStyle(fontSize: 16)),
                  Text(
                    translate.online,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.online,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam_outlined),
            onPressed: () {},
          ),
          IconButton(icon: const Icon(Icons.call_outlined), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => _showChatOptions(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(child: _buildMessagesList(context, chatState, messages)),
          // Input
          ChatInput(
            onSend: (message) {
              ref
                  .read(chatProvider(widget.conversationId).notifier)
                  .sendMessage(message);
            },
            isLoading: chatState.isSending,
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesList(
    BuildContext context,
    ChatState state,
    List<MessageModel> messages,
  ) {
    if (state.isLoading && messages.isEmpty) {
      return const Center(child: LoadingIndicator());
    }

    if (state.errorMessage != null && messages.isEmpty) {
      return ErrorDisplay(
        message: state.errorMessage!,
        onRetry: () => ref
            .read(chatProvider(widget.conversationId).notifier)
            .loadMessages(),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: messages.length + (state.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (state.isLoading && index == messages.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: LoadingIndicator(size: 24),
            ),
          );
        }

        final message = messages[index];
        final isMe =
            message.senderId == 'me' || message.senderId == 'current_user';

        // Determine if we should show the tail
        final showTail =
            index == 0 || messages[index - 1].senderId != message.senderId;

        return MessageBubble(
          message: message,
          isMe: isMe,
          showTail: showTail,
          onLongPress: () => _showMessageOptions(context, message),
        );
      },
    );
  }

  void _showMessageOptions(BuildContext context, MessageModel message) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.reply_outlined),
              title: const Text('Reply'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.copy_outlined),
              title: const Text('Copy'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.forward_outlined),
              title: const Text('Forward'),
              onTap: () => Navigator.pop(context),
            ),
            if (message.senderId == 'me' ||
                message.senderId == 'current_user') ...[
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Edit'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: AppColors.error,
                ),
                title: const Text(
                  'Delete',
                  style: TextStyle(color: AppColors.error),
                ),
                onTap: () {
                  Navigator.pop(context);
                  ref
                      .read(chatProvider(widget.conversationId).notifier)
                      .deleteMessage(message.id);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showChatOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.search),
              title: const Text('Search in chat'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.wallpaper_outlined),
              title: const Text('Change wallpaper'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: const Text('Mute notifications'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.block_outlined, color: AppColors.error),
              title: const Text(
                'Block',
                style: TextStyle(color: AppColors.error),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
