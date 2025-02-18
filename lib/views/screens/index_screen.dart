import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/data/demo_data.dart';
import 'package:retailopedia/model/index_model.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';
import 'package:retailopedia/views/cards/index_card.dart';
import 'package:retailopedia/views/widgets/custom_search_bar.dart';

class IndexScreen extends StatelessWidget {
  const IndexScreen({super.key});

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
                  "Results",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              ListView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: DemoData.indexList.length,
                itemBuilder: (context, index) {
                  final IndexModel posts = DemoData.indexList[index];
                  return IndexCard(data: posts);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
