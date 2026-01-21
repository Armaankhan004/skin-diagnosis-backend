import 'package:flutter/foundation.dart';
import '../../data/models/smart_auditor_message_model.dart';
import '../../data/datasources/smart_auditor_data_source.dart';

class SmartAuditorProvider extends ChangeNotifier {
  final SmartAuditorDataSource dataSource;

  SmartAuditorProvider({required this.dataSource});

  final List<SmartAuditorMessageModel> _messages = [
    const SmartAuditorMessageModel(
      type: 'welcome',
      message: "Welcome to our Smart Ledger's AI Auditor!\nHow can I assist you with your financial inquiries today?",
    ),
  ];

  List<SmartAuditorMessageModel> get messages => List.unmodifiable(_messages);

  bool _isTyping = false;
  bool get isTyping => _isTyping;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(SmartAuditorMessageModel.user(text));
    _isTyping = true;
    notifyListeners();

    try {
      final response = await dataSource.getResponse(text);
      _messages.add(response);
    } catch (e) {
      // Handle error gracefully
      _messages.add(SmartAuditorMessageModel.aiMessage("Sorry, something went wrong."));
    } finally {
      _isTyping = false;
      notifyListeners();
    }
  }
}
