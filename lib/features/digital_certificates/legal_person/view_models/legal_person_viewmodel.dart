import '../../data/models/digital_certificate_model.dart';
import '../../data/models/schedule_digital_certificate_request.dart';
import '../../data/repositories/digital_certificate_repository.dart';
import '../../services/digital_certificate_service.dart';
import '../../view_models/base_digital_certificate_viewmodel.dart';

class LegalPersonViewModel extends BaseDigitalCertificateViewModel {
  LegalPersonViewModel({
    required DigitalCertificateModel digitalCertificateModel,
    required DigitalCertificateRepository digitalCertificateRepository,
    required DigitalCertificateService digitalCertificateService,
  }) : super(
          digitalCertificateModel: digitalCertificateModel,
          digitalCertificateRepository: digitalCertificateRepository,
          digitalCertificateService: digitalCertificateService,
          digitalCertificateType: DigitalCertificateType.legalPerson, 
        );
}
