import 'package:retailopedia/model/category_model.dart';
import 'package:retailopedia/model/index_model.dart';
import 'package:retailopedia/model/search_model.dart';

class DemoData {
  static List<CategoryModel> categoryList = [
    CategoryModel(
      title: 'People',
      image: 'https://placehold.co/600x400/png',
      id: 1,
    ),
  ];

  static List<IndexModel> indexList = [
    IndexModel(
      title: 'Retail Icons',
      category: 'People',
      time: '2 hours ago',
      image:
          'https://dfupublications.com/images/2023/10/13/Apparel%20Group%20Shines%20at%20RetailME%20Awards%202023.webp',
      likes: 120,
      comments: 20,
      shares: 10,
      views: 100,
    ),
    IndexModel(
      title: 'CEOs',
      category: 'Companies',
      time: '3 hours ago',
      image: 'https://www.imagesretailme.com/wp-content/uploads/2024/04/Redseer.jpg',
      likes: 150,
      comments: 25,
      shares: 15,
      views: 120,
    ),
    IndexModel(
      title: 'Woman Leaders',
      category: 'People',
      time: '2 hours ago',
      image:
          'https://dfupublications.com/images/2023/10/13/Apparel%20Group%20Shines%20at%20RetailME%20Awards%202023.webp',
      likes: 120,
      comments: 20,
      shares: 10,
      views: 100,
    ),
    IndexModel(
      title: 'CIOs',
      category: 'Companies',
      time: '3 hours ago',
      image: 'https://www.imagesretailme.com/wp-content/uploads/2024/04/Redseer.jpg',
      likes: 150,
      comments: 25,
      shares: 15,
      views: 120,
    ),
  ];

  static List<SearchModel> searchList = [
    SearchModel(
      title: 'Woman Leaders',
      category: 'People',
      time: '2 hours ago',
      image:
          'https://dfupublications.com/images/2023/10/13/Apparel%20Group%20Shines%20at%20RetailME%20Awards%202023.webp',
      likes: 120,
      comments: 20,
      shares: 10,
      views: 100,
    ),
    SearchModel(
      title: 'CIOs',
      category: 'Companies',
      time: '3 hours ago',
      image: 'https://www.imagesretailme.com/wp-content/uploads/2024/04/Redseer.jpg',
      likes: 150,
      comments: 25,
      shares: 15,
      views: 120,
    ),
  ];
}
