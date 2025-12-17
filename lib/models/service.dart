class Service {
  final String id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String icon;
  final List<String> mediaGallery;
  final List<String> keyBenefits;

  Service({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.icon,
    required this.mediaGallery,
    required this.keyBenefits,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      fullDescription: json['fullDescription'] ?? '',
      icon: json['icon'] ?? '',
      mediaGallery: List<String>.from(json['mediaGallery'] ?? []),
      keyBenefits: List<String>.from(json['keyBenefits'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'shortDescription': shortDescription,
      'fullDescription': fullDescription,
      'icon': icon,
      'mediaGallery': mediaGallery,
      'keyBenefits': keyBenefits,
    };
  }
}