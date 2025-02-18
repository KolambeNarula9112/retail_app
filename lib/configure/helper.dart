import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';

class Helper {
  static String baseUrl = "https://uat.cms.retailopedia.waysdatalabs.com";

  static void snacker(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: CustomColors.black,
      ),
    );
  }
}
