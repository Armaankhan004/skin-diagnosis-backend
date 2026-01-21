/// Model for Taxation Response
/// API: GET /dashboard/taxation
class TaxationResponseModel {
  final double gstPayable;
  final double gstReceivable;
  final double incomeTax;
  final double tds;

  const TaxationResponseModel({
    required this.gstPayable,
    required this.gstReceivable,
    required this.incomeTax,
    required this.tds,
  });

  factory TaxationResponseModel.fromJson(Map<String, dynamic> json) {
    return TaxationResponseModel(
      gstPayable: (json['gst_payable'] ?? 0).toDouble(),
      gstReceivable: (json['gst_receivable'] ?? 0).toDouble(),
      incomeTax: (json['income_tax'] ?? 0).toDouble(),
      tds: (json['tds'] ?? 0).toDouble(),
    );
  }
}
