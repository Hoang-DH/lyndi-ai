import 'package:json_annotation/json_annotation.dart';
import '../../utils/oauth2_dio/oauth2_manager.dart';
part 'authentication_dto.g.dart';

@JsonSerializable()
class AuthenticationDto with OAuthInfoMixin {
  @override
  @JsonKey(name: 'access_token')
  final String accessToken;
  @override
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @override
  @JsonKey(name: 'expired_time')
  final int? expiredTime;

  AuthenticationDto(this.accessToken, this.refreshToken, this.expiredTime);

  factory AuthenticationDto.fromJson(Map<String, dynamic> json) =>
      _$AuthenticationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticationDtoToJson(this);
}
