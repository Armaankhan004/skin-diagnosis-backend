class RetryParsingResponseModel {
  final String? message;

  const RetryParsingResponseModel({this.message});

  factory RetryParsingResponseModel.fromJson(Map<String, dynamic> json) {
    return RetryParsingResponseModel(
      message: json['message'],
    );
  }
}
