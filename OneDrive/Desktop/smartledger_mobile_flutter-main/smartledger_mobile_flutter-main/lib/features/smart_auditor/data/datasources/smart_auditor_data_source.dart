import '../models/smart_auditor_message_model.dart';

abstract class SmartAuditorDataSource {
  Future<SmartAuditorMessageModel> getResponse(String userQuery);
}

class SmartAuditorMockDataSource implements SmartAuditorDataSource {
  @override
  Future<SmartAuditorMessageModel> getResponse(String userQuery) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    final query = userQuery.toLowerCase();

    if (query.contains("top spending")) {
      return SmartAuditorMessageModel.aiResponse(
        headline: "Your Top Spending/ Expense Category has been",
        highlight: "Salaries",
        body: "There has been a +10% increase From Last Month. It's good to review this and at time this can also be fine as companies do better with bigger teams, thereby making Salaries the top expense/ spending category",
      );
    } else {
      return SmartAuditorMessageModel.aiMessage(
        "I'm still learning! Try asking about 'Top Spending Category', 'New Invoices', or 'New Clients'.",
      );
    }
  }
}
