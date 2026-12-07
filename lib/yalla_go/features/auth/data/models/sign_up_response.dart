import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_response.g.dart';

@JsonSerializable()
class SignUpResponse {
  const SignUpResponse(this.dataModel);

  factory SignUpResponse.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpResponseToJson(this);

  @JsonKey(name: 'data')
  final SignUpDataModel dataModel;
}

@JsonSerializable()
class SignUpDataModel {
  const SignUpDataModel(this.addUserModel);

  factory SignUpDataModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpDataModelToJson(this);

  @JsonKey(name: 'addUser')
  final AddUserModel addUserModel;
}

@JsonSerializable()
class AddUserModel {
  const AddUserModel(this.id, this.email);

  factory AddUserModel.fromJson(Map<String, dynamic> json) =>
      _$AddUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddUserModelToJson(this);

  final String? id;
  final String? email;
}
