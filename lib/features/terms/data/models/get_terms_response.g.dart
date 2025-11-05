// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_terms_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTermsResponseSuccess _$GetTermsResponseSuccessFromJson(
  Map<String, dynamic> json,
) => GetTermsResponseSuccess(
  terms: (json['terms'] as List<dynamic>)
      .map((e) => Term.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetTermsResponseSuccessToJson(
  GetTermsResponseSuccess instance,
) => <String, dynamic>{'terms': instance.terms};

_Term _$TermFromJson(Map<String, dynamic> json) => _Term(
  id: (json['id'] as num).toInt(),
  rawText: json['rawText'] as String,
  version: json['version'] as String,
  kind: json['kind'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$TermToJson(_Term instance) => <String, dynamic>{
  'id': instance.id,
  'rawText': instance.rawText,
  'version': instance.version,
  'kind': instance.kind,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
