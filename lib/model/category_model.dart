class CategoryModel {
  final int? id;
  final String? title;
  final String? image;

  CategoryModel({
    this.id,
    this.title,
    this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['categoryId'],
      title: json['categoryType'],
      image: json['categoryImage'] ?? 'https://placehold.co/600x400/png', // TODO: Remove this
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': id,
      'categoryType': title,
      'categoryImage': image,
    };
  }
}
