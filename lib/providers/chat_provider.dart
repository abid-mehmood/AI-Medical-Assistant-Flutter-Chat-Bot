import 'package:flutter/foundation.dart';
import '../models/message.dart';
import '../services/gemini_service.dart';
import '../services/chat_history_service.dart';

class ChatProvider extends ChangeNotifier {
  final List<Message> _messages = [];
  final GeminiService _geminiService = GeminiService();
  bool _isLoading = false;
  String? _currentUserId;

  List<Message> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;

  void addMessage(Message message) {
    _messages.add(message);
    notifyListeners();
    _saveChatHistory();
  }

  Future<void> loadChatHistory(String userId) async {
    _currentUserId = userId;
    try {
      final history = await ChatHistoryService.loadChatHistory(userId);
      _messages.clear();
      _messages.addAll(history);
      notifyListeners();
    } catch (e) {
      print('Error loading chat history: $e');
    }
  }

  Future<void> _saveChatHistory() async {
    if (_currentUserId != null) {
      try {
        await ChatHistoryService.saveChatHistory(_currentUserId!, _messages);
      } catch (e) {
        print('Error saving chat history: $e');
      }
    }
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty) return;

    // Add user message
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );

    addMessage(userMessage);
    _isLoading = true;
    notifyListeners();

    try {
      // Get AI response
      final response = await _geminiService.getMedicalAdvice(content);

      final aiMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: response,
        isUser: false,
        timestamp: DateTime.now(),
      );

      addMessage(aiMessage);
    } catch (e) {
      final errorMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: 'Sorry, I encountered an error: ${e.toString()}',
        isUser: false,
        timestamp: DateTime.now(),
      );

      addMessage(errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearChat() async {
    _messages.clear();
    notifyListeners();
    if (_currentUserId != null) {
      await ChatHistoryService.clearChatHistory(_currentUserId!);
    }
  }

  void logout() {
    _messages.clear();
    _currentUserId = null;
    notifyListeners();
  }
}
