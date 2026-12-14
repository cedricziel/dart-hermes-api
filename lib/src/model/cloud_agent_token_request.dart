//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cloud_agent_token_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CloudAgentTokenRequest {
  /// Returns a new [CloudAgentTokenRequest] instance.
  CloudAgentTokenRequest({this.rejectedToken});

  @JsonKey(name: r'rejectedToken', required: false, includeIfNull: false)
  final String? rejectedToken;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CloudAgentTokenRequest && other.rejectedToken == rejectedToken;

  @override
  int get hashCode => (rejectedToken == null ? 0 : rejectedToken.hashCode);

  factory CloudAgentTokenRequest.fromJson(Map<String, dynamic> json) =>
      _$CloudAgentTokenRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CloudAgentTokenRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
