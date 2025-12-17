class PortfolioItem {
  final String id;
  final String title;
  final String category;
  final String clientName;
  final String industry;
  final String beforeImage;
  final String afterImage;
  final String description;
  final List<String> mediaGallery;

  PortfolioItem({
    required this.id,
    required this.title,
    required this.category,
    required this.clientName,
    required this.industry,
    required this.beforeImage,
    required this.afterImage,
    required this.description,
    required this.mediaGallery,
  });

  factory PortfolioItem.fromJson(Map<String, dynamic> json) {
    return PortfolioItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      clientName: json['clientName'] ?? '',
      industry: json['industry'] ?? '',
      beforeImage: json['beforeImage'] ?? '',
      afterImage: json['afterImage'] ?? '',
      description: json['description'] ?? '',
      mediaGallery: List<String>.from(json['mediaGallery'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'clientName': clientName,
      'industry': industry,
      'beforeImage': beforeImage,
      'afterImage': afterImage,
      'description': description,
      'mediaGallery': mediaGallery,
    };
  }
}