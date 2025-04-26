// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_registration_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CompanyRegistrationModel {
  String get openingAddressState => throw _privateConstructorUsedError;
  String get enterpriseLegalName => throw _privateConstructorUsedError;
  EnterpriseAddressType get enterpriseAddressType =>
      throw _privateConstructorUsedError;
  bool get hasOtherPartners => throw _privateConstructorUsedError;
  bool get hasConfirmedTerms => throw _privateConstructorUsedError;
  List<OpeningCity> get openingCities => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CompanyRegistrationModelCopyWith<CompanyRegistrationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanyRegistrationModelCopyWith<$Res> {
  factory $CompanyRegistrationModelCopyWith(CompanyRegistrationModel value,
          $Res Function(CompanyRegistrationModel) then) =
      _$CompanyRegistrationModelCopyWithImpl<$Res, CompanyRegistrationModel>;
  @useResult
  $Res call(
      {String openingAddressState,
      String enterpriseLegalName,
      EnterpriseAddressType enterpriseAddressType,
      bool hasOtherPartners,
      bool hasConfirmedTerms,
      List<OpeningCity> openingCities});
}

/// @nodoc
class _$CompanyRegistrationModelCopyWithImpl<$Res,
        $Val extends CompanyRegistrationModel>
    implements $CompanyRegistrationModelCopyWith<$Res> {
  _$CompanyRegistrationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
    Object? enterpriseLegalName = null,
    Object? enterpriseAddressType = null,
    Object? hasOtherPartners = null,
    Object? hasConfirmedTerms = null,
    Object? openingCities = null,
  }) {
    return _then(_value.copyWith(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
      enterpriseLegalName: null == enterpriseLegalName
          ? _value.enterpriseLegalName
          : enterpriseLegalName // ignore: cast_nullable_to_non_nullable
              as String,
      enterpriseAddressType: null == enterpriseAddressType
          ? _value.enterpriseAddressType
          : enterpriseAddressType // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddressType,
      hasOtherPartners: null == hasOtherPartners
          ? _value.hasOtherPartners
          : hasOtherPartners // ignore: cast_nullable_to_non_nullable
              as bool,
      hasConfirmedTerms: null == hasConfirmedTerms
          ? _value.hasConfirmedTerms
          : hasConfirmedTerms // ignore: cast_nullable_to_non_nullable
              as bool,
      openingCities: null == openingCities
          ? _value.openingCities
          : openingCities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanyRegistrationModelImplCopyWith<$Res>
    implements $CompanyRegistrationModelCopyWith<$Res> {
  factory _$$CompanyRegistrationModelImplCopyWith(
          _$CompanyRegistrationModelImpl value,
          $Res Function(_$CompanyRegistrationModelImpl) then) =
      __$$CompanyRegistrationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String openingAddressState,
      String enterpriseLegalName,
      EnterpriseAddressType enterpriseAddressType,
      bool hasOtherPartners,
      bool hasConfirmedTerms,
      List<OpeningCity> openingCities});
}

/// @nodoc
class __$$CompanyRegistrationModelImplCopyWithImpl<$Res>
    extends _$CompanyRegistrationModelCopyWithImpl<$Res,
        _$CompanyRegistrationModelImpl>
    implements _$$CompanyRegistrationModelImplCopyWith<$Res> {
  __$$CompanyRegistrationModelImplCopyWithImpl(
      _$CompanyRegistrationModelImpl _value,
      $Res Function(_$CompanyRegistrationModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
    Object? enterpriseLegalName = null,
    Object? enterpriseAddressType = null,
    Object? hasOtherPartners = null,
    Object? hasConfirmedTerms = null,
    Object? openingCities = null,
  }) {
    return _then(_$CompanyRegistrationModelImpl(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
      enterpriseLegalName: null == enterpriseLegalName
          ? _value.enterpriseLegalName
          : enterpriseLegalName // ignore: cast_nullable_to_non_nullable
              as String,
      enterpriseAddressType: null == enterpriseAddressType
          ? _value.enterpriseAddressType
          : enterpriseAddressType // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddressType,
      hasOtherPartners: null == hasOtherPartners
          ? _value.hasOtherPartners
          : hasOtherPartners // ignore: cast_nullable_to_non_nullable
              as bool,
      hasConfirmedTerms: null == hasConfirmedTerms
          ? _value.hasConfirmedTerms
          : hasConfirmedTerms // ignore: cast_nullable_to_non_nullable
              as bool,
      openingCities: null == openingCities
          ? _value._openingCities
          : openingCities // ignore: cast_nullable_to_non_nullable
              as List<OpeningCity>,
    ));
  }
}

/// @nodoc

class _$CompanyRegistrationModelImpl implements _CompanyRegistrationModel {
  const _$CompanyRegistrationModelImpl(
      {required this.openingAddressState,
      required this.enterpriseLegalName,
      required this.enterpriseAddressType,
      required this.hasOtherPartners,
      required this.hasConfirmedTerms,
      required final List<OpeningCity> openingCities})
      : _openingCities = openingCities;

  @override
  final String openingAddressState;
  @override
  final String enterpriseLegalName;
  @override
  final EnterpriseAddressType enterpriseAddressType;
  @override
  final bool hasOtherPartners;
  @override
  final bool hasConfirmedTerms;
  final List<OpeningCity> _openingCities;
  @override
  List<OpeningCity> get openingCities {
    if (_openingCities is EqualUnmodifiableListView) return _openingCities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_openingCities);
  }

  @override
  String toString() {
    return 'CompanyRegistrationModel(openingAddressState: $openingAddressState, enterpriseLegalName: $enterpriseLegalName, enterpriseAddressType: $enterpriseAddressType, hasOtherPartners: $hasOtherPartners, hasConfirmedTerms: $hasConfirmedTerms, openingCities: $openingCities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanyRegistrationModelImpl &&
            (identical(other.openingAddressState, openingAddressState) ||
                other.openingAddressState == openingAddressState) &&
            (identical(other.enterpriseLegalName, enterpriseLegalName) ||
                other.enterpriseLegalName == enterpriseLegalName) &&
            (identical(other.enterpriseAddressType, enterpriseAddressType) ||
                other.enterpriseAddressType == enterpriseAddressType) &&
            (identical(other.hasOtherPartners, hasOtherPartners) ||
                other.hasOtherPartners == hasOtherPartners) &&
            (identical(other.hasConfirmedTerms, hasConfirmedTerms) ||
                other.hasConfirmedTerms == hasConfirmedTerms) &&
            const DeepCollectionEquality()
                .equals(other._openingCities, _openingCities));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      openingAddressState,
      enterpriseLegalName,
      enterpriseAddressType,
      hasOtherPartners,
      hasConfirmedTerms,
      const DeepCollectionEquality().hash(_openingCities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanyRegistrationModelImplCopyWith<_$CompanyRegistrationModelImpl>
      get copyWith => __$$CompanyRegistrationModelImplCopyWithImpl<
          _$CompanyRegistrationModelImpl>(this, _$identity);
}

abstract class _CompanyRegistrationModel implements CompanyRegistrationModel {
  const factory _CompanyRegistrationModel(
          {required final String openingAddressState,
          required final String enterpriseLegalName,
          required final EnterpriseAddressType enterpriseAddressType,
          required final bool hasOtherPartners,
          required final bool hasConfirmedTerms,
          required final List<OpeningCity> openingCities}) =
      _$CompanyRegistrationModelImpl;

  @override
  String get openingAddressState;
  @override
  String get enterpriseLegalName;
  @override
  EnterpriseAddressType get enterpriseAddressType;
  @override
  bool get hasOtherPartners;
  @override
  bool get hasConfirmedTerms;
  @override
  List<OpeningCity> get openingCities;
  @override
  @JsonKey(ignore: true)
  _$$CompanyRegistrationModelImplCopyWith<_$CompanyRegistrationModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
