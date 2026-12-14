//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fs_rename.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FsRename {
  /// Returns a new [FsRename] instance.
  FsRename({required this.path, required this.name});

  @JsonKey(name: r'path', required: true, includeIfNull: false)
  final String path;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FsRename && other.path == path && other.name == name;

  @override
  int get hashCode => path.hashCode + name.hashCode;

  factory FsRename.fromJson(Map<String, dynamic> json) =>
      _$FsRenameFromJson(json);

  Map<String, dynamic> toJson() => _$FsRenameToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
