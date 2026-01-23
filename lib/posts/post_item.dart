import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/post.dart';
import 'package:flutter_fundamentals/posts/post_actions.dart';
import 'package:flutter_fundamentals/posts/post_caption.dart';
import 'package:flutter_fundamentals/posts/post_header.dart';

class PostItem extends StatelessWidget {
  const PostItem(this.post, {super.key});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          PostHeader(
            avatarUrl: post.userAvatar,
            userName: post.userName,
            location: post.location,
          ),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(169, 0, 0, 0),
                  offset: const Offset(0, 4),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Image.asset(post.imageUrl),
          ),
          PostActions(
            likes: post.likesFormatted,
            comments: post.commentsFormatted,
            reposts: post.reposts.toString(),
            sends: post.sends.toString(),
          ),
          PostCaption(
            userName: post.userName,
            text: post.text,
            timeAgo: post.timeAgo,
          ),
        ],
      ),
    );
  }
}
