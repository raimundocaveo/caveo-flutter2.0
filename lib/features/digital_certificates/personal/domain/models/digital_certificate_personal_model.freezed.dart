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

Place _$PlaceFromJson(Map<String, dynamic> json) {
  return _Place.fromJson(json);
}

/// @nodoc
mixin _$Place {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  set address(String value) => throw _privateConstructorUsedError;
  String get distance => throw _privateConstructorUsedError;
  set distance(String value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlaceCopyWith<Place> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceCopyWith<$Res> {
  factory $PlaceCopyWith(Place value, $Res Function(Place) then) =
      _$PlaceCopyWithImpl<$Res, Place>;
  @useResult
  $Res call({int id, String address, String distance});
}

/// @nodoc
class _$PlaceCopyWithImpl<$Res, $Val extends Place>
    implements $PlaceCopyWith<$Res> {
  _$PlaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? address = null,
    Object? distance = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlaceImplCopyWith<$Res> implements $PlaceCopyWith<$Res> {
  factory _$$PlaceImplCopyWith(
          _$PlaceImpl value, $Res Function(_$PlaceImpl) then) =
      __$$PlaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String address, String distance});
}

/// @nodoc
class __$$PlaceImplCopyWithImpl<$Res>
    extends _$PlaceCopyWithImpl<$Res, _$PlaceImpl>
    implements _$$PlaceImplCopyWith<$Res> {
  __$$PlaceImplCopyWithImpl(
      _$PlaceImpl _value, $Res Function(_$PlaceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? address = null,
    Object? distance = null,
  }) {
    return _then(_$PlaceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlaceImpl implements _Place {
  _$PlaceImpl(
      {required this.id, required this.address, required this.distance});

  factory _$PlaceImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlaceImplFromJson(json);

  @override
  int id;
  @override
  String address;
  @override
  String distance;

  @override
  String toString() {
    return 'Place(id: $id, address: $address, distance: $distance)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceImplCopyWith<_$PlaceImpl> get copyWith =>
      __$$PlaceImplCopyWithImpl<_$PlaceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlaceImplToJson(
      this,
    );
  }
}

abstract class _Place implements Place {
  factory _Place(
      {required int id,
      required String address,
      required String distance}) = _$PlaceImpl;

  factory _Place.fromJson(Map<String, dynamic> json) = _$PlaceImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get address;
  set address(String value);
  @override
  String get distance;
  set distance(String value);
  @override
  @JsonKey(ignore: true)
  _$$PlaceImplCopyWith<_$PlaceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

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
  Place? get place => throw _privateConstructorUsedError;
  set place(Place? value) => throw _privateConstructorUsedError;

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
      Place? place});

  $PlaceCopyWith<$Res>? get place;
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
              as Place?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlaceCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $PlaceCopyWith<$Res>(_value.place!, (value) {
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
      Place? place});

  @override
  $PlaceCopyWith<$Res>? get place;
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
              as Place?,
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
  Place? place;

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
      Place? place}) = _$DigitalCertificatePersonalModelImpl;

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
  Place? get place;
  set place(Place? value);
  @override
  @JsonKey(ignore: true)
  _$$DigitalCertificatePersonalModelImplCopyWith<
          _$DigitalCertificatePersonalModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
