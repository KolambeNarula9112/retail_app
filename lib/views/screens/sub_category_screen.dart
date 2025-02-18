import 'dart:io';
import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/model/sub_category_model.dart';
import 'package:retailopedia/services/sub_categories_service.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';
import 'package:retailopedia/views/widgets/custom_search_bar.dart';
import 'package:retailopedia/views/cards/sub_category_card.dart';
import 'dart:convert';

class SubCategoryTab extends StatefulWidget {
  const SubCategoryTab({super.key});

  @override
  State<SubCategoryTab> createState() => _SubCategoryTabState();
}

class _SubCategoryTabState extends State<SubCategoryTab> {
  late Future<List<SubCategoryModel>> categories;

  @override
  void initState() {
    super.initState();
    categories = fetchCategories();
  }

  Future<List<SubCategoryModel>> fetchCategories() async {
    try {
      final response = await SubCategoryAPIServices.getSubCategories();

      switch (response.statusCode) {
        case 200:
          final jsonData = json.decode(response.body);
          List<SubCategoryModel> categoryList =
              (jsonData['data'] as List).map((item) => SubCategoryModel.fromJson(item)).toList();
          return categoryList;
        case 400:
          throw 'Invalid request parameters';
        case 401:
          throw 'Unauthorized access';
        case 500:
          throw 'Server error. Please try again later';
        default:
          throw '${response.statusCode}: ${response.reasonPhrase}';
      }
    } on SocketException catch (_) {
      throw 'No internet connection. Please try again later.';
    } catch (e) {
      throw 'Error fetching categories: $e';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      appBar: CustomAppBar(
        height: 90,
        showBackButton: true,
        onBackTap: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              const CustomSearchBar(),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  "Sub-Categories",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: 30),
              FutureBuilder<List<SubCategoryModel>>(
                future: categories,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Error: ${snapshot.error}",
                            style: Theme.of(context).textTheme.displayMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                categories = fetchCategories();
                              });
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Text(
                        "No categories found",
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    );
                  }

                  final categoryList = snapshot.data!;
                  return ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categoryList.length,
                    itemBuilder: (context, index) {
                      return SubCategoryCard(category: categoryList[index]);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
