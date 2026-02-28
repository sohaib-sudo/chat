class Friends {
  final String uid;
  final String name;
  final String email;
  final String avatar;

  Friends({
    required this.uid,
    required this.name,
    required this.email,
    required this.avatar,
  });

  factory Friends.fromMap(String uid, Map data) {
    return Friends(
      uid: uid,
      name: (data['displayName'] ?? '') as String,
      email: (data['email'] ?? '') as String,
      avatar: (data['photoURL'] ?? '') as String,
    );
  }
}
