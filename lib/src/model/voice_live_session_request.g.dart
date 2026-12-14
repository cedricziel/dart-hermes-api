// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_live_session_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VoiceLiveSessionRequestCWProxy {
  VoiceLiveSessionRequest engine(String? engine);

  VoiceLiveSessionRequest sdp(String? sdp);

  VoiceLiveSessionRequest history(List<Object>? history);

  VoiceLiveSessionRequest model(String? model);

  VoiceLiveSessionRequest voice(String? voice);

  VoiceLiveSessionRequest resumeHandle(String? resumeHandle);

  VoiceLiveSessionRequest noSearch(bool? noSearch);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VoiceLiveSessionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VoiceLiveSessionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  VoiceLiveSessionRequest call({
    String? engine,
    String? sdp,
    List<Object>? history,
    String? model,
    String? voice,
    String? resumeHandle,
    bool? noSearch,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVoiceLiveSessionRequest.copyWith(...)` or call `instanceOfVoiceLiveSessionRequest.copyWith.fieldName(value)` for a single field.
class _$VoiceLiveSessionRequestCWProxyImpl
    implements _$VoiceLiveSessionRequestCWProxy {
  const _$VoiceLiveSessionRequestCWProxyImpl(this._value);

  final VoiceLiveSessionRequest _value;

  @override
  VoiceLiveSessionRequest engine(String? engine) => call(engine: engine);

  @override
  VoiceLiveSessionRequest sdp(String? sdp) => call(sdp: sdp);

  @override
  VoiceLiveSessionRequest history(List<Object>? history) =>
      call(history: history);

  @override
  VoiceLiveSessionRequest model(String? model) => call(model: model);

  @override
  VoiceLiveSessionRequest voice(String? voice) => call(voice: voice);

  @override
  VoiceLiveSessionRequest resumeHandle(String? resumeHandle) =>
      call(resumeHandle: resumeHandle);

  @override
  VoiceLiveSessionRequest noSearch(bool? noSearch) => call(noSearch: noSearch);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VoiceLiveSessionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VoiceLiveSessionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VoiceLiveSessionRequest call({
    Object? engine = const $CopyWithPlaceholder(),
    Object? sdp = const $CopyWithPlaceholder(),
    Object? history = const $CopyWithPlaceholder(),
    Object? model = const $CopyWithPlaceholder(),
    Object? voice = const $CopyWithPlaceholder(),
    Object? resumeHandle = const $CopyWithPlaceholder(),
    Object? noSearch = const $CopyWithPlaceholder(),
  }) {
    return VoiceLiveSessionRequest(
      engine: engine == const $CopyWithPlaceholder()
          ? _value.engine
          // ignore: cast_nullable_to_non_nullable
          : engine as String?,
      sdp: sdp == const $CopyWithPlaceholder()
          ? _value.sdp
          // ignore: cast_nullable_to_non_nullable
          : sdp as String?,
      history: history == const $CopyWithPlaceholder()
          ? _value.history
          // ignore: cast_nullable_to_non_nullable
          : history as List<Object>?,
      model: model == const $CopyWithPlaceholder()
          ? _value.model
          // ignore: cast_nullable_to_non_nullable
          : model as String?,
      voice: voice == const $CopyWithPlaceholder()
          ? _value.voice
          // ignore: cast_nullable_to_non_nullable
          : voice as String?,
      resumeHandle: resumeHandle == const $CopyWithPlaceholder()
          ? _value.resumeHandle
          // ignore: cast_nullable_to_non_nullable
          : resumeHandle as String?,
      noSearch: noSearch == const $CopyWithPlaceholder()
          ? _value.noSearch
          // ignore: cast_nullable_to_non_nullable
          : noSearch as bool?,
    );
  }
}

extension $VoiceLiveSessionRequestCopyWith on VoiceLiveSessionRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVoiceLiveSessionRequest.copyWith(...)` or `instanceOfVoiceLiveSessionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VoiceLiveSessionRequestCWProxy get copyWith =>
      _$VoiceLiveSessionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceLiveSessionRequest _$VoiceLiveSessionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VoiceLiveSessionRequest',
  json,
  ($checkedConvert) {
    final val = VoiceLiveSessionRequest(
      engine: $checkedConvert('engine', (v) => v as String? ?? 'gpt-live'),
      sdp: $checkedConvert('sdp', (v) => v as String? ?? ''),
      history: $checkedConvert(
        'history',
        (v) => (v as List<dynamic>?)?.map((e) => e as Object).toList(),
      ),
      model: $checkedConvert('model', (v) => v as String?),
      voice: $checkedConvert('voice', (v) => v as String?),
      resumeHandle: $checkedConvert('resume_handle', (v) => v as String? ?? ''),
      noSearch: $checkedConvert('no_search', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {'resumeHandle': 'resume_handle', 'noSearch': 'no_search'},
);

Map<String, dynamic> _$VoiceLiveSessionRequestToJson(
  VoiceLiveSessionRequest instance,
) => <String, dynamic>{
  'engine': ?instance.engine,
  'sdp': ?instance.sdp,
  'history': ?instance.history,
  'model': ?instance.model,
  'voice': ?instance.voice,
  'resume_handle': ?instance.resumeHandle,
  'no_search': ?instance.noSearch,
};
