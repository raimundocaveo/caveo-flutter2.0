import 'package:result_dart/result_dart.dart';

import '../models/digital_certificate_place.dart';

abstract interface class DigitalCertificateRepository {
  AsyncResult<List<DigitalCertificatePlace>> getDigitalCertificatePlaces();
}
