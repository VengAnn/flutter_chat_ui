import '../models/message_model.dart';

/// Chat repository interface
abstract class ChatRepository {
  /// Get messages for a conversation
  Future<List<MessageModel>> getMessages({
    required String conversationId,
    int? limit,
    String? beforeId,
  });

  /// Send a new message
  Future<MessageModel> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    String? replyToId,
  });

  /// Delete a message
  Future<void> deleteMessage(String messageId);

  /// Mark messages as read
  Future<void> markMessagesAsRead({
    required String conversationId,
    required List<String> messageIds,
  });

  /// Get message by ID
  Future<MessageModel> getMessageById(String messageId);
}
