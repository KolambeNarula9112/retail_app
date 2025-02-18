import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/data/demo_data.dart';
import 'package:retailopedia/model/search_model.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';
import 'package:retailopedia/views/widgets/custom_search_bar.dart';
import 'package:retailopedia/views/cards/search_result_card.dart';

class SearchResultScreen extends StatelessWidget {
  const SearchResultScreen({required this.query, super.key});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              const SizedBox(height: 6),
              CustomSearchBar(query: query),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  "Results",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: DemoData.searchList.length,
                itemBuilder: (context, index) {
                  final SearchModel result = DemoData.searchList[index];
                  return SearchResultCard(data: result);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
