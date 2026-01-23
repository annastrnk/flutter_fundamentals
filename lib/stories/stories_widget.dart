import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/data/users_data.dart';
import 'story_item.dart';

class StoriesWidget extends StatelessWidget {
  const StoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: usersData.length,
        itemBuilder: (context, index) {
          final story = usersData[index];
          return StoryItem(
            avatarUrl: story.avatarUrl,
            username: story.userName,
            isYou: story.isYou ?? false,
          );
        },
      ),
    );
  }
}
