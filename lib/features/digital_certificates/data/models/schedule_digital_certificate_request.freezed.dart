// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_digital_certificate_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ScheduleDigitalCertificateRequest _$ScheduleDigitalCertificateRequestFromJson(
    Map<String, dynamic> json) {
  return _ScheduleDigitalCertificateRequest.fromJson(json);
}

/// @nodoc
mixin _$ScheduleDigitalCertificateRequest {
  DigitalCertificateScheduleType get type => throw _privateConstructorUsedError;
  set type(DigitalCertificateScheduleType value) =>
      throw _privateConstructorUsedError;
  DigitalCertificateType get digitalCertificateType =>
      throw _privateConstructorUsedError;
  set digitalCertificateType(DigitalCertificateType value) =>
      throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  set date(DateTime value) => throw _privateConstructorUsedError;
  DateTime get time => throw _privateConstructorUsedError;
  set time(DateTime value) => throw _privateConstructorUsedError;
  int? get placeId => throw _privateConstructorUsedError;
  set placeId(int? value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ScheduleDigitalCertificateRequestCopyWith<ScheduleDigitalCertificateRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScheduleDigitalCertificateRequestCopyWith<$Res> {
  factory $ScheduleDigitalCertificateRequestCopyWith(
          ScheduleDigitalCertificateRequest value,
          $Res Function(ScheduleDigitalCertificateRequest) then) =
      _$ScheduleDigitalCertificateRequestCopyWithImpl<$Res,
          ScheduleDigitalCertificateRequest>;
  @useResult
  $Res call(
      {DigitalCertificateScheduleType type,
      DigitalCertificateType digitalCertificateType,
      DateTime date,
      DateTime time,
      int? placeId});
}

/// @nodoc
class _$ScheduleDigitalCertificateRequestCopyWithImpl<$Res,
        $Val extends ScheduleDigitalCertificateRequest>
    implements $ScheduleDigitalCertificateRequestCopyWith<$Res> {
  _$ScheduleDigitalCertificateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? digitalCertificateType = null,
    Object? date = null,
    Object? time = null,
    Object? placeId = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateScheduleType,
      digitalCertificateType: null == digitalCertificateType
          ? _value.digitalCertificateType
          : digitalCertificateType // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateType,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScheduleDigitalCertificateRequestImplCopyWith<$Res>
    implements $ScheduleDigitalCertificateRequestCopyWith<$Res> {
  factory _$$ScheduleDigitalCertificateRequestImplCopyWith(
          _$ScheduleDigitalCertificateRequestImpl value,
          $Res Function(_$ScheduleDigitalCertificateRequestImpl) then) =
      __$$ScheduleDigitalCertificateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DigitalCertificateScheduleType type,
      DigitalCertificateType digitalCertificateType,
      DateTime date,
      DateTime time,
      int? placeId});
}

/// @nodoc
class __$$ScheduleDigitalCertificateRequestImplCopyWithImpl<$Res>
    extends _$ScheduleDigitalCertificateRequestCopyWithImpl<$Res,
        _$ScheduleDigitalCertificateRequestImpl>
    implements _$$ScheduleDigitalCertificateRequestImplCopyWith<$Res> {
  __$$ScheduleDigitalCertificateRequestImplCopyWithImpl(
      _$ScheduleDigitalCertificateRequestImpl _value,
      $Res Function(_$ScheduleDigitalCertificateRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? digitalCertificateType = null,
    Object? date = null,
    Object? time = null,
    Object? placeId = freezed,
  }) {
    return _then(_$ScheduleDigitalCertificateRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateScheduleType,
      digitalCertificateType: null == digitalCertificateType
          ? _value.digitalCertificateType
          : digitalCertificateType // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateType,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScheduleDigitalCertificateRequestImpl
    implements _ScheduleDigitalCertificateRequest {
  _$ScheduleDigitalCertificateRequestImpl(
      {required this.type,
      required this.digitalCertificateType,
      required this.date,
      required this.time,
      this.placeId});

  factory _$ScheduleDigitalCertificateRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ScheduleDigitalCertificateRequestImplFromJson(json);

  @override
  DigitalCertificateScheduleType type;
  @override
  DigitalCertificateType digitalCertificateType;
  @override
  DateTime date;
  @override
  DateTime time;
  @override
  int? placeId;

  @override
  String toString() {
    return 'ScheduleDigitalCertificateRequest(type: $type, digitalCertificateType: $digitalCertificateType, date: $date, time: $time, placeId: $placeId)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ScheduleDigitalCertificateRequestImplCopyWith<
          _$ScheduleDigitalCertificateRequestImpl>
      get copyWith => __$$ScheduleDigitalCertificateRequestImplCopyWithImpl<
          _$ScheduleDigitalCertificateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScheduleDigitalCertificateRequestImplToJson(
      this,
    );
  }
}

abstract class _ScheduleDigitalCertificateRequest
    implements ScheduleDigitalCertificateRequest {
  factory _ScheduleDigitalCertificateRequest(
      {required DigitalCertificateScheduleType type,
      required DigitalCertificateType digitalCertificateType,
      required DateTime date,
      required DateTime time,
      int? placeId}) = _$ScheduleDigitalCertificateRequestImpl;

  factory _ScheduleDigitalCertificateRequest.fromJson(
          Map<String, dynamic> json) =
      _$ScheduleDigitalCertificateRequestImpl.fromJson;

  @override
  DigitalCertificateScheduleType get type;
  set type(DigitalCertificateScheduleType value);
  @override
  DigitalCertificateType get digitalCertificateType;
  set digitalCertificateType(DigitalCertificateType value);
  @override
  DateTime get date;
  set date(DateTime value);
  @override
  DateTime get time;
  set time(DateTime value);
  @override
  int? get placeId;
  set placeId(int? value);
  @override
  @JsonKey(ignore: true)
  _$$ScheduleDigitalCertificateRequestImplCopyWith<
          _$ScheduleDigitalCertificateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
