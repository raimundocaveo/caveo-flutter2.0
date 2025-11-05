import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_terms_response.freezed.dart';
part 'get_terms_response.g.dart';

@freezed
sealed class GetTermsResponse with _$GetTermsResponse {
  const factory GetTermsResponse.success({
    required List<Term> terms,
  }) = GetTermsResponseSuccess;

  factory GetTermsResponse.fromJson(List<dynamic> json) =>
      GetTermsResponse.success(
        terms: json
            .map((e) => Term.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
      );
}

@freezed
sealed class Term with _$Term {
  const factory Term({
    required int id,
    required String rawText,
    required String version,
    required String kind,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Term;

  factory Term.fromJson(Map<String, dynamic> json) => _$TermFromJson(json);
}
