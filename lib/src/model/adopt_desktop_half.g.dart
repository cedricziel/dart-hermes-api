// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adopt_desktop_half.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdoptDesktopHalfCWProxy {
  AdoptDesktopHalf name(String name);

  AdoptDesktopHalf profile(String profile);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdoptDesktopHalf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdoptDesktopHalf(...).copyWith(id: 12, name: "My name")
  /// ```
  AdoptDesktopHalf call({String name, String profile});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdoptDesktopHalf.copyWith(...)` or call `instanceOfAdoptDesktopHalf.copyWith.fieldName(value)` for a single field.
class _$AdoptDesktopHalfCWProxyImpl implements _$AdoptDesktopHalfCWProxy {
  const _$AdoptDesktopHalfCWProxyImpl(this._value);

  final AdoptDesktopHalf _value;

  @override
  AdoptDesktopHalf name(String name) => call(name: name);

  @override
  AdoptDesktopHalf profile(String profile) => call(profile: profile);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdoptDesktopHalf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdoptDesktopHalf(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdoptDesktopHalf call({
    Object? name = const $CopyWithPlaceholder(),
    Object? profile = const $CopyWithPlaceholder(),
  }) {
    return AdoptDesktopHalf(
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      profile: profile == const $CopyWithPlaceholder() || profile == null
          ? _value.profile
          // ignore: cast_nullable_to_non_nullable
          : profile as String,
    );
  }
}

extension $AdoptDesktopHalfCopyWith on AdoptDesktopHalf {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdoptDesktopHalf.copyWith(...)` or `instanceOfAdoptDesktopHalf.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdoptDesktopHalfCWProxy get copyWith => _$AdoptDesktopHalfCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdoptDesktopHalf _$AdoptDesktopHalfFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdoptDesktopHalf', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'profile']);
      final val = AdoptDesktopHalf(
        name: $checkedConvert('name', (v) => v as String),
        profile: $checkedConvert('profile', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$AdoptDesktopHalfToJson(AdoptDesktopHalf instance) =>
    <String, dynamic>{'name': instance.name, 'profile': instance.profile};
