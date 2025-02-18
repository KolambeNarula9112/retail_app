import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/views/screens/search_result_screen.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({this.query, super.key});
  final String? query;

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController(text: query);
    if (query != null) controller.text = query!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SearchBar(
        controller: controller,
        elevation: const WidgetStatePropertyAll(1),
        backgroundColor: const WidgetStatePropertyAll(CustomColors.backgroundColor),
        side: const WidgetStatePropertyAll(BorderSide(color: CustomColors.grey)),
        padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 11)),
        textStyle: WidgetStateProperty.all(Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.black)),
        hintText: 'Search here',
        hintStyle: WidgetStateProperty.all(Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.black87)),
        trailing: [
          GestureDetector(
            onTap: () {
              final text = controller.text;
              Navigator.push(context, MaterialPageRoute(builder: (context) => SearchResultScreen(query: text)));
            },
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: CustomColors.black,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward,
                color: CustomColors.white,
                size: 20,
              ),
            ),
          ),
        ],
        onSubmitted: (value) {
          final text = controller.text;
          Navigator.push(context, MaterialPageRoute(builder: (context) => SearchResultScreen(query: text)));
        },
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
      ),
    );
  }
}
