import 'package:result_dart/result_dart.dart';

import '../../services/digital_certificate_service.dart';
import '../models/digital_certificate_place.dart';
import 'digital_certificate_repository.dart';

class DigitalCertificateRepositoryImpl implements DigitalCertificateRepository {
  final DigitalCertificateService _digitalCertificateService;

  DigitalCertificateRepositoryImpl({
    required DigitalCertificateService digitalCertificateService,
  }) : _digitalCertificateService = digitalCertificateService;

  @override
  AsyncResult<List<DigitalCertificatePlace>> getDigitalCertificatePlaces() async {
    final response = await _digitalCertificateService.getDigitalCertificatePlaces();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    return Success(data);
  }
}
