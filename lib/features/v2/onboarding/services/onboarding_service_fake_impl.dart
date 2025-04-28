import 'package:result_dart/result_dart.dart';

import '../data/models/get_opening_cities_response.dart';
import '../data/models/get_opening_step_answers_response.dart';
import '../data/models/get_opening_steps_response.dart';
import '../data/models/onboarding_enums.dart';
import 'onboarding_service.dart';

class OnboardingServiceFakeImpl implements OnboardingService {
  @override
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    return const Success(GetOpeningStepsResponse.success(
      step: OpeningStep.companyDocumentsCollecting,
      currentQuestion: OpeningQuestion.enterpriseInfo,
    ));
  }

  @override
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers() async {
    final response = GetOpeningStepAnswersResponse.success(
      personalInformation: const PersonalInformation(
        name: 'Mariana da Silva',
      ),
      enterpriseInformation: EnterpriseInformation(
        enterpriseAddress: EnterpriseAddress(
          street: 'Rua das Flores',
          number: '123',
          neighborhood: 'Bairro das Flores',
          city: 'São Paulo',
          state: 'SP',
          zipCode: '1234567890',
        ),
      ),
    );

    return Success(response);
  }

  @override
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities() async {
    await Future.delayed(const Duration(seconds: 2));

    final cities = GetOpeningCitiesResponse.fromJson(
      {
        'cities': [
          {
            'id': 1,
            'name': 'Maceió',
            'isSupported': true,
            'state': {
              'id': 1,
              'name': 'Alagoas',
              'isoCode': 'AL',
              'isSupported': true
            }
          },
          {
            'id': 2,
            'name': 'Manaus',
            'isSupported': true,
            'state': {
              'id': 2,
              'name': 'Amazonas',
              'isoCode': 'AM',
              'isSupported': true
            }
          },
          {
            'id': 3,
            'name': 'Salvador',
            'isSupported': true,
            'state': {
              'id': 3,
              'name': 'Bahia',
              'isoCode': 'BA',
              'isSupported': true
            }
          },
          {
            'id': 4,
            'name': 'Fortaleza',
            'isSupported': true,
            'state': {
              'id': 4,
              'name': 'Ceará',
              'isoCode': 'CE',
              'isSupported': true
            }
          },
          {
            'id': 5,
            'name': 'Brasília',
            'isSupported': true,
            'state': {
              'id': 5,
              'name': 'Distrito Federal',
              'isoCode': 'DF',
              'isSupported': true
            }
          },
          {
            'id': 6,
            'name': 'Vitória',
            'isSupported': true,
            'state': {
              'id': 6,
              'name': 'Espírito Santo',
              'isoCode': 'ES',
              'isSupported': true
            }
          },
          {
            'id': 7,
            'name': 'Goiânia',
            'isSupported': true,
            'state': {
              'id': 7,
              'name': 'Goiás',
              'isoCode': 'GO',
              'isSupported': true
            }
          },
          {
            'id': 8,
            'name': 'São Luís',
            'isSupported': true,
            'state': {
              'id': 8,
              'name': 'Maranhão',
              'isoCode': 'MA',
              'isSupported': true
            }
          },
          {
            'id': 9,
            'name': 'Belo Horizonte',
            'isSupported': true,
            'state': {
              'id': 9,
              'name': 'Minas Gerais',
              'isoCode': 'MG',
              'isSupported': true
            }
          },
          {
            'id': 10,
            'name': 'Betim',
            'isSupported': true,
            'state': {
              'id': 9,
              'name': 'Minas Gerais',
              'isoCode': 'MG',
              'isSupported': true
            }
          },
          {
            'id': 11,
            'name': 'Campo Grande',
            'isSupported': true,
            'state': {
              'id': 10,
              'name': 'Mato Grosso do Sul',
              'isoCode': 'MS',
              'isSupported': true
            }
          },
          {
            'id': 12,
            'name': 'Cuiabá',
            'isSupported': true,
            'state': {
              'id': 11,
              'name': 'Mato Grosso',
              'isoCode': 'MT',
              'isSupported': true
            }
          },
          {
            'id': 13,
            'name': 'João Pessoa',
            'isSupported': true,
            'state': {
              'id': 12,
              'name': 'Paraíba',
              'isoCode': 'PB',
              'isSupported': true
            }
          },
          {
            'id': 14,
            'name': 'Recife',
            'isSupported': true,
            'state': {
              'id': 13,
              'name': 'Pernambuco',
              'isoCode': 'PE',
              'isSupported': true
            }
          },
          {
            'id': 15,
            'name': 'Curitiba',
            'isSupported': true,
            'state': {
              'id': 14,
              'name': 'Paraná',
              'isoCode': 'PR',
              'isSupported': true
            }
          },
          {
            'id': 16,
            'name': 'Ponta Grossa',
            'isSupported': true,
            'state': {
              'id': 14,
              'name': 'Paraná',
              'isoCode': 'PR',
              'isSupported': true
            }
          },
          {
            'id': 17,
            'name': 'Rio de Janeiro',
            'isSupported': true,
            'state': {
              'id': 15,
              'name': 'Rio de Janeiro',
              'isoCode': 'RJ',
              'isSupported': true
            }
          },
          {
            'id': 18,
            'name': 'Natal',
            'isSupported': true,
            'state': {
              'id': 16,
              'name': 'Rio Grande do Norte',
              'isoCode': 'RN',
              'isSupported': true
            }
          },
          {
            'id': 19,
            'name': 'Porto Alegre',
            'isSupported': true,
            'state': {
              'id': 17,
              'name': 'Rio Grande do Sul',
              'isoCode': 'RS',
              'isSupported': true
            }
          },
          {
            'id': 20,
            'name': 'Florianópolis',
            'isSupported': true,
            'state': {
              'id': 18,
              'name': 'Santa Catarina',
              'isoCode': 'SC',
              'isSupported': true
            }
          },
          {
            'id': 21,
            'name': 'São José do Rio Preto',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 22,
            'name': 'Presidente Prudente',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 23,
            'name': 'Santana de Parnaíba',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 24,
            'name': 'São José dos Campos',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 25,
            'name': 'São Paulo',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 26,
            'name': 'Campinas',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 27,
            'name': 'Sorocaba',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 28,
            'name': 'Palmas',
            'isSupported': true,
            'state': {
              'id': 20,
              'name': 'Tocantins',
              'isoCode': 'TO',
              'isSupported': true
            }
          },
          {
            'id': 29,
            'name': 'Teste',
            'isSupported': false,
            'state': {
              'id': 19,
              'name': 'Teste',
              'isoCode': 'Teste',
              'isSupported': false
            }
          }
        ]
      },
    );

    return Success(cities);
  }

  @override
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities() async {
    await Future.delayed(const Duration(seconds: 2));

    final cities = GetOpeningCitiesResponse.fromJson(
      {
        'cities': [
          {
            'id': 1,
            'name': 'Maceió',
            'isSupported': true,
            'state': {
              'id': 1,
              'name': 'Alagoas',
              'isoCode': 'AL',
              'isSupported': true
            }
          },
          {
            'id': 2,
            'name': 'Manaus',
            'isSupported': true,
            'state': {
              'id': 2,
              'name': 'Amazonas',
              'isoCode': 'AM',
              'isSupported': true
            }
          },
          {
            'id': 3,
            'name': 'Salvador',
            'isSupported': true,
            'state': {
              'id': 3,
              'name': 'Bahia',
              'isoCode': 'BA',
              'isSupported': true
            }
          },
          {
            'id': 4,
            'name': 'Fortaleza',
            'isSupported': true,
            'state': {
              'id': 4,
              'name': 'Ceará',
              'isoCode': 'CE',
              'isSupported': true
            }
          },
          {
            'id': 5,
            'name': 'Brasília',
            'isSupported': true,
            'state': {
              'id': 5,
              'name': 'Distrito Federal',
              'isoCode': 'DF',
              'isSupported': true
            }
          },
          {
            'id': 6,
            'name': 'Vitória',
            'isSupported': true,
            'state': {
              'id': 6,
              'name': 'Espírito Santo',
              'isoCode': 'ES',
              'isSupported': true
            }
          },
          {
            'id': 7,
            'name': 'Goiânia',
            'isSupported': true,
            'state': {
              'id': 7,
              'name': 'Goiás',
              'isoCode': 'GO',
              'isSupported': true
            }
          },
          {
            'id': 8,
            'name': 'São Luís',
            'isSupported': true,
            'state': {
              'id': 8,
              'name': 'Maranhão',
              'isoCode': 'MA',
              'isSupported': true
            }
          },
          {
            'id': 9,
            'name': 'Belo Horizonte',
            'isSupported': true,
            'state': {
              'id': 9,
              'name': 'Minas Gerais',
              'isoCode': 'MG',
              'isSupported': true
            }
          },
          {
            'id': 10,
            'name': 'Betim',
            'isSupported': true,
            'state': {
              'id': 9,
              'name': 'Minas Gerais',
              'isoCode': 'MG',
              'isSupported': true
            }
          },
          {
            'id': 11,
            'name': 'Campo Grande',
            'isSupported': true,
            'state': {
              'id': 10,
              'name': 'Mato Grosso do Sul',
              'isoCode': 'MS',
              'isSupported': true
            }
          },
          {
            'id': 12,
            'name': 'Cuiabá',
            'isSupported': true,
            'state': {
              'id': 11,
              'name': 'Mato Grosso',
              'isoCode': 'MT',
              'isSupported': true
            }
          },
          {
            'id': 13,
            'name': 'João Pessoa',
            'isSupported': true,
            'state': {
              'id': 12,
              'name': 'Paraíba',
              'isoCode': 'PB',
              'isSupported': true
            }
          },
          {
            'id': 14,
            'name': 'Recife',
            'isSupported': true,
            'state': {
              'id': 13,
              'name': 'Pernambuco',
              'isoCode': 'PE',
              'isSupported': true
            }
          },
          {
            'id': 15,
            'name': 'Curitiba',
            'isSupported': true,
            'state': {
              'id': 14,
              'name': 'Paraná',
              'isoCode': 'PR',
              'isSupported': true
            }
          },
          {
            'id': 16,
            'name': 'Ponta Grossa',
            'isSupported': true,
            'state': {
              'id': 14,
              'name': 'Paraná',
              'isoCode': 'PR',
              'isSupported': true
            }
          },
          {
            'id': 17,
            'name': 'Rio de Janeiro',
            'isSupported': true,
            'state': {
              'id': 15,
              'name': 'Rio de Janeiro',
              'isoCode': 'RJ',
              'isSupported': true
            }
          },
          {
            'id': 18,
            'name': 'Natal',
            'isSupported': true,
            'state': {
              'id': 16,
              'name': 'Rio Grande do Norte',
              'isoCode': 'RN',
              'isSupported': true
            }
          },
          {
            'id': 19,
            'name': 'Porto Alegre',
            'isSupported': true,
            'state': {
              'id': 17,
              'name': 'Rio Grande do Sul',
              'isoCode': 'RS',
              'isSupported': true
            }
          },
          {
            'id': 20,
            'name': 'Florianópolis',
            'isSupported': true,
            'state': {
              'id': 18,
              'name': 'Santa Catarina',
              'isoCode': 'SC',
              'isSupported': true
            }
          },
          {
            'id': 21,
            'name': 'São José do Rio Preto',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 22,
            'name': 'Presidente Prudente',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 23,
            'name': 'Santana de Parnaíba',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 24,
            'name': 'São José dos Campos',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 25,
            'name': 'São Paulo',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 26,
            'name': 'Campinas',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 27,
            'name': 'Sorocaba',
            'isSupported': true,
            'state': {
              'id': 19,
              'name': 'São Paulo',
              'isoCode': 'SP',
              'isSupported': true
            }
          },
          {
            'id': 28,
            'name': 'Palmas',
            'isSupported': true,
            'state': {
              'id': 20,
              'name': 'Tocantins',
              'isoCode': 'TO',
              'isSupported': true
            }
          },
          {
            'id': 29,
            'name': 'Teste',
            'isSupported': false,
            'state': {
              'id': 19,
              'name': 'Teste',
              'isoCode': 'Teste',
              'isSupported': false
            }
          }
        ]
      },
    );

    return Success(cities);
  }
}
