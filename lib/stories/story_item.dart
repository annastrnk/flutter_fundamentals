import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  final String avatarUrl;
  final String username;
  final bool isYou;

  const StoryItem({
    super.key,
    required this.avatarUrl,
    required this.username,
    this.isYou = false,
  });

  Widget _buildAvatar() {
    if (isYou) {
      return Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue, width: 3),
        ),
        child: CircleAvatar(backgroundImage: AssetImage(avatarUrl)),
      );
    }

    return Container(
      width: 70,
      height: 70,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [Colors.purple, Colors.orange]),
      ),
      padding: const EdgeInsets.all(3),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(2),
        child: CircleAvatar(backgroundImage: AssetImage(avatarUrl)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          _buildAvatar(),
          const SizedBox(height: 4),
          Text(
            username,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
