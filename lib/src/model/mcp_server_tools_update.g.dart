// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcp_server_tools_update.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MCPServerToolsUpdateCWProxy {
  MCPServerToolsUpdate include(List<String>? include);

  MCPServerToolsUpdate exclude(List<String>? exclude);

  MCPServerToolsUpdate profile(String? profile);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MCPServerToolsUpdate(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MCPServerToolsUpdate(...).copyWith(id: 12, name: "My name")
  /// ```
  MCPServerToolsUpdate call({
    List<String>? include,
    List<String>? exclude,
    String? profile,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMCPServerToolsUpdate.copyWith(...)` or call `instanceOfMCPServerToolsUpdate.copyWith.fieldName(value)` for a single field.
class _$MCPServerToolsUpdateCWProxyImpl
    implements _$MCPServerToolsUpdateCWProxy {
  const _$MCPServerToolsUpdateCWProxyImpl(this._value);

  final MCPServerToolsUpdate _value;

  @override
  MCPServerToolsUpdate include(List<String>? include) => call(include: include);

  @override
  MCPServerToolsUpdate exclude(List<String>? exclude) => call(exclude: exclude);

  @override
  MCPServerToolsUpdate profile(String? profile) => call(profile: profile);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MCPServerToolsUpdate(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MCPServerToolsUpdate(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MCPServerToolsUpdate call({
    Object? include = const $CopyWithPlaceholder(),
    Object? exclude = const $CopyWithPlaceholder(),
    Object? profile = const $CopyWithPlaceholder(),
  }) {
    return MCPServerToolsUpdate(
      include: include == const $CopyWithPlaceholder()
          ? _value.include
          // ignore: cast_nullable_to_non_nullable
          : include as List<String>?,
      exclude: exclude == const $CopyWithPlaceholder()
          ? _value.exclude
          // ignore: cast_nullable_to_non_nullable
          : exclude as List<String>?,
      profile: profile == const $CopyWithPlaceholder()
          ? _value.profile
          // ignore: cast_nullable_to_non_nullable
          : profile as String?,
    );
  }
}

extension $MCPServerToolsUpdateCopyWith on MCPServerToolsUpdate {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMCPServerToolsUpdate.copyWith(...)` or `instanceOfMCPServerToolsUpdate.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MCPServerToolsUpdateCWProxy get copyWith =>
      _$MCPServerToolsUpdateCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MCPServerToolsUpdate _$MCPServerToolsUpdateFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MCPServerToolsUpdate', json, ($checkedConvert) {
  final val = MCPServerToolsUpdate(
    include: $checkedConvert(
      'include',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    exclude: $checkedConvert(
      'exclude',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    profile: $checkedConvert('profile', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MCPServerToolsUpdateToJson(
  MCPServerToolsUpdate instance,
) => <String, dynamic>{
  'include': ?instance.include,
  'exclude': ?instance.exclude,
  'profile': ?instance.profile,
};
