// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cloud_machines_refresh.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CloudMachinesRefreshCWProxy {
  CloudMachinesRefresh accountId(String? accountId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CloudMachinesRefresh(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CloudMachinesRefresh(...).copyWith(id: 12, name: "My name")
  /// ```
  CloudMachinesRefresh call({String? accountId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCloudMachinesRefresh.copyWith(...)` or call `instanceOfCloudMachinesRefresh.copyWith.fieldName(value)` for a single field.
class _$CloudMachinesRefreshCWProxyImpl
    implements _$CloudMachinesRefreshCWProxy {
  const _$CloudMachinesRefreshCWProxyImpl(this._value);

  final CloudMachinesRefresh _value;

  @override
  CloudMachinesRefresh accountId(String? accountId) =>
      call(accountId: accountId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CloudMachinesRefresh(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CloudMachinesRefresh(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  CloudMachinesRefresh call({
    Object? accountId = const $CopyWithPlaceholder(),
  }) {
    return CloudMachinesRefresh(
      accountId: accountId == const $CopyWithPlaceholder()
          ? _value.accountId
          // ignore: cast_nullable_to_non_nullable
          : accountId as String?,
    );
  }
}

extension $CloudMachinesRefreshCopyWith on CloudMachinesRefresh {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCloudMachinesRefresh.copyWith(...)` or `instanceOfCloudMachinesRefresh.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CloudMachinesRefreshCWProxy get copyWith =>
      _$CloudMachinesRefreshCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CloudMachinesRefresh _$CloudMachinesRefreshFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CloudMachinesRefresh', json, ($checkedConvert) {
  final val = CloudMachinesRefresh(
    accountId: $checkedConvert('accountId', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CloudMachinesRefreshToJson(
  CloudMachinesRefresh instance,
) => <String, dynamic>{'accountId': ?instance.accountId};
