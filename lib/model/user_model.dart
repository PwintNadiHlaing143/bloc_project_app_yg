import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int? age;
  final String? gender;
  final String? email;
  final String? phone;
  final String? firstName;
  final String? lastName;
  final String? password;

  UserModel(
    this.age,
    this.gender,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.password,
  );

  String get fullName => '${firstName ?? ''} ${lastName ?? ''}';

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
