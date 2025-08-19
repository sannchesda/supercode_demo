import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerAppBar extends StatelessWidget {
  const CustomerAppBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back_ios_new, size: 24),
          ),
        ),
        Padding(
          padding: EdgeInsetsGeometry.only(left: 20),
          child: Text(
            "캠페인 매칭",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
