
import 'package:flutter/material.dart';



class CustomTitleSubtitle extends StatelessWidget {
  final String title;
  final String subtitle;


  const CustomTitleSubtitle({
    super.key,
    required this.title,
    required this.subtitle,
  });


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
            height: 20
        ),
        Text(
          title,
          textAlign: TextAlign.start,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 32,
          ),
        ),
         SizedBox(
             height: 10,
         ),
        Text(
          subtitle,
          textAlign: TextAlign.start,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
