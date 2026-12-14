//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'plugin_capability_consent_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PluginCapabilityConsentBody {
  /// Returns a new [PluginCapabilityConsentBody] instance.
  PluginCapabilityConsentBody({required this.sha, required this.hash});

  @JsonKey(name: r'sha', required: true, includeIfNull: false)
  final String sha;

  @JsonKey(name: r'hash', required: true, includeIfNull: false)
  final String hash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PluginCapabilityConsentBody &&
          other.sha == sha &&
          other.hash == hash;

  @override
  int get hashCode => sha.hashCode + hash.hashCode;

  factory PluginCapabilityConsentBody.fromJson(Map<String, dynamic> json) =>
      _$PluginCapabilityConsentBodyFromJson(json);

  Map<String, dynamic> toJson() => _$PluginCapabilityConsentBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
