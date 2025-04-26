// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_opening_address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EditOpeningAddress {
  List<OpeningCity> get cities => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EditOpeningAddressCopyWith<EditOpeningAddress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditOpeningAddressCopyWith<$Res> {
  factory $EditOpeningAddressCopyWith(
          EditOpeningAddress value, $Res Function(EditOpeningAddress) then) =
      _$EditOpeningAddressCopyWithImpl<$Res, EditOpeningAddress>;
  @useResult
  $Res call({List<OpeningCity> cities});
}

/// @nodoc
class _$EditOpeningAddressCopyWithImpl<$Res, $Val extends EditOpeningAddress>
    implements $EditOpeningAddressCopyWith<$Res> {
  _$EditOpeningAddressCopyWithImpl(this._value, this._then);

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
abstract class _$$EditOpeningAddressImplCopyWith<$Res>
    implements $EditOpeningAddressCopyWith<$Res> {
  factory _$$EditOpeningAddressImplCopyWith(_$EditOpeningAddressImpl value,
          $Res Function(_$EditOpeningAddressImpl) then) =
      __$$EditOpeningAddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<OpeningCity> cities});
}

/// @nodoc
class __$$EditOpeningAddressImplCopyWithImpl<$Res>
    extends _$EditOpeningAddressCopyWithImpl<$Res, _$EditOpeningAddressImpl>
    implements _$$EditOpeningAddressImplCopyWith<$Res> {
  __$$EditOpeningAddressImplCopyWithImpl(_$EditOpeningAddressImpl _value,
      $Res Function(_$EditOpeningAddressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cities = null,
  }) {
    return _then(_$EditOpeningAddressImpl(
      cities: null == cities
          ? _value._cities
          : cities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ));
  }
}

/// @nodoc

class _$EditOpeningAddressImpl implements _EditOpeningAddress {
  const _$EditOpeningAddressImpl({required final List<OpeningCity> cities})
      : _cities = cities;

  final List<OpeningCity> _cities;
  @override
  List<OpeningCity> get cities {
    if (_cities is EqualUnmodifiableListView) return _cities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cities);
  }

  @override
  String toString() {
    return 'EditOpeningAddress(cities: $cities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditOpeningAddressImpl &&
            const DeepCollectionEquality().equals(other._cities, _cities));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_cities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EditOpeningAddressImplCopyWith<_$EditOpeningAddressImpl> get copyWith =>
      __$$EditOpeningAddressImplCopyWithImpl<_$EditOpeningAddressImpl>(
          this, _$identity);
}

abstract class _EditOpeningAddress implements EditOpeningAddress {
  const factory _EditOpeningAddress({required final List<OpeningCity> cities}) =
      _$EditOpeningAddressImpl;

  @override
  List<OpeningCity> get cities;
  @override
  @JsonKey(ignore: true)
  _$$EditOpeningAddressImplCopyWith<_$EditOpeningAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
