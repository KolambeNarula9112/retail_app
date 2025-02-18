class SearchModel {
  final String title;
  final String category;
  final String image;
  final String time;
  final int likes;
  final int comments;
  final int shares;
  final int views;

  SearchModel({
    required this.title,
    required this.category,
    required this.time,
    required this.image,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.views,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) {
    return SearchModel(
      title: json['name'],
      category: json['username'],
      time: json['time'],
      image: json['image'],
      likes: json['likes'],
      comments: json['comments'],
      shares: json['shares'],
      views: json['views'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': title,
      'username': category,
      'time': time,
      'image': image,
      'likes': likes,
      'comments': comments,
      'shares': shares,
      'views': views,
    };
  }
}
