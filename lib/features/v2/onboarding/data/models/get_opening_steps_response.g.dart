// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opening_steps_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOpeningStepsResponseSuccess _$GetOpeningStepsResponseSuccessFromJson(
  Map<String, dynamic> json,
) => GetOpeningStepsResponseSuccess(
  step: $enumDecodeNullable(_$OpeningStepEnumMap, json['step']),
  currentQuestion: $enumDecode(
    _$OpeningQuestionEnumMap,
    json['currentQuestion'],
  ),
);

Map<String, dynamic> _$GetOpeningStepsResponseSuccessToJson(
  GetOpeningStepsResponseSuccess instance,
) => <String, dynamic>{
  'step': _$OpeningStepEnumMap[instance.step],
  'currentQuestion': _$OpeningQuestionEnumMap[instance.currentQuestion]!,
};

const _$OpeningStepEnumMap = {
  OpeningStep.userDocumentsCollecting: 'userDocumentsCollecting',
  OpeningStep.userFaceRecognition: 'userFaceRecognition',
  OpeningStep.companyDocumentsCollecting: 'companyDocumentsCollecting',
  OpeningStep.digitalCertificateNaturalPerson:
      'digitalCertificateNaturalPerson',
  OpeningStep.digitalCertificateNaturalPersonIssued:
      'digitalCertificateNaturalPersonIssued',
  OpeningStep.onboardingFinished: 'onboardingFinished',
};

const _$OpeningQuestionEnumMap = {
  OpeningQuestion.personalIdentification: 'personalIdentification',
  OpeningQuestion.faceRecognition: 'faceRecognition',
  OpeningQuestion.personalInformation: 'personalInformation',
  OpeningQuestion.enterpriseInformation: 'enterpriseInformation',
  OpeningQuestion.onboardingFinished: 'onboardingFinished',
};
