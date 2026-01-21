/// Model for Company List Response
/// API: GET /companies
class CompanyListResponseModel {
  final List<Company> companies;

  const CompanyListResponseModel({required this.companies});

  factory CompanyListResponseModel.fromJson(Map<String, dynamic> json) {
    final companiesList = json['companies'] as List? ?? [];
    return CompanyListResponseModel(
      companies: companiesList.map((c) => Company.fromJson(c)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'companies': companies.map((c) => c.toJson()).toList(),
    };
  }
}

class Company {
  final String id;
  final String name;
  final String gstin;

  const Company({
    required this.id,
    required this.name,
    required this.gstin,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id']?.toString() ?? '',
      name: json['company_name'] ?? json['name'] ?? '',
      gstin: json['gstin'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_name': name,
      'gstin': gstin,
    };
  }
}
