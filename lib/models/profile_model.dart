class UserProfile {
  final String uid;
  final String email;
  final String? bio;
  final String? photoUrl;
  final String? avatarType;
  final String? nickname;
  final String? firstName;
  final String? lastName;
  final int? backgroundColor;

  UserProfile({
    required this.uid,
    required this.email,
    this.bio,
    this.photoUrl,
    this.avatarType,
    this.nickname,
    this.firstName,
    this.lastName,
    this.backgroundColor,
  });

  String get displayName {
    if (firstName != null && lastName != null && firstName!.isNotEmpty) {
      return '$firstName $lastName';
    }
    if (nickname != null && nickname!.isNotEmpty) {
      return nickname!;
    }
    return email.split('@')[0];
  }

  String get initials {
    if (firstName != null && firstName!.isNotEmpty) {
      return firstName![0].toUpperCase();
    }
    if (nickname != null && nickname!.isNotEmpty) {
      return nickname![0].toUpperCase();
    }
    return email[0].toUpperCase();
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'bio': bio,
      'photoUrl': photoUrl,
      'avatarType': avatarType,
      'nickname': nickname,
      'firstName': firstName,
      'lastName': lastName,
      'backgroundColor': backgroundColor,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      uid: json['uid'],
      email: json['email'] ?? '',
      bio: json['bio'],
      photoUrl: json['photoUrl'],
      avatarType: json['avatarType'],
      nickname: json['nickname'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      backgroundColor: json['backgroundColor'],
    );
  }
}
