// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_membership_edit.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProjectMembershipEditCWProxy {
  ProjectMembershipEdit state(ProjectMembershipEditStateEnum state);

  ProjectMembershipEdit projectId(String? projectId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProjectMembershipEdit(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProjectMembershipEdit(...).copyWith(id: 12, name: "My name")
  /// ```
  ProjectMembershipEdit call({
    ProjectMembershipEditStateEnum state,
    String? projectId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProjectMembershipEdit.copyWith(...)` or call `instanceOfProjectMembershipEdit.copyWith.fieldName(value)` for a single field.
class _$ProjectMembershipEditCWProxyImpl
    implements _$ProjectMembershipEditCWProxy {
  const _$ProjectMembershipEditCWProxyImpl(this._value);

  final ProjectMembershipEdit _value;

  @override
  ProjectMembershipEdit state(ProjectMembershipEditStateEnum state) =>
      call(state: state);

  @override
  ProjectMembershipEdit projectId(String? projectId) =>
      call(projectId: projectId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProjectMembershipEdit(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProjectMembershipEdit(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProjectMembershipEdit call({
    Object? state = const $CopyWithPlaceholder(),
    Object? projectId = const $CopyWithPlaceholder(),
  }) {
    return ProjectMembershipEdit(
      state: state == const $CopyWithPlaceholder() || state == null
          ? _value.state
          // ignore: cast_nullable_to_non_nullable
          : state as ProjectMembershipEditStateEnum,
      projectId: projectId == const $CopyWithPlaceholder()
          ? _value.projectId
          // ignore: cast_nullable_to_non_nullable
          : projectId as String?,
    );
  }
}

extension $ProjectMembershipEditCopyWith on ProjectMembershipEdit {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProjectMembershipEdit.copyWith(...)` or `instanceOfProjectMembershipEdit.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProjectMembershipEditCWProxy get copyWith =>
      _$ProjectMembershipEditCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectMembershipEdit _$ProjectMembershipEditFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProjectMembershipEdit', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['state']);
  final val = ProjectMembershipEdit(
    state: $checkedConvert(
      'state',
      (v) => $enumDecode(
        _$ProjectMembershipEditStateEnumEnumMap,
        v,
        unknownValue: ProjectMembershipEditStateEnum.unknownDefaultOpenApi,
      ),
    ),
    projectId: $checkedConvert('project_id', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'projectId': 'project_id'});

Map<String, dynamic> _$ProjectMembershipEditToJson(
  ProjectMembershipEdit instance,
) => <String, dynamic>{
  'state': _$ProjectMembershipEditStateEnumEnumMap[instance.state]!,
  'project_id': ?instance.projectId,
};

const _$ProjectMembershipEditStateEnumEnumMap = {
  ProjectMembershipEditStateEnum.assigned: 'assigned',
  ProjectMembershipEditStateEnum.detached: 'detached',
  ProjectMembershipEditStateEnum.auto: 'auto',
  ProjectMembershipEditStateEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
