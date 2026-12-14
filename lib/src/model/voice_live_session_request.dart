//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'voice_live_session_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VoiceLiveSessionRequest {
  /// Returns a new [VoiceLiveSessionRequest] instance.
  VoiceLiveSessionRequest({
    this.engine = 'gpt-live',

    this.sdp = '',

    this.history,

    this.model,

    this.voice,

    this.resumeHandle = '',

    this.noSearch = false,
  });

  @JsonKey(
    defaultValue: 'gpt-live',
    name: r'engine',
    required: false,
    includeIfNull: false,
  )
  final String? engine;

  @JsonKey(
    defaultValue: '',
    name: r'sdp',
    required: false,
    includeIfNull: false,
  )
  final String? sdp;

  @JsonKey(name: r'history', required: false, includeIfNull: false)
  final List<Object>? history;

  @JsonKey(name: r'model', required: false, includeIfNull: false)
  final String? model;

  @JsonKey(name: r'voice', required: false, includeIfNull: false)
  final String? voice;

  @JsonKey(
    defaultValue: '',
    name: r'resume_handle',
    required: false,
    includeIfNull: false,
  )
  final String? resumeHandle;

  @JsonKey(
    defaultValue: false,
    name: r'no_search',
    required: false,
    includeIfNull: false,
  )
  final bool? noSearch;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VoiceLiveSessionRequest &&
          other.engine == engine &&
          other.sdp == sdp &&
          other.history == history &&
          other.model == model &&
          other.voice == voice &&
          other.resumeHandle == resumeHandle &&
          other.noSearch == noSearch;

  @override
  int get hashCode =>
      engine.hashCode +
      sdp.hashCode +
      (history == null ? 0 : history.hashCode) +
      (model == null ? 0 : model.hashCode) +
      (voice == null ? 0 : voice.hashCode) +
      resumeHandle.hashCode +
      noSearch.hashCode;

  factory VoiceLiveSessionRequest.fromJson(Map<String, dynamic> json) =>
      _$VoiceLiveSessionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VoiceLiveSessionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
