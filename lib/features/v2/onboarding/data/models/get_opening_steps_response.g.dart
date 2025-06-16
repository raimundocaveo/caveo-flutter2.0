// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opening_steps_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetOpeningStepsResponseSuccessImpl
    _$$GetOpeningStepsResponseSuccessImplFromJson(Map<String, dynamic> json) =>
        _$GetOpeningStepsResponseSuccessImpl(
          step: $enumDecodeNullable(_$OpeningStepEnumMap, json['step']),
          currentQuestion:
              $enumDecode(_$OpeningQuestionEnumMap, json['currentQuestion']),
        );

Map<String, dynamic> _$$GetOpeningStepsResponseSuccessImplToJson(
        _$GetOpeningStepsResponseSuccessImpl instance) =>
    <String, dynamic>{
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
