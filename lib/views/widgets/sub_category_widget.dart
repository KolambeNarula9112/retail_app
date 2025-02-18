// import 'package:flutter/material.dart';
// import 'package:retailopedia/data/demo_data.dart';
// import 'package:retailopedia/model/sub_category_model.dart';

// class SubCategoryWidget extends StatelessWidget {
//   final SubCategoryModel category;

//   const SubCategoryWidget({required this.category, super.key});

//   @override
//   Widget build(BuildContext context) {
//     final demoImage = DemoData.categoryList[0].image;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//               borderRadius: BorderRadius.circular(8.0),
//               child: Container(
//                 height: 150,
//                 width: double.infinity,
//                 color: Colors.grey,
//               )

//               // Image.network(
//               //   demoImage,
//               //   width: double.infinity,
//               //   height: 150,
//               //   fit: BoxFit.cover,
//               // ),
//               ),
//           const SizedBox(height: 10),
//           Text(
//             category.name,
//             overflow: TextOverflow.ellipsis,
//             style: Theme.of(context).textTheme.headlineSmall,
//           ),
//           const SizedBox(height: 10),
//         ],
//       ),
//     );
//   }
// }
