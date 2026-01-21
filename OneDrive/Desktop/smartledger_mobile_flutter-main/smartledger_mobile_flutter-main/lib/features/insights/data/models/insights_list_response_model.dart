/// Model for Insights List Response
/// API: GET /insights
class InsightsListResponseModel {
  final List<Insight> insights;

  const InsightsListResponseModel({required this.insights});

  factory InsightsListResponseModel.fromJson(Map<String, dynamic> json) {
    final insightsList = json['insights'] as List? ?? [];
    return InsightsListResponseModel(
      insights: insightsList.map((i) => Insight.fromJson(i)).toList(),
    );
  }
}

class Insight {
  final String id;
  final String title;
  final String description;
  final String category;
  final String priority;

  const Insight({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
  });

  factory Insight.fromJson(Map<String, dynamic> json) {
    return Insight(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      priority: json['priority'] ?? 'medium',
    );
  }
}
