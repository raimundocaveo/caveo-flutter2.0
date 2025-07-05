import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../support/extensions/async_result_exception.dart';
import '../data/models/digital_certificate_address_raw.dart';
import '../data/models/schedule_digital_certificate_request.dart';
import 'digital_certificate_service.dart';

class DigitalCertificateServiceImplFake implements DigitalCertificateService {
  @override
  AsyncResult<List<DigitalCertificateAddressRaw>> getDigitalCertificatePlaces() async {
    try {
      final result = [
        {
          'id': 7111,
          'cep': '04551060',
          'city': 'São Paulo',
          'complement': 'Centro',
          'address': 'R. Funchal',
          'number': '187',
          'state': 'SP',
          'neighborhood': 'Vila Olímpia',
          'latitude': -23.5795995,
          'longitude': -46.6771403,
        },
      ];

      final addresses = result
        .map((e) => DigitalCertificateAddressRaw.fromJson(e))
        .toList();

      return Success(addresses);
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    } on Exception catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    }
  }

  @override
  AsyncResult<Unit> scheduleDigitalCertificate(ScheduleDigitalCertificateRequest input) async {
    // simulate a delay of 2 seconds
    await Future.delayed(const Duration(seconds: 2));

    return const Success(unit);
  }
}
