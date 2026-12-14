//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pool_claim_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PoolClaimBody {
  /// Returns a new [PoolClaimBody] instance.
  PoolClaimBody({
    this.authJson,

    this.env = const {},

    this.config = const {},

    this.soul,
  });

  @JsonKey(name: r'auth_json', required: false, includeIfNull: false)
  final Map<String, Object>? authJson;

  @JsonKey(
    defaultValue: {},
    name: r'env',
    required: false,
    includeIfNull: false,
  )
  final Map<String, String>? env;

  @JsonKey(
    defaultValue: {},
    name: r'config',
    required: false,
    includeIfNull: false,
  )
  final Map<String, Object>? config;

  @JsonKey(name: r'soul', required: false, includeIfNull: false)
  final String? soul;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PoolClaimBody &&
          other.authJson == authJson &&
          other.env == env &&
          other.config == config &&
          other.soul == soul;

  @override
  int get hashCode =>
      (authJson == null ? 0 : authJson.hashCode) +
      env.hashCode +
      config.hashCode +
      (soul == null ? 0 : soul.hashCode);

  factory PoolClaimBody.fromJson(Map<String, dynamic> json) =>
      _$PoolClaimBodyFromJson(json);

  Map<String, dynamic> toJson() => _$PoolClaimBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
