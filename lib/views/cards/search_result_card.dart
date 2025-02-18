import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/model/search_model.dart';
import 'package:retailopedia/views/screens/details_screen.dart';

class SearchResultCard extends StatelessWidget {
  const SearchResultCard({required this.data, super.key});
  final SearchModel data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailsScreen()));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    data.image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: Colors.black54,
                    child: Text(
                      data.category,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(color: CustomColors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              data.title,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.favorite, color: Colors.red, size: 16),
                const SizedBox(width: 4),
                Text('${data.likes} likes', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(width: 12),
                const Text(
                  "*",
                  style: TextStyle(color: Colors.red),
                ),
                const SizedBox(width: 12),
                Text('${data.comments} Shares', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(width: 12),
                const Text(
                  "*",
                  style: TextStyle(color: Colors.red),
                ),
                const SizedBox(width: 12),
                Text('1 Day ago', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(width: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
