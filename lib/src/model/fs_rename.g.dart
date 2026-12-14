// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fs_rename.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$FsRenameCWProxy {
  FsRename path(String path);

  FsRename name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FsRename(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FsRename(...).copyWith(id: 12, name: "My name")
  /// ```
  FsRename call({String path, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfFsRename.copyWith(...)` or call `instanceOfFsRename.copyWith.fieldName(value)` for a single field.
class _$FsRenameCWProxyImpl implements _$FsRenameCWProxy {
  const _$FsRenameCWProxyImpl(this._value);

  final FsRename _value;

  @override
  FsRename path(String path) => call(path: path);

  @override
  FsRename name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FsRename(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FsRename(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  FsRename call({
    Object? path = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return FsRename(
      path: path == const $CopyWithPlaceholder() || path == null
          ? _value.path
          // ignore: cast_nullable_to_non_nullable
          : path as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $FsRenameCopyWith on FsRename {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfFsRename.copyWith(...)` or `instanceOfFsRename.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$FsRenameCWProxy get copyWith => _$FsRenameCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FsRename _$FsRenameFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FsRename', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['path', 'name']);
      final val = FsRename(
        path: $checkedConvert('path', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$FsRenameToJson(FsRename instance) => <String, dynamic>{
  'path': instance.path,
  'name': instance.name,
};
