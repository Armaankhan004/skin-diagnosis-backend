/// Model for Liquidity Response
/// API: GET /dashboard/liquidity
class LiquidityResponseModel {
  final double currentRatio;
  final double quickRatio;
  final double cashRatio;

  const LiquidityResponseModel({
    required this.currentRatio,
    required this.quickRatio,
    required this.cashRatio,
  });

  factory LiquidityResponseModel.fromJson(Map<String, dynamic> json) {
    return LiquidityResponseModel(
      currentRatio: (json['current_ratio'] ?? 0).toDouble(),
      quickRatio: (json['quick_ratio'] ?? 0).toDouble(),
      cashRatio: (json['cash_ratio'] ?? 0).toDouble(),
    );
  }
}
