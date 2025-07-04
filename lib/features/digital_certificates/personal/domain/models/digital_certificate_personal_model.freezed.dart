// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'digital_certificate_personal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DigitalCertificatePersonalModel _$DigitalCertificatePersonalModelFromJson(
    Map<String, dynamic> json) {
  return _DigitalCertificatePersonalModel.fromJson(json);
}

/// @nodoc
mixin _$DigitalCertificatePersonalModel {
  DigitalCertificateScheduleType get scheduleType =>
      throw _privateConstructorUsedError;
  set scheduleType(DigitalCertificateScheduleType value) =>
      throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;
  set date(DateTime? value) => throw _privateConstructorUsedError;
  DateTime? get time => throw _privateConstructorUsedError;
  set time(DateTime? value) => throw _privateConstructorUsedError;
  DigitalCertificatePlace? get place => throw _privateConstructorUsedError;
  set place(DigitalCertificatePlace? value) =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DigitalCertificatePersonalModelCopyWith<DigitalCertificatePersonalModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DigitalCertificatePersonalModelCopyWith<$Res> {
  factory $DigitalCertificatePersonalModelCopyWith(
          DigitalCertificatePersonalModel value,
          $Res Function(DigitalCertificatePersonalModel) then) =
      _$DigitalCertificatePersonalModelCopyWithImpl<$Res,
          DigitalCertificatePersonalModel>;
  @useResult
  $Res call(
      {DigitalCertificateScheduleType scheduleType,
      DateTime? date,
      DateTime? time,
      DigitalCertificatePlace? place});

  $DigitalCertificatePlaceCopyWith<$Res>? get place;
}

/// @nodoc
class _$DigitalCertificatePersonalModelCopyWithImpl<$Res,
        $Val extends DigitalCertificatePersonalModel>
    implements $DigitalCertificatePersonalModelCopyWith<$Res> {
  _$DigitalCertificatePersonalModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? scheduleType = null,
    Object? date = freezed,
    Object? time = freezed,
    Object? place = freezed,
  }) {
    return _then(_value.copyWith(
      scheduleType: null == scheduleType
          ? _value.scheduleType
          : scheduleType // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateScheduleType,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as DigitalCertificatePlace?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DigitalCertificatePlaceCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $DigitalCertificatePlaceCopyWith<$Res>(_value.place!, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DigitalCertificatePersonalModelImplCopyWith<$Res>
    implements $DigitalCertificatePersonalModelCopyWith<$Res> {
  factory _$$DigitalCertificatePersonalModelImplCopyWith(
          _$DigitalCertificatePersonalModelImpl value,
          $Res Function(_$DigitalCertificatePersonalModelImpl) then) =
      __$$DigitalCertificatePersonalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DigitalCertificateScheduleType scheduleType,
      DateTime? date,
      DateTime? time,
      DigitalCertificatePlace? place});

  @override
  $DigitalCertificatePlaceCopyWith<$Res>? get place;
}

/// @nodoc
class __$$DigitalCertificatePersonalModelImplCopyWithImpl<$Res>
    extends _$DigitalCertificatePersonalModelCopyWithImpl<$Res,
        _$DigitalCertificatePersonalModelImpl>
    implements _$$DigitalCertificatePersonalModelImplCopyWith<$Res> {
  __$$DigitalCertificatePersonalModelImplCopyWithImpl(
      _$DigitalCertificatePersonalModelImpl _value,
      $Res Function(_$DigitalCertificatePersonalModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? scheduleType = null,
    Object? date = freezed,
    Object? time = freezed,
    Object? place = freezed,
  }) {
    return _then(_$DigitalCertificatePersonalModelImpl(
      scheduleType: null == scheduleType
          ? _value.scheduleType
          : scheduleType // ignore: cast_nullable_to_non_nullable
              as DigitalCertificateScheduleType,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      time: freezed == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as DigitalCertificatePlace?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DigitalCertificatePersonalModelImpl
    implements _DigitalCertificatePersonalModel {
  _$DigitalCertificatePersonalModelImpl(
      {required this.scheduleType, this.date, this.time, this.place});

  factory _$DigitalCertificatePersonalModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DigitalCertificatePersonalModelImplFromJson(json);

  @override
  DigitalCertificateScheduleType scheduleType;
  @override
  DateTime? date;
  @override
  DateTime? time;
  @override
  DigitalCertificatePlace? place;

  @override
  String toString() {
    return 'DigitalCertificatePersonalModel(scheduleType: $scheduleType, date: $date, time: $time, place: $place)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DigitalCertificatePersonalModelImplCopyWith<
          _$DigitalCertificatePersonalModelImpl>
      get copyWith => __$$DigitalCertificatePersonalModelImplCopyWithImpl<
          _$DigitalCertificatePersonalModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DigitalCertificatePersonalModelImplToJson(
      this,
    );
  }
}

abstract class _DigitalCertificatePersonalModel
    implements DigitalCertificatePersonalModel {
  factory _DigitalCertificatePersonalModel(
      {required DigitalCertificateScheduleType scheduleType,
      DateTime? date,
      DateTime? time,
      DigitalCertificatePlace? place}) = _$DigitalCertificatePersonalModelImpl;

  factory _DigitalCertificatePersonalModel.fromJson(Map<String, dynamic> json) =
      _$DigitalCertificatePersonalModelImpl.fromJson;

  @override
  DigitalCertificateScheduleType get scheduleType;
  set scheduleType(DigitalCertificateScheduleType value);
  @override
  DateTime? get date;
  set date(DateTime? value);
  @override
  DateTime? get time;
  set time(DateTime? value);
  @override
  DigitalCertificatePlace? get place;
  set place(DigitalCertificatePlace? value);
  @override
  @JsonKey(ignore: true)
  _$$DigitalCertificatePersonalModelImplCopyWith<
          _$DigitalCertificatePersonalModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
