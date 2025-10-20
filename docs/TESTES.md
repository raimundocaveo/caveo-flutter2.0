#
# Testes de Widget no Flutter
#
# Testes de widget verificam se componentes visuais (widgets) se comportam corretamente, renderizam o esperado e respondem a interações do usuário.
#
# ### Exemplo básico de teste de widget
# ```dart
# import 'package:flutter/material.dart';
# import 'package:flutter_test/flutter_test.dart';
#
# void main() {
#   testWidgets('Text widget exibe texto correto', (WidgetTester tester) async {
#     await tester.pumpWidget(const MaterialApp(
#       home: Scaffold(body: Text('Olá, Flutter!')),
#     ));
#     expect(find.text('Olá, Flutter!'), findsOneWidget);
#   });
# }
# ```
#
# ### Testando interação de widget
# ```dart
# import 'package:flutter/material.dart';
# import 'package:flutter_test/flutter_test.dart';
#
# void main() {
#   testWidgets('Botão incrementa contador', (WidgetTester tester) async {
#     await tester.pumpWidget(MaterialApp(
#       home: StatefulBuilder(
#         builder: (context, setState) {
#           int count = 0;
#           return Column(
#             children: [
#               Text('$count', key: const Key('counter')),
#               ElevatedButton(
#                 onPressed: () => setState(() => count++),
#                 child: const Text('Incrementar'),
#               ),
#             ],
#           );
#         },
#       ),
#     ));
#     expect(find.text('0'), findsOneWidget);
#     await tester.tap(find.text('Incrementar'));
#     await tester.pump();
#     expect(find.text('1'), findsOneWidget);
#   });
# }
# ```
#
# ### Dicas para testes de widget
# - Use `testWidgets` para criar cenários visuais isolados.
# - Utilize `pumpWidget` para renderizar o widget.
# - Use `find` para localizar widgets na árvore.
# - Simule interações com `tap`, `enterText`, etc.
# - Use `pump` para atualizar o estado após interações.
#
# ## Referências adicionais
# - [Testes de Widget na documentação oficial](https://docs.flutter.dev/testing/widgets)
## Testes de Widget no Flutter

Testes de widget verificam se componentes visuais (widgets) se comportam corretamente, renderizam o esperado e respondem a interações do usuário.

### Exemplo básico de teste de widget
```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Text widget exibe texto correto', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Text('Olá, Flutter!')),
    ));
    expect(find.text('Olá, Flutter!'), findsOneWidget);
  });
}
```

### Testando interação de widget
```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Botão incrementa contador', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: StatefulBuilder(
        builder: (context, setState) {
          int count = 0;
          return Column(
            children: [
              Text('$count', key: const Key('counter')),
              ElevatedButton(
                onPressed: () => setState(() => count++),
                child: const Text('Incrementar'),
              ),
            ],
          );
        },
      ),
    ));
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.text('Incrementar'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
```

### Dicas para testes de widget
- Use `testWidgets` para criar cenários visuais isolados.
- Utilize `pumpWidget` para renderizar o widget.
- Use `find` para localizar widgets na árvore.
- Simule interações com `tap`, `enterText`, etc.
- Use `pump` para atualizar o estado após interações.

