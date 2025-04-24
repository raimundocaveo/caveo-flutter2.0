// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_company_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ReviewCompanyModel {
  String get openingAddressState => throw _privateConstructorUsedError;
  String get enterpriseLegalName => throw _privateConstructorUsedError;
  EnterpriseAddressType get enterpriseAddressType =>
      throw _privateConstructorUsedError;
  bool get hasOtherPartners => throw _privateConstructorUsedError;
  bool get hasConfirmedTerms => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ReviewCompanyModelCopyWith<ReviewCompanyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewCompanyModelCopyWith<$Res> {
  factory $ReviewCompanyModelCopyWith(
          ReviewCompanyModel value, $Res Function(ReviewCompanyModel) then) =
      _$ReviewCompanyModelCopyWithImpl<$Res, ReviewCompanyModel>;
  @useResult
  $Res call(
      {String openingAddressState,
      String enterpriseLegalName,
      EnterpriseAddressType enterpriseAddressType,
      bool hasOtherPartners,
      bool hasConfirmedTerms});
}

/// @nodoc
class _$ReviewCompanyModelCopyWithImpl<$Res, $Val extends ReviewCompanyModel>
    implements $ReviewCompanyModelCopyWith<$Res> {
  _$ReviewCompanyModelCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReviewCompanyModelImplCopyWith<$Res>
    implements $ReviewCompanyModelCopyWith<$Res> {
  factory _$$ReviewCompanyModelImplCopyWith(_$ReviewCompanyModelImpl value,
          $Res Function(_$ReviewCompanyModelImpl) then) =
      __$$ReviewCompanyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String openingAddressState,
      String enterpriseLegalName,
      EnterpriseAddressType enterpriseAddressType,
      bool hasOtherPartners,
      bool hasConfirmedTerms});
}

/// @nodoc
class __$$ReviewCompanyModelImplCopyWithImpl<$Res>
    extends _$ReviewCompanyModelCopyWithImpl<$Res, _$ReviewCompanyModelImpl>
    implements _$$ReviewCompanyModelImplCopyWith<$Res> {
  __$$ReviewCompanyModelImplCopyWithImpl(_$ReviewCompanyModelImpl _value,
      $Res Function(_$ReviewCompanyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
    Object? enterpriseLegalName = null,
    Object? enterpriseAddressType = null,
    Object? hasOtherPartners = null,
    Object? hasConfirmedTerms = null,
  }) {
    return _then(_$ReviewCompanyModelImpl(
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
    ));
  }
}

/// @nodoc

class _$ReviewCompanyModelImpl implements _ReviewCompanyModel {
  const _$ReviewCompanyModelImpl(
      {required this.openingAddressState,
      required this.enterpriseLegalName,
      required this.enterpriseAddressType,
      required this.hasOtherPartners,
      required this.hasConfirmedTerms});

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

  @override
  String toString() {
    return 'ReviewCompanyModel(openingAddressState: $openingAddressState, enterpriseLegalName: $enterpriseLegalName, enterpriseAddressType: $enterpriseAddressType, hasOtherPartners: $hasOtherPartners, hasConfirmedTerms: $hasConfirmedTerms)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewCompanyModelImpl &&
            (identical(other.openingAddressState, openingAddressState) ||
                other.openingAddressState == openingAddressState) &&
            (identical(other.enterpriseLegalName, enterpriseLegalName) ||
                other.enterpriseLegalName == enterpriseLegalName) &&
            (identical(other.enterpriseAddressType, enterpriseAddressType) ||
                other.enterpriseAddressType == enterpriseAddressType) &&
            (identical(other.hasOtherPartners, hasOtherPartners) ||
                other.hasOtherPartners == hasOtherPartners) &&
            (identical(other.hasConfirmedTerms, hasConfirmedTerms) ||
                other.hasConfirmedTerms == hasConfirmedTerms));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      openingAddressState,
      enterpriseLegalName,
      enterpriseAddressType,
      hasOtherPartners,
      hasConfirmedTerms);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewCompanyModelImplCopyWith<_$ReviewCompanyModelImpl> get copyWith =>
      __$$ReviewCompanyModelImplCopyWithImpl<_$ReviewCompanyModelImpl>(
          this, _$identity);
}

abstract class _ReviewCompanyModel implements ReviewCompanyModel {
  const factory _ReviewCompanyModel(
      {required final String openingAddressState,
      required final String enterpriseLegalName,
      required final EnterpriseAddressType enterpriseAddressType,
      required final bool hasOtherPartners,
      required final bool hasConfirmedTerms}) = _$ReviewCompanyModelImpl;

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
  @JsonKey(ignore: true)
  _$$ReviewCompanyModelImplCopyWith<_$ReviewCompanyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
