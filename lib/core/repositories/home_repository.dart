import '../models/conversation_model.dart';

/// Home/Conversations repository interface
abstract class HomeRepository {
  /// Get all conversations
  Future<List<ConversationModel>> getConversations();

  /// Get conversation by ID
  Future<ConversationModel> getConversationById(String id);

  /// Create new conversation
  Future<ConversationModel> createConversation({
    required String name,
    required List<String> participantIds,
    bool isGroup = false,
  });

  /// Delete conversation
  Future<void> deleteConversation(String id);

  /// Mark conversation as read
  Future<void> markAsRead(String conversationId);
}
