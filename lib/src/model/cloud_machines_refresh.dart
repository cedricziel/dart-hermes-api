//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cloud_machines_refresh.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CloudMachinesRefresh {
  /// Returns a new [CloudMachinesRefresh] instance.
  CloudMachinesRefresh({this.accountId});

  @JsonKey(name: r'accountId', required: false, includeIfNull: false)
  final String? accountId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CloudMachinesRefresh && other.accountId == accountId;

  @override
  int get hashCode => (accountId == null ? 0 : accountId.hashCode);

  factory CloudMachinesRefresh.fromJson(Map<String, dynamic> json) =>
      _$CloudMachinesRefreshFromJson(json);

  Map<String, dynamic> toJson() => _$CloudMachinesRefreshToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
