import '../services/network_service.dart';
import '../constants/api_endpoints.dart';
import '../models/message_model.dart';
import '../repositories/chat_repository.dart';

/// Chat repository implementation
class ChatRepositoryImpl implements ChatRepository {
  final NetworkService _networkService;

  ChatRepositoryImpl({required NetworkService networkService})
    : _networkService = networkService;

  @override
  Future<List<MessageModel>> getMessages({
    required String conversationId,
    int? limit,
    String? beforeId,
  }) async {
    final queryParams = <String, dynamic>{
      'conversation_id': conversationId,
      if (limit != null) 'limit': limit,
      if (beforeId != null) 'before_id': beforeId,
    };

    final response = await _networkService.get(
      ApiEndpoints.messages,
      queryParameters: queryParams,
    );

    final data = response.data as List;
    return data
        .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<MessageModel> sendMessage({
    required String conversationId,
    required String content,
    MessageType type = MessageType.text,
    String? replyToId,
  }) async {
    final response = await _networkService.post(
      ApiEndpoints.messages,
      data: {
        'conversation_id': conversationId,
        'content': content,
        'type': type.name,
        if (replyToId != null) 'reply_to_id': replyToId,
      },
    );

    return MessageModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    await _networkService.delete('${ApiEndpoints.messages}/$messageId');
  }

  @override
  Future<void> markMessagesAsRead({
    required String conversationId,
    required List<String> messageIds,
  }) async {
    await _networkService.post(
      '${ApiEndpoints.messages}/read',
      data: {'conversation_id': conversationId, 'message_ids': messageIds},
    );
  }

  @override
  Future<MessageModel> getMessageById(String messageId) async {
    final response = await _networkService.get(
      '${ApiEndpoints.messages}/$messageId',
    );
    return MessageModel.fromJson(response.data as Map<String, dynamic>);
  }
}
