import 'package:flutter/material.dart';
import 'package:noteapp/core/theme/app_color.dart';

class NoNotes extends StatelessWidget {
  const NoNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No Goals Yet, Add Some!',
            style: TextStyle(
              color: AppColor.primary,
              fontWeight: FontWeight.normal,
              fontSize: 16,
            ),
          ),
          SizedBox(width: 8),
          Icon(
            Icons.sentiment_dissatisfied,
            color: AppColor.primary,
            size: 140,
          ),
        ],
      ),
    );
  }
}
