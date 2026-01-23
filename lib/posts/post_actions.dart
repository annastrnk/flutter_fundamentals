import 'package:flutter/material.dart';

class PostActions extends StatelessWidget {
  const PostActions({
    super.key,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.sends,
  });

  final String likes;
  final String comments;
  final String reposts;
  final String sends;

  Widget _action(IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon), 
        const SizedBox(width: 4), 
        Text(value)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          Row(
            spacing: 10,
            children: [
              _action(Icons.favorite_border_rounded, likes),
              _action(Icons.mode_comment_outlined, comments),
              _action(Icons.repeat, reposts),
              _action(Icons.send_outlined, sends),
            ],
          ),
          const Expanded(
            child: SizedBox()
          ),
          const Icon(Icons.bookmark_outline),
        ],
      ),
    );
  }
}
