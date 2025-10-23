// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_cities_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetOpeningCitiesResponse _$GetOpeningCitiesResponseFromJson(
    Map<String, dynamic> json) {
  return _GetOpeningCitiesResponse.fromJson(json);
}

/// @nodoc
mixin _$GetOpeningCitiesResponse {
  List<OpeningCity> get cities => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<OpeningCity> cities) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<OpeningCity> cities)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<OpeningCity> cities)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOpeningCitiesResponse value) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOpeningCitiesResponse value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOpeningCitiesResponse value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetOpeningCitiesResponseCopyWith<GetOpeningCitiesResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetOpeningCitiesResponseCopyWith<$Res> {
  factory $GetOpeningCitiesResponseCopyWith(GetOpeningCitiesResponse value,
          $Res Function(GetOpeningCitiesResponse) then) =
      _$GetOpeningCitiesResponseCopyWithImpl<$Res, GetOpeningCitiesResponse>;
  @useResult
  $Res call({List<OpeningCity> cities});
}

/// @nodoc
class _$GetOpeningCitiesResponseCopyWithImpl<$Res,
        $Val extends GetOpeningCitiesResponse>
    implements $GetOpeningCitiesResponseCopyWith<$Res> {
  _$GetOpeningCitiesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cities = null,
  }) {
    return _then(_value.copyWith(
      cities: null == cities
          ? _value.cities
          : cities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetOpeningCitiesResponseImplCopyWith<$Res>
    implements $GetOpeningCitiesResponseCopyWith<$Res> {
  factory _$$GetOpeningCitiesResponseImplCopyWith(
          _$GetOpeningCitiesResponseImpl value,
          $Res Function(_$GetOpeningCitiesResponseImpl) then) =
      __$$GetOpeningCitiesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<OpeningCity> cities});
}

/// @nodoc
class __$$GetOpeningCitiesResponseImplCopyWithImpl<$Res>
    extends _$GetOpeningCitiesResponseCopyWithImpl<$Res,
        _$GetOpeningCitiesResponseImpl>
    implements _$$GetOpeningCitiesResponseImplCopyWith<$Res> {
  __$$GetOpeningCitiesResponseImplCopyWithImpl(
      _$GetOpeningCitiesResponseImpl _value,
      $Res Function(_$GetOpeningCitiesResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cities = null,
  }) {
    return _then(_$GetOpeningCitiesResponseImpl(
      cities: null == cities
          ? _value._cities
          : cities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOpeningCitiesResponseImpl implements _GetOpeningCitiesResponse {
  const _$GetOpeningCitiesResponseImpl(
      {required final List<OpeningCity> cities})
      : _cities = cities;

  factory _$GetOpeningCitiesResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetOpeningCitiesResponseImplFromJson(json);

  final List<OpeningCity> _cities;
  @override
  List<OpeningCity> get cities {
    if (_cities is EqualUnmodifiableListView) return _cities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cities);
  }

  @override
  String toString() {
    return 'GetOpeningCitiesResponse.success(cities: $cities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOpeningCitiesResponseImpl &&
            const DeepCollectionEquality().equals(other._cities, _cities));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_cities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOpeningCitiesResponseImplCopyWith<_$GetOpeningCitiesResponseImpl>
      get copyWith => __$$GetOpeningCitiesResponseImplCopyWithImpl<
          _$GetOpeningCitiesResponseImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<OpeningCity> cities) success,
  }) {
    return success(cities);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<OpeningCity> cities)? success,
  }) {
    return success?.call(cities);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<OpeningCity> cities)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(cities);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetOpeningCitiesResponse value) success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetOpeningCitiesResponse value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetOpeningCitiesResponse value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetOpeningCitiesResponseImplToJson(
      this,
    );
  }
}

abstract class _GetOpeningCitiesResponse implements GetOpeningCitiesResponse {
  const factory _GetOpeningCitiesResponse(
          {required final List<OpeningCity> cities}) =
      _$GetOpeningCitiesResponseImpl;

  factory _GetOpeningCitiesResponse.fromJson(Map<String, dynamic> json) =
      _$GetOpeningCitiesResponseImpl.fromJson;