## Referências adicionais
- [Testes de Widget na documentação oficial](https://docs.flutter.dev/testing/widgets)

# Testes no Flutter

Este documento apresenta um guia prático para implementar e manter testes em projetos Flutter, seguindo as recomendações oficiais da documentação: https://docs.flutter.dev/testing/overview e dicas avançadas do artigo [Navigating the Hard Parts of Testing for Flutter Developers](https://dcm.dev/blog/2025/07/30/navigating-hard-parts-testing-flutter-developers/).

## O que são testes unitários?
Testes unitários verificam o funcionamento de pequenas partes do código (funções, métodos, classes) de forma isolada, garantindo que cada unidade produza o resultado esperado para diferentes entradas.

## Por que testar?
- **Prevenção de bugs:** Detecta erros rapidamente.
- **Refatoração segura:** Permite modificar o código com confiança.
- **Documentação viva:** Serve como exemplo de uso das funções.
- **Facilidade de manutenção:** Reduz custos de correção e evolução.

## Como criar testes unitários no Flutter
1. **Adicione o pacote de testes:**
   O Flutter já inclui o pacote `flutter_test` por padrão.

2. **Estrutura dos arquivos de teste:**
   - Crie uma pasta `test/` na raiz do projeto.
   - Os arquivos de teste devem ter o sufixo `_test.dart`.
   - Exemplo: `test/config/app_config_test.dart`


## Exemplos práticos de testes

### 1. Teste unitário simples
```dart
import 'package:flutter_test/flutter_test.dart';

int soma(int a, int b) => a + b;

void main() {
  test('soma retorna valor correto', () {
    expect(soma(2, 3), 5);
  });
}
```

### 2. Teste de erro/exceção
```dart
int divide(int a, int b) {
  if (b == 0) throw Exception('Divisão por zero');
  return a ~/ b;
}

void main() {
  test('divide lança exceção se b=0', () {
    expect(() => divide(4, 0), throwsException);
  });
}
```

### 3. Teste com mock
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class ApiService {
  Future<String> fetchData() async => 'real data';
}

class MockApiService extends Mock implements ApiService {}

void main() {
  test('ApiService retorna dado mockado', () async {
    final mockService = MockApiService();
    when(() => mockService.fetchData()).thenAnswer((_) async => 'mock data');
    expect(await mockService.fetchData(), 'mock data');
  });
}
```

### 4. Teste assíncrono
```dart
Future<int> delayedSum(int a, int b) async {
  await Future.delayed(Duration(milliseconds: 100));
  return a + b;
}

void main() {
  test('delayedSum retorna soma após delay', () async {
    final result = await delayedSum(2, 3);
    expect(result, 5);
  });
}
```


### 5. Testes de grupo
Utilize `group` para organizar testes relacionados:
```dart
group('Operações matemáticas', () {
  test('soma', () {
    expect(soma(1, 2), 3);
  });
  test('subtração', () {
    expect(5 - 2, 3);
  });
});
```

5. **Matchers (verificações):**
- `expect(valor, esperado)`
- `returnsNormally`, `throwsException`, `isA<T>()`, etc.

## Dicas Avançadas e Armadilhas Comuns

### 1. Teste lógica, não implementação
Evite testar detalhes internos (private), foque no comportamento público. Refatore para expor o que precisa ser testado.

### 2. Mock de dependências
Use pacotes como `mockito` ou `mocktail` para simular APIs, serviços e bancos de dados. Isso torna os testes rápidos e confiáveis.

### 3. Teste erros e exceções
Inclua casos de erro, exceção e entradas inválidas. Use `throwsException` e `throwsStateError` para garantir robustez.

### 4. Evite dependência de contexto Flutter
Para lógica pura, não use `BuildContext` ou widgets. Separe lógica de UI para facilitar testes unitários.

### 5. Cobertura não é tudo
Busque 80-90% de cobertura, mas foque em cenários críticos e fluxos de negócio. Cobertura alta sem qualidade não garante código seguro.

### 6. Teste código assíncrono
Use `async` e `await` nos testes para funções assíncronas. Utilize `expectLater` para streams e futures.

### 7. Teste de regressão
Inclua testes para bugs corrigidos, evitando que retornem em futuras alterações.

### 8. Teste de integração e widget
Além dos unitários, crie testes de widget e integração para garantir que componentes funcionam juntos.

### 9. Evite testes frágeis
Não dependa de dados externos, tempo ou ordem de execução. Use mocks e dados fixos.

### 10. Automatize na pipeline
Execute testes automaticamente em CI/CD para garantir qualidade contínua.

## Boas práticas
- Teste todos os fluxos e casos de erro.
- Mantenha os testes rápidos e independentes.
- Use nomes descritivos para os testes.
- Mantenha cobertura mínima de 80-90%.
- Execute os testes antes de cada commit.
- Refatore testes junto com o código.

## Executando os testes
No terminal, execute:
```
flutter test
```

## Referências
- [Documentação oficial Flutter: Testing](https://docs.flutter.dev/testing/overview)
- [Matchers do pacote test](https://pub.dev/packages/test)
- [Navigating the Hard Parts of Testing for Flutter Developers](https://dcm.dev/blog/2025/07/30/navigating-hard-parts-testing-flutter-developers/)

---
Este guia segue as recomendações oficiais do Flutter e dicas avançadas do mercado. Expanda conforme as necessidades do projeto.