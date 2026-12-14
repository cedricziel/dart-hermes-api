//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'preferences_patch.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PreferencesPatch {
  /// Returns a new [PreferencesPatch] instance.
  PreferencesPatch({this.values, this.bases, this.seed = false});

  @JsonKey(name: r'values', required: false, includeIfNull: false)
  final Map<String, String?>? values;

  @JsonKey(name: r'bases', required: false, includeIfNull: false)
  final Map<String, String?>? bases;

  @JsonKey(
    defaultValue: false,
    name: r'seed',
    required: false,
    includeIfNull: false,
  )
  final bool? seed;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PreferencesPatch &&
          other.values == values &&
          other.bases == bases &&
          other.seed == seed;

  @override
  int get hashCode => values.hashCode + bases.hashCode + seed.hashCode;

  factory PreferencesPatch.fromJson(Map<String, dynamic> json) =>
      _$PreferencesPatchFromJson(json);

  Map<String, dynamic> toJson() => _$PreferencesPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
