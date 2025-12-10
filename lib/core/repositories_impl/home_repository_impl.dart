import '../services/network_service.dart';
import '../constants/api_endpoints.dart';
import '../models/conversation_model.dart';
import '../repositories/home_repository.dart';

/// Home repository implementation
class HomeRepositoryImpl implements HomeRepository {
  final NetworkService _networkService;

  HomeRepositoryImpl({required NetworkService networkService})
    : _networkService = networkService;

  @override
  Future<List<ConversationModel>> getConversations() async {
    final response = await _networkService.get(ApiEndpoints.conversations);
    final data = response.data as List;
    return data
        .map((e) => ConversationModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ConversationModel> getConversationById(String id) async {
    final response = await _networkService.get(
      '${ApiEndpoints.conversations}/$id',
    );
    return ConversationModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ConversationModel> createConversation({
    required String name,
    required List<String> participantIds,
    bool isGroup = false,
  }) async {
    final response = await _networkService.post(
      ApiEndpoints.conversations,
      data: {
        'name': name,
        'participant_ids': participantIds,
        'is_group': isGroup,
      },
    );
    return ConversationModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> deleteConversation(String id) async {
    await _networkService.delete('${ApiEndpoints.conversations}/$id');
  }

  @override
  Future<void> markAsRead(String conversationId) async {
    await _networkService.post(
      '${ApiEndpoints.conversations}/$conversationId/read',
    );
  }
}
