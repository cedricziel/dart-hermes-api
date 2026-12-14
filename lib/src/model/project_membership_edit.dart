//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_membership_edit.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectMembershipEdit {
  /// Returns a new [ProjectMembershipEdit] instance.
  ProjectMembershipEdit({required this.state, this.projectId});

  @JsonKey(
    name: r'state',
    required: true,
    includeIfNull: false,
    unknownEnumValue: ProjectMembershipEditStateEnum.unknownDefaultOpenApi,
  )
  final ProjectMembershipEditStateEnum state;

  @JsonKey(name: r'project_id', required: false, includeIfNull: false)
  final String? projectId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProjectMembershipEdit &&
          other.state == state &&
          other.projectId == projectId;

  @override
  int get hashCode =>
      state.hashCode + (projectId == null ? 0 : projectId.hashCode);

  factory ProjectMembershipEdit.fromJson(Map<String, dynamic> json) =>
      _$ProjectMembershipEditFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectMembershipEditToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum ProjectMembershipEditStateEnum {
  @JsonValue(r'assigned')
  assigned(r'assigned'),
  @JsonValue(r'detached')
  detached(r'detached'),
  @JsonValue(r'auto')
  auto(r'auto'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProjectMembershipEditStateEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
