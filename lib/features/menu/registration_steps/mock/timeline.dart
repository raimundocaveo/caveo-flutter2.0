import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';

class Timeline {
  final l10n = Localize.instance.l10n;

  static const List<Map> data = [
    {
      'title': 'Coleta de documentos',
      'iconName': Constants.icPagesPath,
    },
    {
      'title': 'Emissão de certificado digital PF',
      'iconName': Constants.icCertificatePath,
    },
    {
      'title': 'Emissão cartão CNPJ e Contrato Social',
      'iconName': Constants.icMagnifierPath,
    },
    {
      'title': 'Emissão certificado PJ',
      'iconName': Constants.icCertificatePath,
    },
    {
      'title': 'Obtenção Inscricão Municipal',
      'iconName': Constants.icCheckPagePath,
    },
    {
      'title': 'Enquadramento do regime tributário',
      'iconName': Constants.icDoctorPath,
    },
    {
      'title': 'Liberação para emissão NFS-e',
      'iconName': Constants.icPagesPath,
    },
    {
      'title': 'Empresa regularizada',
      'iconName': Constants.icTodoPath,
    }
  ];
}
