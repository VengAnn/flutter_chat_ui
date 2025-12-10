import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/message_model.dart';
import '../repositories/chat_repository.dart';
import '../repositories_impl/chat_repository_impl.dart';
import 'service_providers.dart';

/// Chat repository provider
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(networkService: ref.read(networkServiceProvider));
});

/// Chat state
class ChatState {
  final List<MessageModel> messages;
  final bool isLoading;
  final bool isSending;
  final String? errorMessage;
  final bool hasMore;

  const ChatState({
    this.messages = const [],
    this.isLoading = false,
    this.isSending = false,
    this.errorMessage,
    this.hasMore = true,
  });

  ChatState copyWith({
    List<MessageModel>? messages,
    bool? isLoading,
    bool? isSending,
    String? errorMessage,
    bool? hasMore,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      isSending: isSending ?? this.isSending,
      errorMessage: errorMessage,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

/// Chat provider family (one per conversation)
final chatProvider =
    StateNotifierProvider.family<ChatNotifier, ChatState, String>((
      ref,
      conversationId,
    ) {
      return ChatNotifier(ref.read(chatRepositoryProvider), conversationId);
    });

/// Chat state notifier
class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepository _repository;
  final String conversationId;
  static const int _pageSize = 20;

  ChatNotifier(this._repository, this.conversationId)
    : super(const ChatState()) {
    loadMessages();
  }

  /// Load initial messages
  Future<void> loadMessages() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final messages = await _repository.getMessages(
        conversationId: conversationId,
        limit: _pageSize,
      );
      state = state.copyWith(
        messages: messages,
        isLoading: false,
        hasMore: messages.length >= _pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  /// Load more messages (pagination)
  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore || state.messages.isEmpty) return;

    state = state.copyWith(isLoading: true);
    try {
      final oldestMessage = state.messages.last;
      final messages = await _repository.getMessages(
        conversationId: conversationId,
        limit: _pageSize,
        beforeId: oldestMessage.id,
      );
      state = state.copyWith(
        messages: [...state.messages, ...messages],
        isLoading: false,
        hasMore: messages.length >= _pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  /// Send a message
  Future<void> sendMessage(String content, {String? replyToId}) async {
    if (content.trim().isEmpty) return;

    state = state.copyWith(isSending: true);

    // Optimistic update
    final tempMessage = MessageModel(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: 'current_user', // Replace with actual user ID
      content: content,
      createdAt: DateTime.now(),
      status: MessageStatus.sending,
      replyToId: replyToId,
    );

    state = state.copyWith(messages: [tempMessage, ...state.messages]);

    try {
      final message = await _repository.sendMessage(
        conversationId: conversationId,
        content: content,
        replyToId: replyToId,
      );

      // Replace temp message with real one
      final updatedMessages = state.messages
          .map((m) => m.id == tempMessage.id ? message : m)
          .toList();

      state = state.copyWith(messages: updatedMessages, isSending: false);
    } catch (e) {
      // Mark message as failed
      final updatedMessages = state.messages
          .map(
            (m) => m.id == tempMessage.id
                ? m.copyWith(status: MessageStatus.failed)
                : m,
          )
          .toList();

      state = state.copyWith(
        messages: updatedMessages,
        isSending: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Delete a message
  Future<void> deleteMessage(String messageId) async {
    try {
      await _repository.deleteMessage(messageId);
      final updatedMessages = state.messages
          .where((m) => m.id != messageId)
          .toList();
      state = state.copyWith(messages: updatedMessages);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  /// Retry sending a failed message
  Future<void> retryMessage(String messageId) async {
    final message = state.messages.firstWhere((m) => m.id == messageId);
    await deleteMessage(messageId);
    await sendMessage(message.content, replyToId: message.replyToId);
  }

  /// Add a new message (e.g., from websocket)
  void addMessage(MessageModel message) {
    if (!state.messages.any((m) => m.id == message.id)) {
      state = state.copyWith(messages: [message, ...state.messages]);
    }
  }
}
