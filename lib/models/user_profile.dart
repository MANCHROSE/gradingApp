class UserProfile {
  UserProfile({
    required this.fullName,
    required this.nickName,
    required this.email,
    required this.phone,
    required this.country,
    required this.gender,
    required this.address,
    this.avatarUrl,
  });

  String fullName;
  String nickName;
  String email;
  String phone;
  String country;
  String gender;
  String address;
  String? avatarUrl;

  UserProfile copyWith({
    String? fullName,
    String? nickName,
    String? email,
    String? phone,
    String? country,
    String? gender,
    String? address,
    String? avatarUrl,
    bool clearAvatar = false,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      nickName: nickName ?? this.nickName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      country: country ?? this.country,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      avatarUrl: clearAvatar ? null : (avatarUrl ?? this.avatarUrl),
    );
  }

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'nickName': nickName,
        'email': email,
        'phone': phone,
        'country': country,
        'gender': gender,
        'address': address,
        'avatarUrl': avatarUrl,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullName'] as String? ?? '',
      nickName: json['nickName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      country: json['country'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      address: json['address'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String?,
    );
  }
}

class NotificationSettings {
  NotificationSettings({
    this.generalNotification = true,
    this.sound = true,
    this.vibrate = true,
    this.newServiceAvailable = false,
    this.newTipsAvailable = true,
  });

  bool generalNotification;
  bool sound;
  bool vibrate;
  bool newServiceAvailable;
  bool newTipsAvailable;
}
