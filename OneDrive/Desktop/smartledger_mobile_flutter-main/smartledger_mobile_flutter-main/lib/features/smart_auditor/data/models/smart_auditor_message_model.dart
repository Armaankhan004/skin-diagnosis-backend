
class SmartAuditorMessageModel {
  final String type; // 'welcome', 'user', 'ai_response', 'ai_message'
  final String? message;
  final String? headline;
  final String? highlight;
  final String? body;

  const SmartAuditorMessageModel({
    required this.type,
    this.message,
    this.headline,
    this.highlight,
    this.body,
  });

  factory SmartAuditorMessageModel.user(String text) {
    return SmartAuditorMessageModel(type: 'user', message: text);
  }

  factory SmartAuditorMessageModel.aiMessage(String text) {
    return SmartAuditorMessageModel(type: 'ai_message', message: text);
  }

  factory SmartAuditorMessageModel.aiResponse({
    required String headline,
    required String highlight,
    required String body,
  }) {
    return SmartAuditorMessageModel(
      type: 'ai_response',
      headline: headline,
      highlight: highlight,
      body: body,
    );
  }
}
