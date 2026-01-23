class Post {
  const Post({
    required this.userName,
    required this.userAvatar,
    required this.place,
    required this.imageUrl,
    required this.text,
    this.likes = 0,
    this.comments = 0,
    this.reposts = 0,
    this.sends = 0,
    this.daysAgo = 0,
  });

  final String userName;
  final String userAvatar;

  final String? place;
  final String imageUrl;
  final String text;

  final int likes;
  final int comments;
  final int reposts;
  final int sends;

  final int daysAgo;

  String get author => userName;
  String get location => place ?? '';

  String get likesFormatted => _formatCount(likes);
  String get commentsFormatted => _formatCount(comments);
  String get timeAgo => daysAgo == 0
      ? 'Today'
      : daysAgo == 1
      ? 'Yesterday'
      : '$daysAgo days ago';

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
