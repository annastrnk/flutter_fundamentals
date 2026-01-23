import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/posts/expandable_text.dart';

class PostCaption extends StatelessWidget {
  const PostCaption({
    super.key,
    required this.userName,
    required this.text,
    required this.timeAgo,
  });

  final String userName;
  final String text;
  final String timeAgo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                userName,
                style: TextStyle(
                  fontSize: 14, 
                  fontWeight: FontWeight.w700
                  ),
              ),
              SizedBox(width: 5),
            Expanded(
              child: ExpandableText(text)
              ),
            ],
          ),
          Text(
            timeAgo,
            style: TextStyle(
              color: const Color.fromARGB(255, 75, 73, 73)
              ),
          ),
        ],
      ),
    );
  }
}
