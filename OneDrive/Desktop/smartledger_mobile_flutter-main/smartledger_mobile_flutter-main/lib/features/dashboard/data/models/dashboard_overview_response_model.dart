/// Model for Dashboard Overview Response
/// API: GET /dashboard/overview
class DashboardOverviewResponseModel {
  final double totalRevenue;
  final double totalExpenses;
  final double netProfit;
  final double cashBalance;

  const DashboardOverviewResponseModel({
    required this.totalRevenue,
    required this.totalExpenses,
    required this.netProfit,
    required this.cashBalance,
  });

  factory DashboardOverviewResponseModel.fromJson(Map<String, dynamic> json) {
    return DashboardOverviewResponseModel(
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
      totalExpenses: (json['total_expenses'] ?? 0).toDouble(),
      netProfit: (json['net_profit'] ?? 0).toDouble(),
      cashBalance: (json['cash_balance'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'total_expenses': totalExpenses,
      'net_profit': netProfit,
      'cash_balance': cashBalance,
    };
  }
}
