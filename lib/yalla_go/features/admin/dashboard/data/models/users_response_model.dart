import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_response_model.g.dart';

@JsonSerializable()
class UsersResponse {
  const UsersResponse(this.data);

  factory UsersResponse.fromJson(Map<String, dynamic> json) =>
      _$UsersResponseFromJson(json);

  @JsonKey(name: 'data')
  final UsersResponseData data;

  String get usersListNumbers {
    if (data.usersList == null || data.usersList!.isEmpty) {
      return '0';
    }
    return data.usersList!.length.toString();
  }
}

@JsonSerializable()
class UsersResponseData {
  const UsersResponseData(this.usersList);

  factory UsersResponseData.fromJson(Map<String, dynamic> json) =>
      _$UsersResponseDataFromJson(json);

  @JsonKey(name: 'users')
  final List<UsersResponseModel>? usersList;
}

@JsonSerializable()
class UsersResponseModel {
  const UsersResponseModel(this.name);

  factory UsersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UsersResponseModelFromJson(json);

  final String? name;
}
