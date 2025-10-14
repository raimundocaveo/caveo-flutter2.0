
# Guia de Arquitetura Flutter 
Este documento foi elaborado para times que buscam excelência em arquitetura Flutter, alinhado à [documentação oficial](https://docs.flutter.dev/app-architecture/guide) e padrões de mercado. Foca em escalabilidade, testabilidade, performance e segurança.

---


## 1. Princípios Fundamentais
- **Separação de responsabilidades:** UI, lógica de negócios e acesso a dados devem ser totalmente desacoplados. Use interfaces e injeção de dependência.
- **Reatividade:** Prefira widgets reativos, ValueNotifier, Streams e ChangeNotifier para garantir atualização eficiente da interface.
- **Imutabilidade:** Dados imutáveis facilitam testes, debugging e evitam efeitos colaterais.
- **Testabilidade:** Estruture o código para permitir mocks e testes unitários/integração desde o início.
- **Performance:** Minimize rebuilds, use const widgets, lazy loading e monitore com DevTools.

---

## 2. Camadas da Arquitetura


### 2.1. Apresentação (UI)
- Widgets devem ser o mais simples possível, sem lógica de negócios.
- Use StatelessWidget sempre que possível; StatefulWidget apenas para estados locais.
- Organize views em componentes reutilizáveis e modulares.

**Exemplo:**
```dart
class LoginView extends StatelessWidget {
  final LoginController controller;
  const LoginView({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(onChanged: controller.onEmailChanged),
        ElevatedButton(
          onPressed: controller.login,
          child: const Text('Entrar'),
        ),
      ],
    );
  }
}
```

### 2.2. Gerenciamento de Estado
- Centralize o estado com Provider. Prefira Provider para projetos novos (simples, testável e integrado ao ecossistema Flutter).
- Evite múltiplos padrões misturados; documente a escolha.
- Use selectors e listeners para otimizar rebuilds.

**Exemplo com Provider:**
```dart
class LoginController extends ChangeNotifier {
  String email = '';
  void onEmailChanged(String value) {
    email = value;
    notifyListeners();
  }
  // ...
}

// No main.dart ou widget superior:
ChangeNotifierProvider(
  create: (_) => LoginController(),
  child: LoginView(),
)
```


### 2.3. Lógica de Negócios
- Implemente regras em UseCases, Controllers ou Services.
- Separe lógica de UI e regras de negócio.
- Use testes unitários para garantir integridade.

**Exemplo de UseCase:**
```dart
class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<bool> execute(String email, String password) async {
    return await repository.login(email, password);
  }
}
```


### 2.4. Acesso a Dados
- Use repositórios para abstrair APIs, banco local, cache, etc.
- Implemente interfaces para facilitar mocks e testes.
- Prefira Dio, Retrofit ou http para chamadas REST.

**Exemplo de Repository:**
```dart
abstract class AuthRepository {
  Future<bool> login(String email, String password);
}

class AuthRepositoryImpl implements AuthRepository {
  final Dio dio;
  AuthRepositoryImpl(this.dio);

  @override
  Future<bool> login(String email, String password) async {
    final response = await dio.post('/login', data: {
      'email': email,
      'password': password,
    });
    return response.statusCode == 200;
  }
}
```

---


## 3. Padrões Recomendados
- **Clean Architecture:** Divisão em camadas (presentation, domain, data), dependências invertidas, testabilidade máxima.

**Exemplo Clean Architecture:**
```dart
// Domain
class LoginEntity {
  final String email;
  final String password;
  // ...
}

// Data
class LoginRepositoryImpl implements LoginRepository {
  // ...
}

// Presentation
class LoginController {
  // ...
}
```

- **MVVM/MVC:** Útil para apps com UI complexa e lógica de apresentação.
- **DDD (Domain Driven Design):** Modelagem centrada no domínio, útil para apps corporativos.
- **MVU (Model-View-Update):** Para apps altamente reativos.

---

## 4. Boas Práticas
- Widgets pequenos, modulares e reutilizáveis.
- Centralize e documente o gerenciamento de estado.
- Testes unitários, de integração e de widget obrigatórios.
- Lógica de negócios nunca na UI.
- Documente dependências, fluxos principais e decisões arquiteturais.
- Use linter e análise estática (pedantic, very_good_analysis).
- CI/CD com validação de arquitetura e testes.

---

## 5. Estrutura de Pastas Recomendada
```
lib/
  core/
    base_usecase.dart
    error_handler.dart
    di/
  features/
    login/
      login_view.dart
      login_controller.dart
      login_repository.dart
      login_state.dart
    home/
      home_view.dart
      home_controller.dart
      home_repository.dart
      home_state.dart
  shared/
    widgets/
    services/
    models/
    themes/
  config/
    environment.dart
    config_provider.dart
```

---

## 6. Referências e Links Avançados
- [Flutter App Architecture Guide](https://docs.flutter.dev/app-architecture/guide)
- [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt/intro)
- [Clean Architecture in Flutter](https://medium.com/flutter-community/flutter-clean-architecture-2e5e2afc6f7e)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Very Good CLI](https://verygoodcli.dev/) – Ferramenta para scaffolding de projetos profissionais
- [Flutter DevTools](https://docs.flutter.dev/tools/devtools/overview)

---
Este guia foi criado para servir como referência de arquitetura para times Flutter que buscam robustez, escalabilidade e qualidade. Adapte conforme o contexto do seu produto e equipe.
