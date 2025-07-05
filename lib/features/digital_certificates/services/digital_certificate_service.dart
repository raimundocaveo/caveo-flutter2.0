import 'package:result_dart/result_dart.dart';

import '../data/models/digital_certificate_address_raw.dart';
import '../data/models/schedule_digital_certificate_request.dart';

abstract interface class DigitalCertificateService {
  // query to get places available to schedule a digital certificate
  AsyncResult<List<DigitalCertificateAddressRaw>> getDigitalCertificatePlaces();

  // query to schedule a digital certificate
  AsyncResult<Unit> scheduleDigitalCertificate(ScheduleDigitalCertificateRequest input);

  // query to get the digital certificate schedule
  // AsyncResult<DigitalCertificateSchedule> getDigitalCertificateSchedule();
}
