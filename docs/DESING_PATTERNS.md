# Design Patterns em Flutter - Projeto Caveo

Este documento apresenta os principais padrões de projeto utilizados no projeto Caveo, com exemplos reais do código.

---

## 📚 Índice

1. [Command Pattern](#1-command-pattern-result_command)
2. [Exemplos Reais do Projeto](#2-exemplos-reais-do-projeto)
3. [Tipos de Commands](#3-tipos-de-commands)
4. [Estados do Command](#4-estados-do-command)
5. [Boas Práticas do Projeto](#5-boas-práticas-do-projeto)
6. [Integração com Provider](#6-integração-com-provider)
7. [Testando Commands](#7-testando-commands)
8. [Result Pattern](#8-result-pattern) ⭐
9. [Referências](#9-referências)

---

## 1. Command Pattern (result_command)

O projeto utiliza o **`result_command`** package para implementar o Command Pattern de forma funcional e reativa. Este padrão encapsula ações assíncronas como objetos, facilitando testes, composição e gerenciamento de estado.

### Por que usar Command Pattern?

- ✅ **Separação de responsabilidades**: Lógica de negócio desacoplada da UI
- ✅ **Estado automático**: Gerencia loading, success e error automaticamente
- ✅ **Testabilidade**: Fácil de mockar e testar
- ✅ **Reatividade**: Integra perfeitamente com Provider/ChangeNotifier
- ✅ **Composição**: Permite encadear múltiplos comandos

---

## 2. Exemplos Reais do Projeto

### Exemplo 1: NetIncomeViewModel

Simula cálculo de renda líquida usando Command1 (comando com 1 parâmetro):

```dart
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class NetIncomeViewModel extends ChangeNotifier {
  final NetIncomeSimulatorRepository _repository;
  final UserProfile _userProfile;

  // ✨ Command1: Comando que recebe 1 parâmetro (double total)
  late final simulateCommand = Command1(_simulateNetIncome);

  NetIncomeRepositoryOutputDTO? _result;
  NetIncomeRepositoryOutputDTO? get result => _result;

  NetIncomeViewModel({
    required NetIncomeSimulatorRepository repository,
    required UserProfile userProfile,
  })  : _repository = repository,
        _userProfile = userProfile;

  // Implementação privada do comando
  AsyncResult<Unit> _simulateNetIncome(double total) async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(
        Exception('Document number is required'),
      );
    }

    final response = await _repository.simulateNetIncome(
      total: total,
      documentNumber: documentNumber,
    );

    if (response.isError()) {
      return Failure(Exception('Failed to simulate'));
    }

    _result = response.getOrNull();
    return const Success(unit);
  }
}
```

**Uso na UI:**

```dart
class NetIncomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NetIncomeViewModel>();

    return Column(
      children: [
        // Estado do comando gerenciado automaticamente
        if (vm.simulateCommand.running)
          CircularProgressIndicator(),

        // Exibe erro se houver
        if (vm.simulateCommand.error != null)
          Text('Erro: ${vm.simulateCommand.error}'),

        // Exibe resultado
        if (vm.result != null)
          Text('Resultado: ${vm.result!.netIncome}'),

        ElevatedButton(
          // Executa o comando com parâmetro
          onPressed: () => vm.simulateCommand.execute(1000.0),
          child: Text('Simular'),
        ),
      ],
    );
  }
}
```

---

### Exemplo 2: NPS Survey Service (Nosso código!)

Integração com pesquisas NPS usando Result Pattern + Service:

```dart
import 'package:result_dart/result_dart.dart';

/// Repository com Result Pattern
class NpsSurveyRepositoryImpl implements NpsSurveyRepository {
  final AsyncResultClient _client;

  @override
  AsyncResult<NpsSurveyModel> getCurrentSurvey(int userId) {
    return _client
        .get(NpsRoutes.getCurrentNpsSurvey(userId))
        .map((response) {
          final survey = NpsSurveyModel.fromJson(response.data);
          LoggerService.info('Pesquisa obtida com sucesso');
          return survey;
        })
        .mapError((error) {
          LoggerService.error('Erro ao buscar pesquisa: $error');
          return error;
        });
  }
}

/// Service de alto nível
class NpsSurveyService {
  final NpsSurveyRepository _repository;

  Future<bool> shouldShowSurvey({int? userId}) async {
    final result = await _repository.getCurrentSurvey(userId);

    return result.fold(
      (survey) {
        _currentSurvey = survey;
        return survey.shouldShowSurvey;
      },
      (error) {
        _currentSurvey = NpsSurveyModel.empty();
        return false;
      },
    );
  }
}
```

**Uso na UI:**

```dart
class HomeScreen extends StatefulWidget {
  @override
  void initState() {
    super.initState();
    // Simples e direto!
    NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
  }
}
```

---

## 3. Tipos de Commands

O `result_command` fornece diferentes tipos de comandos:

| Tipo                 | Uso            | Exemplo                                         |
| -------------------- | -------------- | ----------------------------------------------- |
| `Command0`           | Sem parâmetros | `loadCommand = Command0(_loadData)`             |
| `Command1<T>`        | 1 parâmetro    | `saveCommand = Command1<String>(_save)`         |
| `Command2<T1,T2>`    | 2 parâmetros   | `updateCommand = Command2<int,String>(_update)` |
| `Command3<T1,T2,T3>` | 3 parâmetros   | `createCommand = Command3<...>(_create)`        |

---

## 4. Estados do Command

Cada comando possui propriedades de estado:

```dart
class MyViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_load);

  void checkState() {
    // Estados disponíveis:
    loadCommand.running;      // bool - está executando?
    loadCommand.completed;    // bool - foi completado?
    loadCommand.error;        // Exception? - erro se houver
    loadCommand.result;       // Result? - resultado completo
  }

  AsyncResult<Unit> _load() async {
    // Sua lógica aqui
  }
}
```

---

## 5. Boas Práticas do Projeto

### ✅ DO - Faça

```dart
// 1. Use Result Pattern para operações que podem falhar
AsyncResult<User> fetchUser() async {
  return _client.get('/user').map((response) => User.fromJson(response));
}

// 2. Combine Command com ChangeNotifier
class MyViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_load);
}

// 3. Trate erros com fold
result.fold(
  (success) => handleSuccess(success),
  (error) => handleError(error),
);

// 4. Use LoggerService para logging
LoggerService.info('Operação concluída com sucesso');
LoggerService.error('Erro na operação', error: error);
```

### ❌ DON'T - Evite

```dart
// 1. Não use try-catch quando tiver Result Pattern
// ❌ EVITE
try {
  final result = await repository.fetch();
} catch (e) {
  // ...
}

// ✅ PREFIRA
final result = await repository.fetch();
result.fold(
  (data) => handleSuccess(data),
  (error) => handleError(error),
);

// 2. Não misture lógica de negócio na UI
// ❌ EVITE
ElevatedButton(
  onPressed: () async {
    final result = await api.post('/data');
    if (result.statusCode == 200) {
      // lógica complexa aqui
    }
  },
)

// ✅ PREFIRA
ElevatedButton(
  onPressed: () => viewModel.saveCommand.execute(),
)

// 3. Não ignore erros silenciosamente
// ❌ EVITE
catch (e) {
  // ignora
}

// ✅ PREFIRA
.mapError((error) {
  LoggerService.error('Erro: $error', error: error);
  return error;
});
```

---

## 6. Integração com Provider

Exemplo completo de integração:

```dart
// ViewModel
class MyViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadData);
  late final saveCommand = Command1<String>(_saveData);

  AsyncResult<Unit> _loadData() async {
    // Lógica de carregamento
    final result = await repository.fetchData();
    notifyListeners(); // Notifica mudanças
    return result;
  }

  AsyncResult<Unit> _saveData(String data) async {
    final result = await repository.save(data);
    notifyListeners();
    return result;
  }
}

// Provedor
ChangeNotifierProvider(
  create: (_) => MyViewModel(repository: getIt<Repository>()),
  child: MyScreen(),
)

// UI
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MyViewModel>();

    return Column(
      children: [
        if (vm.loadCommand.running)
          CircularProgressIndicator(),

        ElevatedButton(
          onPressed: vm.loadCommand.execute,
          child: Text('Carregar'),
        ),
      ],
    );
  }
}
```

---

## 7. Testando Commands

Commands são fáceis de testar:

```dart
void main() {
  late MyViewModel viewModel;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    viewModel = MyViewModel(repository: mockRepository);
  });

  test('loadCommand deve carregar dados com sucesso', () async {
    // Arrange
    when(() => mockRepository.fetchData())
        .thenAnswer((_) async => Success(mockData));

    // Act
    await viewModel.loadCommand.execute();

    // Assert
    expect(viewModel.loadCommand.completed, true);
    expect(viewModel.loadCommand.error, null);
    verify(() => mockRepository.fetchData()).called(1);
  });

  test('loadCommand deve tratar erros', () async {
    // Arrange
    final error = Exception('Network error');
    when(() => mockRepository.fetchData())
        .thenAnswer((_) async => Failure(error));

    // Act
    await viewModel.loadCommand.execute();

    // Assert
    expect(viewModel.loadCommand.error, error);
  });
}
```

---

## 8. Result Pattern

O **Result Pattern** é uma abordagem funcional para tratamento de erros que torna os erros explícitos e elimina a necessidade de blocos try-catch. No projeto Caveo, usamos o package `result_dart` para implementar este padrão.

### Por que usar Result Pattern?

- ✅ **Erros explícitos na assinatura** - `AsyncResult<T>` deixa claro que a operação pode falhar
- ✅ **ZERO try-catch** - Código mais limpo e funcional
- ✅ **Composição funcional** - Métodos `.map()`, `.flatMap()`, `.fold()`
- ✅ **Railway-Oriented Programming** - Erros fluem automaticamente pela pipeline
- ✅ **Testabilidade** - Mais fácil mockar Success/Failure do que exceções

---

### ❌ Exemplo RUIM: Misturando try-catch com Result

```dart
// ❌ UserRepositoryImpl (ANTES da refatoração)
@override
AsyncResult<Myself> getMyself() async {
  try {
    final myself = await _client.get('/v3/auth/myself');

    if (myself.isError()) {
      LoggerService.error('Erro ao obter dados do usuário');
      return Failure(
        myself.exceptionOrNull() ?? Exception('Erro inesperado'),
      );
    }

    final data = myself.getOrNull();

    if (data == null) {
      LoggerService.error('Resposta vazia');
      return Failure(Exception('Resposta vazia'));
    }

    return Success(Myself.fromJson(data.data));
  } on DioException catch (e) {
    LoggerService.error('Erro ao obter dados', error: e);
    return Failure(Exception('Erro ao obter dados do usuário'));
  } on Exception catch (e) {
    LoggerService.error('Erro ao obter dados', error: e);
    return Failure(Exception('Erro ao obter dados do usuário'));
  }
}
```

**Problemas:**

- 🔴 Mistura Result Pattern com try-catch (inconsistente)
- 🔴 Muito verboso (60+ linhas para operação simples)
- 🔴 Múltiplos pontos de erro para manter
- 🔴 Repetição de código de log
- 🔴 Não aproveita composição funcional

---

### ✅ Exemplo BOM: Result Pattern Puro

```dart
// ✅ NpsSurveyRepositoryImpl (DEPOIS da refatoração)
@override
AsyncResult<NpsSurveyModel> getCurrentSurvey(int userId) {
  LoggerService.info(
    'Buscando pesquisa NPS para o usuário $userId',
    metadata: LoggerMetadata(
      resource: 'NpsSurveyRepository',
      userId: userId.toString(),
      additionalData: {'action': 'get_current_survey'},
    ),
  );

  return _client.get(NpsRoutes.getCurrentNpsSurvey(userId)).map((response) {
    // Transforma Response em NpsSurveyModel
    final survey = NpsSurveyModel.fromJson(
      response.data as Map<String, dynamic>,
    );

    LoggerService.info(
      'Pesquisa NPS obtida com sucesso',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyRepository',
        userId: userId.toString(),
        additionalData: {
          'action': 'get_current_survey',
          'surveyId': survey.id,
          'shouldShow': survey.shouldShowSurvey,
        },
      ),
    );

    return survey;
  }).mapError((error) {
    // Loga erro e deixa propagar como Failure
    LoggerService.error(
      'Erro ao buscar pesquisa NPS: $error',
      error: error,
      metadata: LoggerMetadata(
        resource: 'NpsSurveyRepository',
        userId: userId.toString(),
        additionalData: {'action': 'get_current_survey'},
      ),
    );

    return error;
  });
}
```

**Benefícios:**

- ✅ **ZERO try-catch** - Código funcional puro
- ✅ **Pipeline clara** - Client → map → mapError
- ✅ **Logging estruturado** - Em ambos os caminhos (success/error)
- ✅ **Conciso** - 30 linhas vs 60+ linhas
- ✅ **Componível** - Fácil adicionar mais transformações

---

### 📚 Métodos Principais do Result Pattern

#### 1. `map<R>(R Function(S) fn)` - Transforma sucesso

```dart
return _client.get(url)
    .map((response) => response.data)
    .map((data) => Model.fromJson(data));
```

#### 2. `mapError<E>(E Function(F) fn)` - Transforma erro

```dart
return _client.get(url)
    .mapError((error) {
      LoggerService.error('Erro: $error');
      return error;
    });
```

#### 3. `fold<R>()` - Pattern matching explícito

```dart
final result = await repository.getData();

return result.fold(
  (success) {
    // Caminho feliz
    _data = success;
    return true;
  },
  (error) {
    // Caminho de erro
    _data = null;
    return false;
  },
);
```

#### 4. `flatMap<R>()` - Compõe operações que retornam Result

```dart
return fetchUser(userId)
    .flatMap((user) => validateUser(user))
    .flatMap((user) => saveUser(user));
```

#### 5. `getOrElse()` - Valor default em caso de erro

```dart
final survey = await result.getOrElse(
  (error) => NpsSurveyModel.empty(),
);
```

---

### 🎨 Exemplo Real: NPS Survey Service

**Service usando `fold()` para tratar Result:**

```dart
Future<bool> shouldShowSurvey({int? userId}) async {
  final uid = userId ?? _currentUserId;

  if (uid == null) {
    LoggerService.warn('UserId não fornecido');
    return false;
  }

  // Usa Result pattern - sem try-catch!
  final result = await _repository.getCurrentSurvey(uid);

  return result.fold(
    (survey) {
      // Success
      _currentSurvey = survey;
      _currentUserId = uid;

      LoggerService.info(
        'Verificação de pesquisa NPS concluída',
        metadata: LoggerMetadata(
          resource: 'NpsSurveyService',
          userId: uid.toString(),
          additionalData: {
            'action': 'should_show_survey',
            'shouldShow': survey.shouldShowSurvey,
            'surveyId': survey.id,
          },
        ),
      );

      return survey.shouldShowSurvey;
    },
    (error) {
      // Failure - retorna false ao invés de propagar
      LoggerService.info(
        'Nenhuma pesquisa NPS disponível (erro tratado)',
        metadata: LoggerMetadata(
          resource: 'NpsSurveyService',
          userId: uid.toString(),
          additionalData: {
            'action': 'should_show_survey',
            'error': error.toString(),
          },
        ),
      );

      // Seta modelo vazio no cache
      _currentSurvey = NpsSurveyModel.empty();
      _currentUserId = uid;

      return false;
    },
  );
}
```

**Uso simples na UI:**

```dart
class HomeScreen extends StatefulWidget {
  @override
  void initState() {
    super.initState();
    // Simples e direto - o service cuida de tudo!
    NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
  }
}
```

---

### 🧪 Testabilidade com Result Pattern

```dart
test('deve retornar pesquisa quando API retorna sucesso', () async {
  // Arrange - Mock retorna Success
  when(() => mockRepository.getCurrentSurvey(any()))
      .thenAnswer((_) async => Success(mockSurvey));

  // Act
  final shouldShow = await service.shouldShowSurvey(userId: 123);

  // Assert
  expect(shouldShow, true);
  expect(service.currentSurvey?.id, mockSurvey.id);
});

test('deve retornar false quando API falha', () async {
  // Arrange - Mock retorna Failure
  when(() => mockRepository.getCurrentSurvey(any()))
      .thenAnswer((_) async => Failure(Exception('Network error')));

  // Act
  final shouldShow = await service.shouldShowSurvey(userId: 123);

  // Assert
  expect(shouldShow, false);
  expect(service.currentSurvey?.isEmpty, true);
});
```

**Vantagens nos testes:**

- ✅ Sem necessidade de mockar exceções
- ✅ Testes mais simples e diretos
- ✅ Caminhos de sucesso e erro claros
- ✅ Fácil testar ambos os cenários

---

### 📊 Antes vs Depois - Comparação

| Aspecto              | Com try-catch ❌          | Com Result Pattern ✅          |
| -------------------- | ------------------------- | ------------------------------ |
| **Linhas de código** | 60+ linhas                | 30 linhas                      |
| **Erros explícitos** | Não (pode lançar exceção) | Sim (`AsyncResult<T>`)         |
| **Composição**       | Difícil                   | Fácil (`.map()`, `.flatMap()`) |
| **Logging**          | Repetitivo                | Centralizado                   |
| **Testabilidade**    | Difícil (mockar exceções) | Fácil (Success/Failure)        |
| **Manutenção**       | Alto custo                | Baixo custo                    |

---

### 📝 Convenções do Projeto

#### 1. Repository sempre retorna `AsyncResult<T>`

```dart
abstract class NpsSurveyRepository {
  AsyncResult<NpsSurveyModel> getCurrentSurvey(int userId);
  AsyncResult<Unit> markAsViewed(int surveyId);
  AsyncResult<Unit> markAsAnswered(int surveyId);
}
```

#### 2. Service usa `fold()` para tratar Result

```dart
Future<bool> myMethod() async {
  final result = await _repository.getData();

  return result.fold(
    (success) => handleSuccess(success),
    (error) => handleError(error),
  );
}
```

#### 3. Use `.map()` e `.mapError()` para transformações

```dart
return _client.get(url)
    .map((response) => parseData(response))
    .mapError((error) => logAndReturn(error));
```

#### 4. Sempre logue em ambos os caminhos

```dart
return _client.get(url).map((response) {
  LoggerService.info('✅ Sucesso');
  return response;
}).mapError((error) {
  LoggerService.error('❌ Erro', error: error);
  return error;
});
```

---

## 9. Referências

### 📚 Documentação do Projeto

- [Clean Architecture Guide](ARQUITETURA.md) - Guia de arquitetura do projeto
- [DRY Principle](DRY_PRINCIPLE.md) - Don't Repeat Yourself
- [KISS Principle](KISS_PRINCIPLE.md) - Keep It Simple, Stupid

### 🔗 Links Externos

- [Flutter Command Pattern](https://docs.flutter.dev/app-architecture/design-patterns/command)
- [result_command package](https://pub.dev/packages/result_command)
- [result_dart package](https://pub.dev/packages/result_dart)
- [Railway Oriented Programming](https://fsharpforfunandprofit.com/rop/)

---

**📝 Nota**: Este documento reflete os padrões **reais** utilizados no projeto Caveo. Use-o como referência para manter consistência no código.
