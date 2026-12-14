// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_claim_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PoolClaimBodyCWProxy {
  PoolClaimBody authJson(Map<String, Object>? authJson);

  PoolClaimBody env(Map<String, String>? env);

  PoolClaimBody config(Map<String, Object>? config);

  PoolClaimBody soul(String? soul);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PoolClaimBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PoolClaimBody(...).copyWith(id: 12, name: "My name")
  /// ```
  PoolClaimBody call({
    Map<String, Object>? authJson,
    Map<String, String>? env,
    Map<String, Object>? config,
    String? soul,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPoolClaimBody.copyWith(...)` or call `instanceOfPoolClaimBody.copyWith.fieldName(value)` for a single field.
class _$PoolClaimBodyCWProxyImpl implements _$PoolClaimBodyCWProxy {
  const _$PoolClaimBodyCWProxyImpl(this._value);

  final PoolClaimBody _value;

  @override
  PoolClaimBody authJson(Map<String, Object>? authJson) =>
      call(authJson: authJson);

  @override
  PoolClaimBody env(Map<String, String>? env) => call(env: env);

  @override
  PoolClaimBody config(Map<String, Object>? config) => call(config: config);

  @override
  PoolClaimBody soul(String? soul) => call(soul: soul);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PoolClaimBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PoolClaimBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PoolClaimBody call({
    Object? authJson = const $CopyWithPlaceholder(),
    Object? env = const $CopyWithPlaceholder(),
    Object? config = const $CopyWithPlaceholder(),
    Object? soul = const $CopyWithPlaceholder(),
  }) {
    return PoolClaimBody(
      authJson: authJson == const $CopyWithPlaceholder()
          ? _value.authJson
          // ignore: cast_nullable_to_non_nullable
          : authJson as Map<String, Object>?,
      env: env == const $CopyWithPlaceholder()
          ? _value.env
          // ignore: cast_nullable_to_non_nullable
          : env as Map<String, String>?,
      config: config == const $CopyWithPlaceholder()
          ? _value.config
          // ignore: cast_nullable_to_non_nullable
          : config as Map<String, Object>?,
      soul: soul == const $CopyWithPlaceholder()
          ? _value.soul
          // ignore: cast_nullable_to_non_nullable
          : soul as String?,
    );
  }
}

extension $PoolClaimBodyCopyWith on PoolClaimBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPoolClaimBody.copyWith(...)` or `instanceOfPoolClaimBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PoolClaimBodyCWProxy get copyWith => _$PoolClaimBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoolClaimBody _$PoolClaimBodyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PoolClaimBody', json, ($checkedConvert) {
      final val = PoolClaimBody(
        authJson: $checkedConvert(
          'auth_json',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
        env: $checkedConvert(
          'env',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as String),
              ) ??
              {},
        ),
        config: $checkedConvert(
          'config',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as Object),
              ) ??
              {},
        ),
        soul: $checkedConvert('soul', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'authJson': 'auth_json'});

Map<String, dynamic> _$PoolClaimBodyToJson(PoolClaimBody instance) =>
    <String, dynamic>{
      'auth_json': ?instance.authJson,
      'env': ?instance.env,
      'config': ?instance.config,
      'soul': ?instance.soul,
    };
