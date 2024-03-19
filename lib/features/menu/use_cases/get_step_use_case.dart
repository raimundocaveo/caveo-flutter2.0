import '../../../api/routes/registration_routes.dart';
import '../../../models/server_error.dart';
import '../registration_steps/models/step_registration.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<StepRegistration> steps);

abstract class GetStepUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetStepUseCase extends GetStepUseCaseProtocol {
  final RegistrationRoutesProtocol routes;

  GetStepUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    final map = <Map<String, dynamic>>[
      {
        'step': 0,
        'icon': '',
        'name': 'Início',
        'title': 'O processo de abertura da sua empresa ainda não foi iniciado',
        'description': '',
        'status': 2,
        'steps': null
      },
      {
        'step': 1,
        'icon': '',
        'name': 'Etapa 1',
        'title': 'Documentação enviada',
        'description':
            'Sucesso! Recebemos sua documentação. Muito em breve, daremos início à análise dos documentos submetidos. Enquanto aguarda, uma dica: se você ainda não agendou o certificado digital de pessoa física, agora é um ótimo momento para realizar o agendamento.',
        'status': 2,
        'steps': null
      },
      {
        'step': 2,
        'icon': '',
        'name': 'Etapa 2',
        'title': 'Documentação em análise',
        'description':
            'Neste momento, estamos cuidadosamente revisando sua documentação para confirmar se está tudo em ordem e se o certificado digital de pessoa física já foi emitido. Se tudo estiver correto, daremos o próximo passo para iniciar o processo de abertura da sua empresa. Se você não agendou a emissão do certificado digital de pessoa física, faça isso abaixo.',
        'status': 1,
        'steps': null
      },
      {
        'step': 3,
        'icon': '',
        'name': 'Etapa 3',
        'title': 'Abertura da empresa',
        'description':
            'Agora, estamos iniciando o processo formal de abertura da sua empresa, enviando suas informações para a junta comercial. O prazo estimado para a conclusão varia: Cidade de São Paulo: 2 à 4 dias úteis. Outras cidades: 4 à 12 dias úteis.',
        'status': 0,
        'steps': null
      },
      {
        'step': 4,
        'icon': '',
        'name': 'Etapa 4',
        'title': 'Emissão dos documentos da empresa',
        'description':
            'Estamos quase lá. A primeira etapa foi concluída. Os documentos Cartão CNPJ e Contrato Social estarão disponíveis na sua carteira de documentos. Enquanto aguarda a próxima fase, você já pode realizar a emissão do certificado digital da sua empresa (E-CNPJ).',
        'status': 0,
        'steps': null
      },
      {
        'step': 5,
        'icon': '',
        'name': 'Etapa 5',
        'title': 'Regularização da empresa',
        'description':
            'Agora vamos para a segunda fase, vamos garantir que sua empresa esteja pronta para emitir notas fiscais. Este processo se divide em três passos e pode levar de 12 à 25 dias úteis a depender da cidade de abertura da empresa.',
        'status': 0,
        'steps': [
          {
            'step': 5.1,
            'icon': '',
            'name': 'Passo 1',
            'title': 'Cadastro na Prefeitura',
            'description': '',
            'status': 0,
          },
          {
            'step': 5.2,
            'icon': '',
            'name': 'Passo 2',
            'title': 'Cadastro na Receita Federal',
            'description': '',
            'status': 0,
          },
          {
            'step': 5.3,
            'icon': '',
            'name': 'Passo 3',
            'title': 'Regularização para Emissão de Notas Fiscais.',
            'description': '',
            'status': 0,
          }
        ]
      },
      {
        'step': 6,
        'icon': '',
        'name': 'Etapa 6',
        'title': 'Parabéns!',
        'description': 'Sua empresa está agora completamente pronta para emissão de notas fiscais.',
        'status': 0,
        'steps': null
      }
    ];

    final steps = StepRegistration.fromMapList(map);

    success?.call(steps);
    // routes.getStep(
    //   success: (result) {
    //     try {
    //       final steps = StepRegistration.fromMapList(result);

    //       success?.call(steps);
    //     } on Error catch (error) {
    //       failure?.call(error.asInternalError());
    //     }
    //   },
    //   failure: (error) {
    //     failure?.call(error.asServerError());
    //   },
    // );
  }
}
