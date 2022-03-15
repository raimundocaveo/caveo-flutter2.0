class Crm {
  static bool isValid(String value) {
    String crm = value.replaceAll(RegExp('/'), '');
    String numero = crm.replaceAll(RegExp('[^0-9]'), '');
    String estado = crm.substring(crm.length - 2);
    RegExp letrasCrm = RegExp('^[a-zA-Z]');

    if (numero.length < 4 || numero.length > 6) {
      return false;
    }
    if (crm.length != numero.length + estado.length) {
      return false;
    }
    if (letrasCrm.hasMatch(estado)) {
      return true;
    } else {
      return false;
    }
  }

  static String messageValidator(String crm) {
    if (isValid(crm)) {
      return 'CRM Válido';
    } else {
      return 'CRM Inválido';
    }
  }
}
