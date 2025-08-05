import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/message.dart';

class ChatHistoryService {
  static const String _chatHistoryFolder = 'chat_history';

  static Future<Directory> _getChatHistoryDirectory() async {
    final directory = await getApplicationDocumentsDirectory();
    final chatDir = Directory('${directory.path}/$_chatHistoryFolder');
    if (!await chatDir.exists()) {
      await chatDir.create();
    }
    return chatDir;
  }

  static Future<File> _getUserChatFile(String userId) async {
    final directory = await _getChatHistoryDirectory();
    return File('${directory.path}/chat_$userId.json');
  }

  static Future<void> saveChatHistory(String userId, List<Message> messages) async {
    try {
      final file = await _getUserChatFile(userId);
      final messagesJson = messages.map((message) => message.toJson()).toList();
      await file.writeAsString(jsonEncode(messagesJson));
    } catch (e) {
      print('Error saving chat history: $e');
    }
  }

  static Future<List<Message>> loadChatHistory(String userId) async {
    try {
      final file = await _getUserChatFile(userId);
      if (!await file.exists()) {
        return [];
      }

      final contents = await file.readAsString();
      if (contents.isEmpty) {
        return [];
      }

      final List<dynamic> messagesJson = jsonDecode(contents);
      return messagesJson.map((json) => Message.fromJson(json)).toList();
    } catch (e) {
      print('Error loading chat history: $e');
      return [];
    }
  }

  static Future<void> clearChatHistory(String userId) async {
    try {
      final file = await _getUserChatFile(userId);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      print('Error clearing chat history: $e');
    }
  }

  static Future<void> clearAllChatHistory() async {
    try {
      final directory = await _getChatHistoryDirectory();
      if (await directory.exists()) {
        await directory.delete(recursive: true);
      }
    } catch (e) {
      print('Error clearing all chat history: $e');
    }
  }
}
