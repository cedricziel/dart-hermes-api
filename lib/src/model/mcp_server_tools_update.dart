//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mcp_server_tools_update.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MCPServerToolsUpdate {
  /// Returns a new [MCPServerToolsUpdate] instance.
  MCPServerToolsUpdate({this.include, this.exclude, this.profile});

  @JsonKey(name: r'include', required: false, includeIfNull: false)
  final List<String>? include;

  @JsonKey(name: r'exclude', required: false, includeIfNull: false)
  final List<String>? exclude;

  @JsonKey(name: r'profile', required: false, includeIfNull: false)
  final String? profile;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MCPServerToolsUpdate &&
          other.include == include &&
          other.exclude == exclude &&
          other.profile == profile;

  @override
  int get hashCode =>
      (include == null ? 0 : include.hashCode) +
      (exclude == null ? 0 : exclude.hashCode) +
      (profile == null ? 0 : profile.hashCode);

  factory MCPServerToolsUpdate.fromJson(Map<String, dynamic> json) =>
      _$MCPServerToolsUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$MCPServerToolsUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
