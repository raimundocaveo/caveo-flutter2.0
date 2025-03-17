enum TransferKeyType { cpf, email, phone, random }

extension TransferKeyTypeExtension on TransferKeyType {
  String get label {
    switch (this) {
      case TransferKeyType.cpf:
        return 'CPF';
      case TransferKeyType.email:
        return 'E-mail';
      case TransferKeyType.phone:
        return 'Telefone';
      case TransferKeyType.random:
        return 'Chave Aleatória';
    }
  }
}
