import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/conversation_model.dart';
import '../repositories/home_repository.dart';
import '../repositories_impl/home_repository_impl.dart';
import 'service_providers.dart';

/// Home repository provider
final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(networkService: ref.read(networkServiceProvider));
});

/// Conversations state
class ConversationsState {
  final List<ConversationModel> conversations;
  final bool isLoading;
  final String? errorMessage;

  const ConversationsState({
    this.conversations = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  ConversationsState copyWith({
    List<ConversationModel>? conversations,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ConversationsState(
      conversations: conversations ?? this.conversations,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// Conversations provider
final conversationsProvider =
    StateNotifierProvider<ConversationsNotifier, ConversationsState>((ref) {
      return ConversationsNotifier(ref.read(homeRepositoryProvider));
    });

/// Conversations notifier
class ConversationsNotifier extends StateNotifier<ConversationsState> {
  final HomeRepository _repository;

  ConversationsNotifier(this._repository) : super(const ConversationsState()) {
    loadConversations();
  }

  /// Load all conversations
  Future<void> loadConversations() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final conversations = await _repository.getConversations();
      state = state.copyWith(conversations: conversations, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  /// Refresh conversations
  Future<void> refresh() async {
    await loadConversations();
  }

  /// Mark conversation as read
  Future<void> markAsRead(String conversationId) async {
    try {
      await _repository.markAsRead(conversationId);
      final updated = state.conversations.map((c) {
        if (c.id == conversationId) {
          return c.copyWith(unreadCount: 0);
        }
        return c;
      }).toList();
      state = state.copyWith(conversations: updated);
    } catch (e) {
      // Handle error silently or show snackbar
    }
  }

  /// Delete conversation
  Future<void> deleteConversation(String conversationId) async {
    try {
      await _repository.deleteConversation(conversationId);
      final updated = state.conversations
          .where((c) => c.id != conversationId)
          .toList();
      state = state.copyWith(conversations: updated);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }
}
