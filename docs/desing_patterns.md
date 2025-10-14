# Design Patterns em Flutter

Este documento apresenta os principais padrões de projeto recomendados para Flutter, com foco em Command Pattern, conforme a [documentação oficial](https://docs.flutter.dev/app-architecture/design-patterns/command).

---

## 1. Command Pattern

O padrão Command encapsula uma ação (comando) como um objeto, permitindo parametrizar, agendar, desfazer ou registrar operações. É útil para separar lógica de UI, facilitar testes e reuso de comandos.

### Estrutura básica
```dart
abstract class Command {
  Future<void> execute();
}
```

### Exemplo prático
```dart
class LoginCommand {
  final AuthRepository repository;
  LoginCommand(this.repository);

  Future<bool> execute(String email, String password) async {
    return await repository.login(email, password);
  }
}

class LoginController extends ChangeNotifier {
  final LoginCommand loginCommand;
  String email = '';
  String password = '';
  bool isLoading = false;
  String? error;

  LoginController(this.loginCommand);

  Future<void> login() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final success = await loginCommand.execute(email, password);
      if (!success) error = 'Credenciais inválidas';
    } catch (e) {
      error = 'Erro inesperado';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
```

### Vantagens
- Separação clara entre UI e lógica de negócio
- Facilita testes unitários e mocks
- Permite reuso e composição de comandos
- Ajuda a implementar undo/redo, filas e agendamento

### Quando usar
- Para ações que podem ser desacopladas da UI
- Para fluxos complexos, múltiplos comandos ou agendamento
- Para facilitar testes e manutenção

---

## Referências
- [Flutter Command Pattern](https://docs.flutter.dev/app-architecture/design-patterns/command)
- [Design Patterns em Flutter](https://docs.flutter.dev/app-architecture/design-patterns/overview)

---
Este guia pode ser expandido com outros padrões (Observer, Singleton, Factory, etc) conforme necessidade do projeto.
