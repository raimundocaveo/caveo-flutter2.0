import 'dart:math';

import 'package:faker/faker.dart';

final faker = Faker();

class FakerEnterpriseDocumentNumber {
  static final _random = Random();

  /// Generates a fake CNPJ (Cadastro Nacional da Pessoa Jurídica) number.
  /// The format is XX.XXX.XXX/0001-XX
  static String generate() {
    final n = List<int>.generate(8, (_) => _random.nextInt(10));
    n.addAll([0, 0, 0, 1]); // branch fixed

    final dv1 = _calculateVerifierDigit(n,
        weights: [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2]);

    final dv2 = _calculateVerifierDigit([...n, dv1],
        weights: [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2]);

    final cnpjNumbers = [...n, dv1, dv2];

    return '${cnpjNumbers[0]}${cnpjNumbers[1]}.${cnpjNumbers[2]}${cnpjNumbers[3]}${cnpjNumbers[4]}.${cnpjNumbers[5]}${cnpjNumbers[6]}${cnpjNumbers[7]}/${cnpjNumbers[8]}${cnpjNumbers[9]}${cnpjNumbers[10]}${cnpjNumbers[11]}-${cnpjNumbers[12]}${cnpjNumbers[13]}';
  }

  static int _calculateVerifierDigit(List<int> numbers,
      {required List<int> weights}) {
    final sum = List.generate(weights.length, (i) => numbers[i] * weights[i])
        .reduce((a, b) => a + b);
    final mod = sum % 11;
    return mod < 2 ? 0 : 11 - mod;
  }
}
