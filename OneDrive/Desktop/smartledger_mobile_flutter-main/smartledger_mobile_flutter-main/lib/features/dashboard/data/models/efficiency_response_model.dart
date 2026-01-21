/// Model for Efficiency Response
/// API: GET /dashboard/efficiency
class EfficiencyResponseModel {
  final double assetTurnover;
  final double inventoryTurnover;
  final double receivablesTurnover;

  const EfficiencyResponseModel({
    required this.assetTurnover,
    required this.inventoryTurnover,
    required this.receivablesTurnover,
  });

  factory EfficiencyResponseModel.fromJson(Map<String, dynamic> json) {
    return EfficiencyResponseModel(
      assetTurnover: (json['asset_turnover'] ?? 0).toDouble(),
      inventoryTurnover: (json['inventory_turnover'] ?? 0).toDouble(),
      receivablesTurnover: (json['receivables_turnover'] ?? 0).toDouble(),
    );
  }
}
