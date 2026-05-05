class UserModel {
  String name;
  String offer;
  String want;

  UserModel({
    required this.name,
    required this.offer,
    required this.want,
  });

  // Optional (future use, but good practice)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'offer': offer,
      'want': want,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      offer: map['offer'],
      want: map['want'],
    );
  }
}