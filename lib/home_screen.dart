import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/data/posts_data.dart';
import 'package:flutter_fundamentals/header.dart';
import 'package:flutter_fundamentals/posts/post_item.dart';
import 'package:flutter_fundamentals/stories/stories_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: postsData.length + 4,
      itemBuilder: (context, index) {
        if (index == 0) return Header();
        if (index == 1) return const SizedBox(height: 10);
        if (index == 2) return StoriesWidget();
        if (index == 3) return const SizedBox(height: 10);

        final postIndex = index - 4;
        return PostItem(postsData[postIndex]);
      },
    );
  }
}
