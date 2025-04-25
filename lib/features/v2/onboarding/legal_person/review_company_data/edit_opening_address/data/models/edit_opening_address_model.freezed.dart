// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_opening_address_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EditOpeningAddressModel {
  String get openingAddressState => throw _privateConstructorUsedError;
  List<OpeningCity> get openingCities => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EditOpeningAddressModelCopyWith<EditOpeningAddressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditOpeningAddressModelCopyWith<$Res> {
  factory $EditOpeningAddressModelCopyWith(EditOpeningAddressModel value,
          $Res Function(EditOpeningAddressModel) then) =
      _$EditOpeningAddressModelCopyWithImpl<$Res, EditOpeningAddressModel>;
  @useResult
  $Res call({String openingAddressState, List<OpeningCity> openingCities});
}

/// @nodoc
class _$EditOpeningAddressModelCopyWithImpl<$Res,
        $Val extends EditOpeningAddressModel>
    implements $EditOpeningAddressModelCopyWith<$Res> {
  _$EditOpeningAddressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
    Object? openingCities = null,
  }) {
    return _then(_value.copyWith(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
      openingCities: null == openingCities
          ? _value.openingCities
          : openingCities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditOpeningAddressModelImplCopyWith<$Res>
    implements $EditOpeningAddressModelCopyWith<$Res> {
  factory _$$EditOpeningAddressModelImplCopyWith(
          _$EditOpeningAddressModelImpl value,
          $Res Function(_$EditOpeningAddressModelImpl) then) =
      __$$EditOpeningAddressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String openingAddressState, List<OpeningCity> openingCities});
}

/// @nodoc
class __$$EditOpeningAddressModelImplCopyWithImpl<$Res>
    extends _$EditOpeningAddressModelCopyWithImpl<$Res,
        _$EditOpeningAddressModelImpl>
    implements _$$EditOpeningAddressModelImplCopyWith<$Res> {
  __$$EditOpeningAddressModelImplCopyWithImpl(
      _$EditOpeningAddressModelImpl _value,
      $Res Function(_$EditOpeningAddressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
    Object? openingCities = null,
  }) {
    return _then(_$EditOpeningAddressModelImpl(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
      openingCities: null == openingCities
          ? _value._openingCities
          : openingCities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ));
  }
}

/// @nodoc

class _$EditOpeningAddressModelImpl implements _EditOpeningAddressModel {
  const _$EditOpeningAddressModelImpl(
      {required this.openingAddressState,
      required final List<OpeningCity> openingCities})
      : _openingCities = openingCities;

  @override
  final String openingAddressState;
  final List<OpeningCity> _openingCities;
  @override
  List<OpeningCity> get openingCities {
    if (_openingCities is EqualUnmodifiableListView) return _openingCities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_openingCities);
  }

  @override
  String toString() {
    return 'EditOpeningAddressModel(openingAddressState: $openingAddressState, openingCities: $openingCities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditOpeningAddressModelImpl &&
            (identical(other.openingAddressState, openingAddressState) ||
                other.openingAddressState == openingAddressState) &&
            const DeepCollectionEquality()
                .equals(other._openingCities, _openingCities));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openingAddressState,
      const DeepCollectionEquality().hash(_openingCities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditOpeningAddressModelImplCopyWith<_$EditOpeningAddressModelImpl>
      get copyWith => __$$EditOpeningAddressModelImplCopyWithImpl<
          _$EditOpeningAddressModelImpl>(this, _$identity);
}

abstract class _EditOpeningAddressModel implements EditOpeningAddressModel {
  const factory _EditOpeningAddressModel(
          {required final String openingAddressState,
          required final List<OpeningCity> openingCities}) =
      _$EditOpeningAddressModelImpl;

  @override
  String get openingAddressState;
  @override
  List<OpeningCity> get openingCities;
  @override
  @JsonKey(ignore: true)
  _$$EditOpeningAddressModelImplCopyWith<_$EditOpeningAddressModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
