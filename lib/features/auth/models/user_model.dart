import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String uid;
  final String name;
  final String email;
  final List<dynamic> favoriteProducts;

  const UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.favoriteProducts,
  });

  factory UserModel.empty() {
    return const UserModel(
      uid: '',
      email: '',
      name: '',
      favoriteProducts: [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'favoriteProducts': favoriteProducts,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      favoriteProducts: (json['favoriteProducts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? name,
    List<String>? favoriteProducts,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      favoriteProducts: favoriteProducts ?? this.favoriteProducts,
    );
  }

  @override
  List<Object?> get props => [uid, email, name, favoriteProducts];

  @override
  bool get stringify => true;
}
