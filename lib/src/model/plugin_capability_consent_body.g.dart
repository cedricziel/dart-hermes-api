// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plugin_capability_consent_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PluginCapabilityConsentBodyCWProxy {
  PluginCapabilityConsentBody sha(String sha);

  PluginCapabilityConsentBody hash(String hash);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PluginCapabilityConsentBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PluginCapabilityConsentBody(...).copyWith(id: 12, name: "My name")
  /// ```
  PluginCapabilityConsentBody call({String sha, String hash});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPluginCapabilityConsentBody.copyWith(...)` or call `instanceOfPluginCapabilityConsentBody.copyWith.fieldName(value)` for a single field.
class _$PluginCapabilityConsentBodyCWProxyImpl
    implements _$PluginCapabilityConsentBodyCWProxy {
  const _$PluginCapabilityConsentBodyCWProxyImpl(this._value);

  final PluginCapabilityConsentBody _value;

  @override
  PluginCapabilityConsentBody sha(String sha) => call(sha: sha);

  @override
  PluginCapabilityConsentBody hash(String hash) => call(hash: hash);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PluginCapabilityConsentBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PluginCapabilityConsentBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PluginCapabilityConsentBody call({
    Object? sha = const $CopyWithPlaceholder(),
    Object? hash = const $CopyWithPlaceholder(),
  }) {
    return PluginCapabilityConsentBody(
      sha: sha == const $CopyWithPlaceholder() || sha == null
          ? _value.sha
          // ignore: cast_nullable_to_non_nullable
          : sha as String,
      hash: hash == const $CopyWithPlaceholder() || hash == null
          ? _value.hash
          // ignore: cast_nullable_to_non_nullable
          : hash as String,
    );
  }
}

extension $PluginCapabilityConsentBodyCopyWith on PluginCapabilityConsentBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPluginCapabilityConsentBody.copyWith(...)` or `instanceOfPluginCapabilityConsentBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PluginCapabilityConsentBodyCWProxy get copyWith =>
      _$PluginCapabilityConsentBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PluginCapabilityConsentBody _$PluginCapabilityConsentBodyFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PluginCapabilityConsentBody', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['sha', 'hash']);
  final val = PluginCapabilityConsentBody(
    sha: $checkedConvert('sha', (v) => v as String),
    hash: $checkedConvert('hash', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$PluginCapabilityConsentBodyToJson(
  PluginCapabilityConsentBody instance,
) => <String, dynamic>{'sha': instance.sha, 'hash': instance.hash};
