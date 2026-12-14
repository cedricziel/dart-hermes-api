// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cloud_agent_token_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CloudAgentTokenRequestCWProxy {
  CloudAgentTokenRequest rejectedToken(String? rejectedToken);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CloudAgentTokenRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CloudAgentTokenRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  CloudAgentTokenRequest call({String? rejectedToken});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCloudAgentTokenRequest.copyWith(...)` or call `instanceOfCloudAgentTokenRequest.copyWith.fieldName(value)` for a single field.
class _$CloudAgentTokenRequestCWProxyImpl
    implements _$CloudAgentTokenRequestCWProxy {
  const _$CloudAgentTokenRequestCWProxyImpl(this._value);

  final CloudAgentTokenRequest _value;

  @override
  CloudAgentTokenRequest rejectedToken(String? rejectedToken) =>
      call(rejectedToken: rejectedToken);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CloudAgentTokenRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CloudAgentTokenRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  CloudAgentTokenRequest call({
    Object? rejectedToken = const $CopyWithPlaceholder(),
  }) {
    return CloudAgentTokenRequest(
      rejectedToken: rejectedToken == const $CopyWithPlaceholder()
          ? _value.rejectedToken
          // ignore: cast_nullable_to_non_nullable
          : rejectedToken as String?,
    );
  }
}

extension $CloudAgentTokenRequestCopyWith on CloudAgentTokenRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCloudAgentTokenRequest.copyWith(...)` or `instanceOfCloudAgentTokenRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CloudAgentTokenRequestCWProxy get copyWith =>
      _$CloudAgentTokenRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CloudAgentTokenRequest _$CloudAgentTokenRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CloudAgentTokenRequest', json, ($checkedConvert) {
  final val = CloudAgentTokenRequest(
    rejectedToken: $checkedConvert('rejectedToken', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CloudAgentTokenRequestToJson(
  CloudAgentTokenRequest instance,
) => <String, dynamic>{'rejectedToken': ?instance.rejectedToken};
