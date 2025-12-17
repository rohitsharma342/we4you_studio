class Lead {
  final String id;
  final String businessName;
  final String contactNumber;
  final String emailAddress;
  final String businessType;
  final List<String> requiredServices;
  final String? monthlyBudget;
  final String message;
  final DateTime createdAt;

  Lead({
    required this.id,
    required this.businessName,
    required this.contactNumber,
    required this.emailAddress,
    required this.businessType,
    required this.requiredServices,
    this.monthlyBudget,
    required this.message,
    required this.createdAt,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id'] ?? '',
      businessName: json['businessName'] ?? '',
      contactNumber: json['contactNumber'] ?? '',
      emailAddress: json['emailAddress'] ?? '',
      businessType: json['businessType'] ?? '',
      requiredServices: List<String>.from(json['requiredServices'] ?? []),
      monthlyBudget: json['monthlyBudget'],
      message: json['message'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'businessName': businessName,
      'contactNumber': contactNumber,
      'emailAddress': emailAddress,
      'businessType': businessType,
      'requiredServices': requiredServices,
      'monthlyBudget': monthlyBudget,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}