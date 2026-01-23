import 'package:flutter/material.dart';

class PostHeader extends StatelessWidget {
  const PostHeader({
    super.key,
    required this.avatarUrl,
    required this.userName,
    required this.location,
  });

  final String avatarUrl;
  final String userName;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage(avatarUrl)),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(userName, style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700
                ),), 
                Text(location, style: TextStyle(
                  fontSize: 12
                ),)]
              ),
            ],
          ),
          Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
