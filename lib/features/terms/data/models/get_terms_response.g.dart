// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_terms_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTermsResponseSuccessImpl _$$GetTermsResponseSuccessImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTermsResponseSuccessImpl(
      terms: (json['terms'] as List<dynamic>)
          .map((e) => Term.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetTermsResponseSuccessImplToJson(
        _$GetTermsResponseSuccessImpl instance) =>
    <String, dynamic>{
      'terms': instance.terms,
    };

_$TermImpl _$$TermImplFromJson(Map<String, dynamic> json) => _$TermImpl(
      id: (json['id'] as num).toInt(),
      rawText: json['rawText'] as String,
      version: json['version'] as String,
      kind: json['kind'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$TermImplToJson(_$TermImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rawText': instance.rawText,
      'version': instance.version,
      'kind': instance.kind,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
