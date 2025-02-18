import 'package:flutter/material.dart';
import 'package:retailopedia/model/category_model.dart';
import 'package:retailopedia/views/screens/sub_category_screen.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({required this.data, super.key});
  final CategoryModel data;

  @override
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SubCategoryTab()));
            },
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
                image: (data.image != null)
                    ? DecorationImage(
                        image: NetworkImage(data.image!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '${data.title}',
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
