/// Model for Profitability Response
/// API: GET /dashboard/profitability
class ProfitabilityResponseModel {
  final double grossProfitMargin;
  final double netProfitMargin;
  final double returnOnAssets;
  final double returnOnEquity;

  const ProfitabilityResponseModel({
    required this.grossProfitMargin,
    required this.netProfitMargin,
    required this.returnOnAssets,
    required this.returnOnEquity,
  });

  factory ProfitabilityResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfitabilityResponseModel(
      grossProfitMargin: (json['gross_profit_margin'] ?? 0).toDouble(),
      netProfitMargin: (json['net_profit_margin'] ?? 0).toDouble(),
      returnOnAssets: (json['return_on_assets'] ?? 0).toDouble(),
      returnOnEquity: (json['return_on_equity'] ?? 0).toDouble(),
    );
  }
}
