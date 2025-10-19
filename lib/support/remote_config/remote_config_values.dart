import 'package:flutter/foundation.dart';

enum RemoteConfigValues {
  cancelInvoice(
    'mobile_cancel_invoice_enable',
    true,
  ),
  registerStepFourButtonLabel(
    'mobile_register_step_four_button_label',
    'Emitir Certificado Digital',
  ),
  registerStepFourButtonLink(
    'mobile_register_step_four_button_link',
    'https://wa.me/551135396735',
  ),
  alertDigitalCertificateDeadline(
    'mobile_alert_digital_certificate_deadline',
    true,
  ),
  alertProvisionedInvoiceTributes(
    'mobile_alert_provisioned_invoice_tributes',
    true,
  ),
  alert_overdue_taxes(
    'mobile_alert_overdue_taxes',
    true,
  ),
  welcome_screen_banking(
    'mobile_welcome_screen_banking',
    true,
  ),
  descubraMais(
    'descubra_mais',
    false,
  ),
  automaticPayment(
    'debito_automatico',
    false,
  ),
  useCognitoAuth(
    'mobile_use_cognito_auth',
    false,
  ),
  logThreshold(
    'mobile_log_threshold',
    'info',
  ),
  errorTrackingPercentage(
    'mobile_error_tracking_percentage',
    100,
  );

  final String key;
  final Object defaultValue;

  Map<String, dynamic> toMap() {
    return {key: defaultValue};
  }

  static Map<String, dynamic> get defaultValues {
    final values = <String, dynamic>{};

    for (final value in RemoteConfigValues.values) {
      values.addAll(value.toMap());
    }

    return values;
  }

  String get valueKey {
    if (kDebugMode) {
      return key.replaceAll('mobile', 'staging');
    }
    return key;
  }

  const RemoteConfigValues(this.key, this.defaultValue);
}