  @override
  List<OpeningCity> get cities;
  @override
  @JsonKey(ignore: true)
  _$$GetOpeningCitiesResponseImplCopyWith<_$GetOpeningCitiesResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OpeningCity _$OpeningCityFromJson(Map<String, dynamic> json) {
  return _OpeningCity.fromJson(json);
}

/// @nodoc
mixin _$OpeningCity {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get isSupported => throw _privateConstructorUsedError;
  OpeningState get state => throw _privateConstructorUsedError;
  PropertyType? get addressType => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OpeningCityCopyWith<OpeningCity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OpeningCityCopyWith<$Res> {
  factory $OpeningCityCopyWith(
          OpeningCity value, $Res Function(OpeningCity) then) =
      _$OpeningCityCopyWithImpl<$Res, OpeningCity>;
  @useResult
  $Res call(
      {int id,
      String name,
      bool isSupported,
      OpeningState state,
      PropertyType? addressType});

  $OpeningStateCopyWith<$Res> get state;
}

/// @nodoc
class _$OpeningCityCopyWithImpl<$Res, $Val extends OpeningCity>
    implements $OpeningCityCopyWith<$Res> {
  _$OpeningCityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isSupported = null,
    Object? state = null,
    Object? addressType = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isSupported: null == isSupported
          ? _value.isSupported
          : isSupported // ignore: cast_nullable_to_non_nullable
              as bool,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as OpeningState,
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as PropertyType?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OpeningStateCopyWith<$Res> get state {
    return $OpeningStateCopyWith<$Res>(_value.state, (value) {
      return _then(_value.copyWith(state: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OpeningCityImplCopyWith<$Res>
    implements $OpeningCityCopyWith<$Res> {
  factory _$$OpeningCityImplCopyWith(
          _$OpeningCityImpl value, $Res Function(_$OpeningCityImpl) then) =
      __$$OpeningCityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      bool isSupported,
      OpeningState state,
      PropertyType? addressType});

  @override
  $OpeningStateCopyWith<$Res> get state;
}

/// @nodoc
class __$$OpeningCityImplCopyWithImpl<$Res>
    extends _$OpeningCityCopyWithImpl<$Res, _$OpeningCityImpl>
    implements _$$OpeningCityImplCopyWith<$Res> {
  __$$OpeningCityImplCopyWithImpl(
      _$OpeningCityImpl _value, $Res Function(_$OpeningCityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isSupported = null,
    Object? state = null,
    Object? addressType = freezed,
  }) {
    return _then(_$OpeningCityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isSupported: null == isSupported
          ? _value.isSupported
          : isSupported // ignore: cast_nullable_to_non_nullable
              as bool,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as OpeningState,
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as PropertyType?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OpeningCityImpl implements _OpeningCity {
  const _$OpeningCityImpl(
      {required this.id,
      required this.name,
      required this.isSupported,
      required this.state,
      required this.addressType});

  factory _$OpeningCityImpl.fromJson(Map<String, dynamic> json) =>
      _$$OpeningCityImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final bool isSupported;
  @override
  final OpeningState state;
  @override
  final PropertyType? addressType;

  @override
  String toString() {
    return 'OpeningCity(id: $id, name: $name, isSupported: $isSupported, state: $state, addressType: $addressType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OpeningCityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isSupported, isSupported) ||
                other.isSupported == isSupported) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.addressType, addressType) ||
                other.addressType == addressType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, isSupported, state, addressType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OpeningCityImplCopyWith<_$OpeningCityImpl> get copyWith =>
      __$$OpeningCityImplCopyWithImpl<_$OpeningCityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OpeningCityImplToJson(
      this,
    );
  }
}

abstract class _OpeningCity implements OpeningCity {
  const factory _OpeningCity(
      {required final int id,
      required final String name,
      required final bool isSupported,
      required final OpeningState state,
      required final PropertyType? addressType}) = _$OpeningCityImpl;

  factory _OpeningCity.fromJson(Map<String, dynamic> json) =
      _$OpeningCityImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  bool get isSupported;
  @override
  OpeningState get state;
  @override
  PropertyType? get addressType;
  @override
  @JsonKey(ignore: true)
  _$$OpeningCityImplCopyWith<_$OpeningCityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CapitalCity _$CapitalCityFromJson(Map<String, dynamic> json) {
  return _CapitalCity.fromJson(json);
}

/// @nodoc
mixin _$CapitalCity {
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CapitalCityCopyWith<CapitalCity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CapitalCityCopyWith<$Res> {
  factory $CapitalCityCopyWith(
          CapitalCity value, $Res Function(CapitalCity) then) =
      _$CapitalCityCopyWithImpl<$Res, CapitalCity>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$CapitalCityCopyWithImpl<$Res, $Val extends CapitalCity>
    implements $CapitalCityCopyWith<$Res> {
  _$CapitalCityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CapitalCityImplCopyWith<$Res>
    implements $CapitalCityCopyWith<$Res> {
  factory _$$CapitalCityImplCopyWith(
          _$CapitalCityImpl value, $Res Function(_$CapitalCityImpl) then) =
      __$$CapitalCityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$CapitalCityImplCopyWithImpl<$Res>
    extends _$CapitalCityCopyWithImpl<$Res, _$CapitalCityImpl>
    implements _$$CapitalCityImplCopyWith<$Res> {
  __$$CapitalCityImplCopyWithImpl(
      _$CapitalCityImpl _value, $Res Function(_$CapitalCityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$CapitalCityImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CapitalCityImpl implements _CapitalCity {
  const _$CapitalCityImpl({required this.name});

  factory _$CapitalCityImpl.fromJson(Map<String, dynamic> json) =>
      _$$CapitalCityImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'CapitalCity(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CapitalCityImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CapitalCityImplCopyWith<_$CapitalCityImpl> get copyWith =>
      __$$CapitalCityImplCopyWithImpl<_$CapitalCityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CapitalCityImplToJson(
      this,
    );
  }
}

abstract class _CapitalCity implements CapitalCity {
  const factory _CapitalCity({required final String name}) = _$CapitalCityImpl;

  factory _CapitalCity.fromJson(Map<String, dynamic> json) =
      _$CapitalCityImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CapitalCityImplCopyWith<_$CapitalCityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PriorityCity _$PriorityCityFromJson(Map<String, dynamic> json) {
  return _PriorityCity.fromJson(json);
}

/// @nodoc
mixin _$PriorityCity {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PriorityCityCopyWith<PriorityCity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PriorityCityCopyWith<$Res> {
  factory $PriorityCityCopyWith(
          PriorityCity value, $Res Function(PriorityCity) then) =
      _$PriorityCityCopyWithImpl<$Res, PriorityCity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$PriorityCityCopyWithImpl<$Res, $Val extends PriorityCity>
    implements $PriorityCityCopyWith<$Res> {
  _$PriorityCityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PriorityCityImplCopyWith<$Res>
    implements $PriorityCityCopyWith<$Res> {
  factory _$$PriorityCityImplCopyWith(
          _$PriorityCityImpl value, $Res Function(_$PriorityCityImpl) then) =
      __$$PriorityCityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$PriorityCityImplCopyWithImpl<$Res>
    extends _$PriorityCityCopyWithImpl<$Res, _$PriorityCityImpl>
    implements _$$PriorityCityImplCopyWith<$Res> {
  __$$PriorityCityImplCopyWithImpl(
      _$PriorityCityImpl _value, $Res Function(_$PriorityCityImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$PriorityCityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PriorityCityImpl implements _PriorityCity {
  const _$PriorityCityImpl({required this.id, required this.name});

  factory _$PriorityCityImpl.fromJson(Map<String, dynamic> json) =>
      _$$PriorityCityImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'PriorityCity(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PriorityCityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PriorityCityImplCopyWith<_$PriorityCityImpl> get copyWith =>
      __$$PriorityCityImplCopyWithImpl<_$PriorityCityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PriorityCityImplToJson(
      this,
    );
  }
}

abstract class _PriorityCity implements PriorityCity {
  const factory _PriorityCity(
      {required final int id, required final String name}) = _$PriorityCityImpl;

  factory _PriorityCity.fromJson(Map<String, dynamic> json) =
      _$PriorityCityImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$PriorityCityImplCopyWith<_$PriorityCityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OpeningState _$OpeningStateFromJson(Map<String, dynamic> json) {
  return _OpeningState.fromJson(json);
}

/// @nodoc
mixin _$OpeningState {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get uf => throw _privateConstructorUsedError;
  String get isoCode => throw _privateConstructorUsedError;
  bool get isSupported => throw _privateConstructorUsedError;
  CapitalCity get capitalCity => throw _privateConstructorUsedError;
  PriorityCity? get priorityCity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OpeningStateCopyWith<OpeningState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OpeningStateCopyWith<$Res> {
  factory $OpeningStateCopyWith(
          OpeningState value, $Res Function(OpeningState) then) =
      _$OpeningStateCopyWithImpl<$Res, OpeningState>;
  @useResult
  $Res call(
      {int id,
      String name,
      String uf,
      String isoCode,
      bool isSupported,
      CapitalCity capitalCity,
      PriorityCity? priorityCity});

  $CapitalCityCopyWith<$Res> get capitalCity;
  $PriorityCityCopyWith<$Res>? get priorityCity;
}

/// @nodoc
class _$OpeningStateCopyWithImpl<$Res, $Val extends OpeningState>
    implements $OpeningStateCopyWith<$Res> {
  _$OpeningStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? uf = null,
    Object? isoCode = null,
    Object? isSupported = null,
    Object? capitalCity = null,
    Object? priorityCity = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      uf: null == uf
          ? _value.uf
          : uf // ignore: cast_nullable_to_non_nullable
              as String,
      isoCode: null == isoCode
          ? _value.isoCode
          : isoCode // ignore: cast_nullable_to_non_nullable
              as String,
      isSupported: null == isSupported
          ? _value.isSupported
          : isSupported // ignore: cast_nullable_to_non_nullable
              as bool,
      capitalCity: null == capitalCity
          ? _value.capitalCity
          : capitalCity // ignore: cast_nullable_to_non_nullable
              as CapitalCity,
      priorityCity: freezed == priorityCity
          ? _value.priorityCity
          : priorityCity // ignore: cast_nullable_to_non_nullable
              as PriorityCity?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CapitalCityCopyWith<$Res> get capitalCity {
    return $CapitalCityCopyWith<$Res>(_value.capitalCity, (value) {
      return _then(_value.copyWith(capitalCity: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PriorityCityCopyWith<$Res>? get priorityCity {
    if (_value.priorityCity == null) {
      return null;
    }

    return $PriorityCityCopyWith<$Res>(_value.priorityCity!, (value) {
      return _then(_value.copyWith(priorityCity: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OpeningStateImplCopyWith<$Res>
    implements $OpeningStateCopyWith<$Res> {
  factory _$$OpeningStateImplCopyWith(
          _$OpeningStateImpl value, $Res Function(_$OpeningStateImpl) then) =
      __$$OpeningStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String uf,
      String isoCode,
      bool isSupported,
      CapitalCity capitalCity,
      PriorityCity? priorityCity});

  @override
  $CapitalCityCopyWith<$Res> get capitalCity;
  @override
  $PriorityCityCopyWith<$Res>? get priorityCity;
}

/// @nodoc
class __$$OpeningStateImplCopyWithImpl<$Res>
    extends _$OpeningStateCopyWithImpl<$Res, _$OpeningStateImpl>
    implements _$$OpeningStateImplCopyWith<$Res> {
  __$$OpeningStateImplCopyWithImpl(
      _$OpeningStateImpl _value, $Res Function(_$OpeningStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? uf = null,
    Object? isoCode = null,
    Object? isSupported = null,
    Object? capitalCity = null,
    Object? priorityCity = freezed,
  }) {
    return _then(_$OpeningStateImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      uf: null == uf
          ? _value.uf
          : uf // ignore: cast_nullable_to_non_nullable
              as String,
      isoCode: null == isoCode
          ? _value.isoCode
          : isoCode // ignore: cast_nullable_to_non_nullable
              as String,
      isSupported: null == isSupported
          ? _value.isSupported
          : isSupported // ignore: cast_nullable_to_non_nullable
              as bool,
      capitalCity: null == capitalCity
          ? _value.capitalCity
          : capitalCity // ignore: cast_nullable_to_non_nullable
              as CapitalCity,
      priorityCity: freezed == priorityCity
          ? _value.priorityCity
          : priorityCity // ignore: cast_nullable_to_non_nullable
              as PriorityCity?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OpeningStateImpl implements _OpeningState {
  const _$OpeningStateImpl(
      {required this.id,
      required this.name,
      required this.uf,
      required this.isoCode,
      required this.isSupported,
      required this.capitalCity,
      this.priorityCity});

  factory _$OpeningStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$OpeningStateImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String uf;
  @override
  final String isoCode;
  @override
  final bool isSupported;
  @override
  final CapitalCity capitalCity;
  @override
  final PriorityCity? priorityCity;

  @override
  String toString() {
    return 'OpeningState(id: $id, name: $name, uf: $uf, isoCode: $isoCode, isSupported: $isSupported, capitalCity: $capitalCity, priorityCity: $priorityCity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OpeningStateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.uf, uf) || other.uf == uf) &&
            (identical(other.isoCode, isoCode) || other.isoCode == isoCode) &&
            (identical(other.isSupported, isSupported) ||
                other.isSupported == isSupported) &&
            (identical(other.capitalCity, capitalCity) ||
                other.capitalCity == capitalCity) &&
            (identical(other.priorityCity, priorityCity) ||
                other.priorityCity == priorityCity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, uf, isoCode,
      isSupported, capitalCity, priorityCity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OpeningStateImplCopyWith<_$OpeningStateImpl> get copyWith =>
      __$$OpeningStateImplCopyWithImpl<_$OpeningStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OpeningStateImplToJson(
      this,
    );
  }
}

abstract class _OpeningState implements OpeningState {
  const factory _OpeningState(
      {required final int id,
      required final String name,
      required final String uf,
      required final String isoCode,
      required final bool isSupported,
      required final CapitalCity capitalCity,
      final PriorityCity? priorityCity}) = _$OpeningStateImpl;

  factory _OpeningState.fromJson(Map<String, dynamic> json) =
      _$OpeningStateImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get uf;
  @override
  String get isoCode;
  @override
  bool get isSupported;
  @override
  CapitalCity get capitalCity;
  @override
  PriorityCity? get priorityCity;
  @override
  @JsonKey(ignore: true)
  _$$OpeningStateImplCopyWith<_$OpeningStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
