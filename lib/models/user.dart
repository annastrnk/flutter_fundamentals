class User {
  const User(this.avatarUrl, this.userName, {this.isYou = false});

  final String avatarUrl;
  final String userName;
  final bool? isYou;

  String get name => userName;
  String get avatar => avatarUrl;
}