import 'package:flutter/material.dart';
import 'package:retailopedia/model/sub_category_model.dart';
import 'package:retailopedia/views/screens/details_screen.dart';

class SubCategoryCard extends StatelessWidget {
  final SubCategoryModel category;

  const SubCategoryCard({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailsScreen()));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8.0),
                  image: const DecorationImage(
                    image: NetworkImage("https://placehold.co/600x400/png"),
                    fit: BoxFit.cover,
                  )),
            ),
            const SizedBox(height: 10),
            Text(
              category.name,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
