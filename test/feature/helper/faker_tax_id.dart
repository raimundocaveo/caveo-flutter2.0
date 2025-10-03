import 'dart:math';

class FakerTaxId {
  static final _random = Random();

  /// Generates a fake CPF (Cadastro de Pessoa Física) number.
  /// The format is XXX.XXX.XXX-XX
  static String generate() {
    final n = List<int>.generate(9, (_) => _random.nextInt(10));

    final dv1 = _calculateVerifierDigit(n,
        weights: [10, 9, 8, 7, 6, 5, 4, 3, 2]);

    final dv2 = _calculateVerifierDigit([...n, dv1],
        weights: [11, 10, 9, 8, 7, 6, 5, 4, 3, 2]);

    final cpfNumbers = [...n, dv1, dv2];

    return '${cpfNumbers[0]}${cpfNumbers[1]}${cpfNumbers[2]}.'
           '${cpfNumbers[3]}${cpfNumbers[4]}${cpfNumbers[5]}.'
           '${cpfNumbers[6]}${cpfNumbers[7]}${cpfNumbers[8]}-'
           '${cpfNumbers[9]}${cpfNumbers[10]}';
  }

  static int _calculateVerifierDigit(List<int> numbers,
      {required List<int> weights}) {
    final sum = List.generate(weights.length, (i) => numbers[i] * weights[i])
        .reduce((a, b) => a + b);
    final mod = sum % 11;
    return mod < 2 ? 0 : 11 - mod;
  }
}
