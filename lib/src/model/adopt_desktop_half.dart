//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'adopt_desktop_half.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdoptDesktopHalf {
  /// Returns a new [AdoptDesktopHalf] instance.
  AdoptDesktopHalf({required this.name, required this.profile});

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'profile', required: true, includeIfNull: false)
  final String profile;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdoptDesktopHalf &&
          other.name == name &&
          other.profile == profile;

  @override
  int get hashCode => name.hashCode + profile.hashCode;

  factory AdoptDesktopHalf.fromJson(Map<String, dynamic> json) =>
      _$AdoptDesktopHalfFromJson(json);

  Map<String, dynamic> toJson() => _$AdoptDesktopHalfToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
