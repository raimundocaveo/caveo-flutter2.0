import 'package:caveo/config/environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Environment enum', () {
    test('deve mapear todos os nomes corretamente', () {
      expect(Environment.local.name, 'local');
      expect(Environment.develop.name, 'develop');
      expect(Environment.sandbox.name, 'sandbox');
      expect(Environment.staging.name, 'staging');
      expect(Environment.production.name, 'production');
     
    });

    test('deve ser case-insensitive no parsing', () {
      final values = [
        'LOCAL', 'Develop', 'SANDBOX', 'Staging', 'Production'
      ];
      final expected = [
        Environment.local,
        Environment.develop,
        Environment.sandbox,
        Environment.staging,
        Environment.production,
       
      ];
      for (var i = 0; i < values.length; i++) {
        final env = Environment.values.firstWhere(
          (e) => e.name.toLowerCase() == values[i].toLowerCase(),
          orElse: () => Environment.develop,
        );
        expect(env, expected[i]);
      }
    });
  });
}
