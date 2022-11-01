class SupportInfo {
  String email;
  String whatsAppNumber;

  SupportInfo.fromMap(Map<String, dynamic> map)
      : whatsAppNumber = map['informacoes']['numero_whatsapp'],
        email = map['informacoes']['email'];
}
