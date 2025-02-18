import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/provider/categories_provider.dart';
import 'package:retailopedia/views/cards/category_card.dart';
import 'package:retailopedia/views/widgets/custom_search_bar.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              const CustomSearchBar(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  "Categories",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: 8),
              Consumer<CategoryProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Align(
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else if (provider.error.isNotEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Align(
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              provider.error,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CustomColors.black,
                                foregroundColor: CustomColors.white,
                              ),
                              onPressed: () => provider.refresh(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (provider.categories.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          'No categories found',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    );
                  } else {
                    return ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.categories.length,
                      itemBuilder: (context, index) => CategoryCard(data: provider.categories[index]),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
