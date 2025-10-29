# 📊 Guia Completo: NPS + Survicate

Documentação completa sobre integração de pesquisas NPS com Survicate SDK no app Caveo.

---

## 📚 Índice

### 1. [Visão Geral](#1-visão-geral)

- [O que é NPS + Survicate?](#o-que-é-nps--survicate)
- [Como funciona?](#como-funciona)
- [Benefícios](#benefícios)

### 2. [Arquitetura](#2-arquitetura)

- [Diagrama de Camadas](#diagrama-de-camadas)
- [Componentes](#componentes)
- [Fluxo de Dados](#fluxo-de-dados)

### 3. [Guia Rápido de Uso](#3-guia-rápido-de-uso)

- [Implementação na Home](#implementação-na-home)
- [Uso em Outras Telas](#uso-em-outras-telas)
- [Código Pronto](#código-pronto)

### 4. [SDK Survicate - Configuração](#4-sdk-survicate---configuração)

- [Inicialização](#inicialização)
- [Eventos](#eventos)
- [User Traits](#user-traits)
- [Navegação entre Telas](#navegação-entre-telas)

### 5. [API e Modelo de Dados](#5-api-e-modelo-de-dados)

- [Endpoints](#endpoints)
- [Modelo NpsSurveyModel](#modelo-npssurveymodel)
- [Exemplos de Resposta](#exemplos-de-resposta)

### 6. [Uso Avançado](#6-uso-avançado)

- [Verificar sem exibir](#verificar-sem-exibir)
- [Controle manual](#controle-manual)
- [Personalizações](#personalizações)
- [Event Listeners](#event-listeners)

### 7. [Testes](#7-testes)

- [Testes Unitários](#testes-unitários)
- [Testes de Integração](#testes-de-integração)
- [Testes Manuais](#testes-manuais)

### 8. [Boas Práticas](#8-boas-práticas)

- [Do's ✅](#dos-)
- [Don'ts ❌](#donts-)
- [Segurança](#segurança)

### 9. [Troubleshooting](#9-troubleshooting)

- [Problemas Comuns](#problemas-comuns)
- [Logs e Métricas](#logs-e-métricas)
- [Suporte](#suporte)

### 10. [Referências](#10-referências)

---

## 1. Visão Geral

### O que é NPS + Survicate?

O sistema integra pesquisas NPS (Net Promoter Score) gerenciadas por API com o Survicate SDK para coletar feedback dos usuários de forma automatizada e escalável.

**NPS (Net Promoter Score)**: Métrica que mede a satisfação e lealdade dos clientes através de uma pergunta simples: "De 0 a 10, quanto você recomendaria nosso produto?"

**Survicate**: Plataforma de pesquisas que permite criar surveys customizadas e exibi-las em apps mobile.

### Como funciona?

```
1. API do backend controla QUANDO mostrar pesquisas
   ↓
2. App consulta API ao abrir telas específicas (ex: Home)
   ↓
3. Se API retornar pesquisa pendente → Modal Survicate aparece
   ↓
4. Usuário responde → API é atualizada automaticamente
   ↓
5. Métricas são registradas 
```

### Benefícios

- ✅ **Zero configuração manual** - API decide tudo
- ✅ **1 linha de código** - Super fácil de usar
- ✅ **Escalável** - Use em qualquer tela
- ✅ **Testável** - Mocks e testes completos
- ✅ **Monitorado** - Logs estruturados no Datadog
- ✅ **Não invasivo** - Falhas não quebram o app

---

## 2. Arquitetura

### Diagrama de Camadas

```
┌─────────────────────────────────────────────┐
│           UI / Screens                       │
│     (HomeScreen, LoginScreen, etc)          │
└────────────────┬────────────────────────────┘
                 │ chama
┌────────────────▼────────────────────────────┐
│          NpsSurveyService                   │  ← Camada de fácil uso
│  • Singleton                                │     (Service Layer)
│  • Métodos simples                          │
│  • Gerencia Survicate SDK                   │
└────────────────┬────────────────────────────┘
                 │ usa
┌────────────────▼────────────────────────────┐
│     NpsSurveyRepository (Interface)         │  ← Abstração
│  • AsyncResult<T>                           │     (Business Logic)
│  • getCurrentSurvey()                       │
│  • markAsViewed()                           │
│  • markAsAnswered()                         │
└────────────────┬────────────────────────────┘
                 │ implementa
┌────────────────▼────────────────────────────┐
│   NpsSurveyRepositoryImpl                   │  ← Implementação
│  • AsyncResultClient                        │     (Data Layer)
│  • Result Pattern                           │
│  • Logging estruturado                      │
└────────────────┬────────────────────────────┘
                 │ chama
┌────────────────▼────────────────────────────┐
│          API Backend                         │
│  GET  /api/nps/current/{userId}            │
│  PUT  /api/nps/viewed/{surveyId}           │
│  PUT  /api/nps/answered/{surveyId}         │
└─────────────────────────────────────────────┘
```

### Componentes

#### 1. **NpsSurveyModel**

- Representa os dados da pesquisa NPS
- Métodos: `fromJson()`, `toJson()`, `shouldShowSurvey`, `isEmpty`
- Localização: `lib/shared/models/nps_survey_model.dart`

#### 2. **NpsSurveyRepository** (Interface)

- Define contrato de comunicação com API
- Retorna `AsyncResult<T>` (Result Pattern)
- Localização: `lib/shared/repositories/nps_survey_repository.dart`

#### 3. **NpsSurveyRepositoryImpl**

- Implementação concreta do repository
- Usa `AsyncResultClient` para chamadas HTTP
- Logging completo com `LoggerService`
- Localização: `lib/shared/repositories/nps_survey_repository_impl.dart`

#### 4. **NpsSurveyService**

- Service de alto nível (fácil de usar)
- Singleton pattern
- Integra com Survicate SDK
- Localização: `lib/shared/services/nps_survey_service.dart`

#### 5. **SurvicateService**

- Wrapper do Survicate SDK
- Métodos estáticos para fácil uso
- Tratamento de erros centralizado
- Localização: `lib/shared/services/survicate/survicate_service.dart`

### Fluxo de Dados

**Fluxo Completo (Exemplo: Usuário entra na Home)**

```
1. HomeScreen.initState()
   ↓
2. addPostFrameCallback() - aguarda render
   ↓
3. _checkAndShowNpsSurvey()
   ↓
4. NpsSurveyService.checkAndShowSurvey(userId)
   ├─ 4.1. Repository.getCurrentSurvey(userId)
   │      ├─ HTTP GET /api/nps/current/{userId}
   │      └─ Retorna AsyncResult<NpsSurveyModel>
   ├─ 4.2. Service verifica shouldShowSurvey
   ├─ 4.3. Se SIM:
   │      ├─ SurvicateService.initialize()
   │      ├─ SurvicateService.setUserTraits([...])
   │      ├─ SurvicateService.invokeEvent('nps_survey_trigger')
   │      ├─ Modal Survicate aparece
   │      └─ Repository.markAsViewed(surveyId)
   └─ 4.4. Se NÃO: nada acontece
```

---

## 3. Guia Rápido de Uso

### Implementação na Home

**Arquivo:** `lib/features/home/home/home_view_controller.dart`

#### Passo 1: Importar

```dart
import '../../../shared/services/nps_survey_service.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../core/domain/entities/logger_metadata.dart';
```

#### Passo 2: Adicionar no initState

```dart
class _HomeViewControllerState extends State<HomeViewController> {
  @override
  void initState() {
    super.initState();

    // ✨ Adicionar aqui
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowNpsSurvey();
    });

    // ... resto do código
  }
}
```

#### Passo 3: Criar método privado

```dart
/// Verifica e exibe pesquisa NPS automaticamente
Future<void> _checkAndShowNpsSurvey() async {
  try {
    // Obtém userId do usuário logado
    final userId = StorageService.getUserId();

    if (userId == null) {
      LoggerService.warn(
        'UserId não disponível para verificação de NPS',
        metadata: const LoggerMetadata(
          resource: 'HomeViewController',
          additionalData: {'action': 'check_nps_survey'},
        ),
      );
      return;
    }

    // 🎯 LINHA MÁGICA - Faz tudo automaticamente!
    await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);

    LoggerService.info(
      'Verificação de pesquisa NPS concluída',
      metadata: LoggerMetadata(
        resource: 'HomeViewController',
        userId: userId.toString(),
        additionalData: {'action': 'check_nps_survey_completed'},
      ),
    );
  } catch (e) {
    // Falha silenciosa - não impacta UX
    LoggerService.error(
      'Erro ao verificar pesquisa NPS',
      error: e,
      metadata: const LoggerMetadata(
        resource: 'HomeViewController',
        additionalData: {'action': 'check_nps_survey_error'},
      ),
    );
  }
}
```

### Uso em Outras Telas

#### Após Login

```dart
Future<void> _handleLogin() async {
  final success = await loginUseCase.execute(email, password);

  if (success) {
    final user = await getUserUseCase.execute();

    // Verifica pesquisa após login
    await NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);

    Navigator.pushReplacementNamed(context, '/home');
  }
}
```

#### Após Completar Ação

```dart
Future<void> _completeTask() async {
  await taskRepository.complete(taskId);

  // Mostra pesquisa após tarefa importante
  await NpsSurveyService.instance.checkAndShowSurvey(userId: currentUser.id);

  Navigator.pop(context);
}
```

#### Com Delay

```dart
Future<void> _checkWithDelay() async {
  await Future.delayed(Duration(seconds: 2));
  await NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
}
```

### Código Pronto

**Template completo para copiar e colar:**

```dart
class MyScreen extends StatefulWidget {
  @override
  _MyScreenState createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  @override
  void initState() {
    super.initState();

    // Verificar NPS após render
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkNpsSurvey();
    });
  }

  Future<void> _checkNpsSurvey() async {
    try {
      final userId = await getCurrentUserId();
      if (userId == null) return;

      await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);
    } catch (e) {
      // Falha silenciosa
      LoggerService.error('Erro NPS', error: e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Screen')),
      body: Center(child: Text('Content')),
    );
  }
}
```

---

## 4. SDK Survicate - Configuração

### Inicialização

O Survicate SDK é inicializado automaticamente pelo `NpsSurveyService`. Mas você também pode usar diretamente:

```dart
import 'package:caveo/shared/services/survicate/survicate_service.dart';

// Inicializar SDK (já feito no app startup)
SurvicateService.initialize();
```

### Eventos

#### Disparar Evento Simples

```dart
SurvicateService.invokeEvent('purchase_completed');
```

#### Evento com Propriedades

```dart
SurvicateService.invokeEventWithProperties(
  'purchase_completed',
  {
    'product': 'Premium Plan',
    'price': '99.90',
    'currency': 'BRL',
  },
);
```

### User Traits

#### Definir Trait Individual

```dart
import 'package:survicate_sdk/user_trait.dart';

SurvicateService.setUserTrait(
  UserTrait('email', 'usuario@example.com'),
);
```

#### Múltiplas Traits

```dart
SurvicateService.setUserTraits([
  UserTrait('email', 'usuario@example.com'),
  UserTrait('name', 'João Silva'),
  UserTrait('isPremium', true),
  UserTrait('age', 25),
]);
```

#### Tipos Suportados

```dart
// String
UserTrait('email', 'user@example.com')

// Int
UserTrait('age', 25)

// Bool
UserTrait('isPremium', true)

// DateTime
UserTrait('lastLogin', DateTime.now())
```

### Navegação entre Telas

```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    SurvicateService.enterScreen('HomeScreen');
  }

  @override
  void dispose() {
    SurvicateService.leaveScreen('HomeScreen');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(child: Text('Home Screen')),
    );
  }
}
```

---

## 5. API e Modelo de Dados

### Endpoints

#### GET /api/nps/current/{userId}

Busca a pesquisa NPS atual do usuário.

**Resposta com pesquisa pendente:**

```json
{
  "id": 61687,
  "userId": 12442,
  "event": "recorrente",
  "value": 0,
  "comment": "",
  "hasAnswered": false,
  "hasViewed": false,
  "sendAt": "2025-10-26",
  "createdAt": "2025-10-27T11:48:49.000Z",
  "updatedAt": "2025-10-27T11:51:04.000Z"
}
```

**Resposta sem pesquisa:**

```json
{
  "id": null,
  "userId": null,
  "event": null,
  "sendAt": null,
  "value": null,
  "comment": null,
  "createdAt": null,
  "updatedAt": null,
  "hasAnswered": false,
  "hasViewed": false
}
```

#### PUT /api/nps/viewed/{surveyId}

Marca a pesquisa como visualizada.

#### PUT /api/nps/answered/{surveyId}

Marca a pesquisa como respondida.

### Modelo NpsSurveyModel

```dart
class NpsSurveyModel {
  final int? id;
  final int? userId;
  final String? event;
  final String? sendAt;
  final int? value;
  final String? comment;
  final String? createdAt;
  final String? updatedAt;
  final bool hasAnswered;
  final bool hasViewed;

  // Getters
  bool get shouldShowSurvey =>
    id != null && !hasAnswered && !hasViewed;

  bool get isEmpty => id == null;

  // Métodos
  factory NpsSurveyModel.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson();
  NpsSurveyModel copyWith({...});
  factory NpsSurveyModel.empty();
}
```

### Exemplos de Resposta

#### Cenário 1: Deve Mostrar Pesquisa ✅

```json
{
  "id": 123,
  "userId": 456,
  "hasAnswered": false,
  "hasViewed": false
}
```

→ `shouldShowSurvey = true` → Modal aparece

#### Cenário 2: Já Respondida ❌

```json
{
  "id": 123,
  "hasAnswered": true
}
```

→ `shouldShowSurvey = false` → Nada acontece

#### Cenário 3: Sem Pesquisa ❌

```json
{
  "id": null
}
```

→ `isEmpty = true` → Nada acontece

---

## 6. Uso Avançado

### Verificar sem exibir

```dart
final shouldShow = await NpsSurveyService.instance.shouldShowSurvey(
  userId: user.id,
);

if (shouldShow) {
  print('Usuário tem pesquisa pendente!');
  // Fazer algo antes de exibir
}
```

### Controle Manual

#### Marcar como Visualizada

```dart
if (await NpsSurveyService.instance.shouldShowSurvey(userId: user.id)) {
  await showCustomSurveyDialog();
  await NpsSurveyService.instance.markAsViewed();
}
```

#### Marcar como Respondida

```dart
await NpsSurveyService.instance.markAsAnswered();
```

#### Acessar Pesquisa Atual

```dart
final survey = NpsSurveyService.instance.currentSurvey;

if (survey != null) {
  print('ID: ${survey.id}');
  print('Evento: ${survey.event}');
  print('Data: ${survey.sendAt}');
}
```

#### Limpar Cache

```dart
// Útil ao fazer logout
NpsSurveyService.instance.clearCache();
```

### Personalizações

#### Condições Específicas

```dart
Future<void> _checkConditionally() async {
  final user = await getUser();

  // Só mostra para usuários premium após 7 dias
  if (user.isPremium && user.daysSinceSignup > 7) {
    await NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
  }
}
```

#### Com Loading

```dart
Future<void> _checkWithLoading() async {
  setState(() => _isLoading = true);

  try {
    await NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
  } finally {
    setState(() => _isLoading = false);
  }
}
```

### Event Listeners

```dart
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  late SurvicateEventListener _listener;

  @override
  void initState() {
    super.initState();

    _listener = SurvicateService.addEventListeners(
      onSurveyDisplayed: (event) {
        print('Survey exibida: ${event.surveyId}');
        // Analytics
      },
      onQuestionAnswered: (event) {
        print('Questão ${event.questionId} respondida');
      },
      onSurveyClosed: (event) {
        print('Survey fechada');
      },
      onSurveyCompleted: (event) {
        print('Survey completada!');
        // Recompensar usuário
      },
    );
  }

  @override
  void dispose() {
    SurvicateService.removeEventListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container();
}
```

---

## 7. Testes

### Testes Unitários

#### Mock do Repository

```dart
class MockNpsSurveyRepository extends Mock implements NpsSurveyRepository {}

void main() {
  late NpsSurveyService service;
  late MockNpsSurveyRepository mockRepository;

  setUp(() {
    mockRepository = MockNpsSurveyRepository();
    service = NpsSurveyService(repository: mockRepository);
  });

  test('deve retornar true quando há pesquisa pendente', () async {
    // Arrange
    final survey = NpsSurveyModel(
      id: 123,
      event: 'recorrente',
      hasAnswered: false,
      hasViewed: false,
    );

    when(() => mockRepository.getCurrentSurvey(any()))
        .thenAnswer((_) async => Success(survey));

    // Act
    final shouldShow = await service.shouldShowSurvey(userId: 1);

    // Assert
    expect(shouldShow, true);
    verify(() => mockRepository.getCurrentSurvey(1)).called(1);
  });

  test('deve retornar false quando já respondida', () async {
    // Arrange
    final survey = NpsSurveyModel(
      id: 123,
      hasAnswered: true,
    );

    when(() => mockRepository.getCurrentSurvey(any()))
        .thenAnswer((_) async => Success(survey));

    // Act
    final shouldShow = await service.shouldShowSurvey(userId: 1);

    // Assert
    expect(shouldShow, false);
  });
}
```

### Testes de Integração

```dart
// Mock da API retornando pesquisa válida
when(() => mockRepository.getCurrentSurvey(any()))
    .thenAnswer((_) async => Success(NpsSurveyModel(
      id: 123,
      userId: 456,
      event: 'recorrente',
      hasAnswered: false,
      hasViewed: false,
    )));

// Abrir tela
await tester.pumpWidget(MyApp());
await tester.pumpAndSettle();

// Resultado esperado: Modal aparece
expect(find.byType(SurveyModal), findsOneWidget);
```

### Testes Manuais

1. Execute o app
2. Faça login
3. Navegue para a Home
4. Observe logs no Datadog:
   - "Buscando pesquisa NPS para o usuário X"
   - "Pesquisa NPS obtida com sucesso"
   - "Verificação concluída"
5. Modal deve aparecer se `shouldShowSurvey == true`

---

## 8. Boas Práticas

### Do's ✅

#### 1. Use `addPostFrameCallback`

```dart
// ✅ BOM - Aguarda render
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkNpsSurvey();
  });
}

// ❌ RUIM - Pode causar problemas
@override
void initState() {
  super.initState();
  _checkNpsSurvey(); // Executa antes da UI
}
```

#### 2. Falha Silenciosa

```dart
// ✅ BOM - Não impacta UX
try {
  await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);
} catch (e) {
  LoggerService.error('Erro NPS', error: e);
  // Home continua funcionando
}
```

#### 3. Valide UserId

```dart
// ✅ BOM
final userId = await getUserId();
if (userId == null) return;

await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);
```

#### 4. Limpe no Logout

```dart
// ✅ BOM
Future<void> logout() async {
  SurvicateService.reset();
  NpsSurveyService.instance.clearCache();
  await authService.logout();
}
```

#### 5. Use Nomes Descritivos

```dart
// ✅ BOM
SurvicateService.invokeEvent('checkout_completed');

// ❌ RUIM
SurvicateService.invokeEvent('button');
```

### Don'ts ❌

#### 1. Não Inicialize Múltiplas Vezes

```dart
// ❌ RUIM
SurvicateService.initialize();
SurvicateService.initialize(); // Desnecessário
```

#### 2. Não Envie Dados Sensíveis

```dart
// ❌ RUIM - Não envie senhas ou dados bancários
SurvicateService.setUserTrait(UserTrait('password', '12345'));
SurvicateService.setUserTrait(UserTrait('cpf', '12345678900'));
```

#### 3. Não Rastreie Todas as Telas

```dart
// ❌ RUIM - Rastreie apenas telas relevantes
SurvicateService.enterScreen('LoadingScreen');
SurvicateService.enterScreen('SplashScreen');
```

#### 4. Não Chame Múltiplas Vezes

```dart
// ❌ RUIM
void onRefresh() {
  _checkNpsSurvey(); // Não faça isso
  widget.viewModel.refreshHome();
}

// ✅ BOM - Apenas no initState
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkNpsSurvey();
  });
}
```

### Segurança

- ✅ Sempre use HTTPS para API
- ✅ Valide dados antes de enviar
- ✅ Não envie PII (Personal Identifiable Information)
- ✅ Use logs estruturados (sem dados sensíveis)
- ✅ Implemente rate limiting no backend

---

## 9. Troubleshooting

### Problemas Comuns

#### Problema 1: Pesquisa não aparece

**Possíveis causas:**

- SDK não foi inicializado
- UserId inválido ou null
- API não retorna pesquisa pendente
- Pesquisa já foi respondida/visualizada

**Solução:**

```dart
// 1. Verificar inicialização
if (!SurvicateService.isInitialized) {
  SurvicateService.initialize();
}

// 2. Verificar userId
final userId = await getUserId();
print('UserId: $userId'); // Deve ser != null

// 3. Verificar resposta da API (logs Datadog)
// 4. Confirmar shouldShowSurvey == true
```

#### Problema 2: Modal aparece múltiplas vezes

**Causa:** Múltiplas chamadas a `checkAndShowSurvey()`

**Solução:**

```dart
// ✅ Chamar apenas UMA vez no initState
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkNpsSurvey(); // Uma única vez
  });
}
```

#### Problema 3: Erro de inicialização

**Erro:**

```
StateError: NpsSurveyService não foi inicializado
```

**Solução:**

```dart
// No main.dart ou app startup
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar service
  NpsSurveyService.initialize(
    NpsSurveyRepositoryImpl(client: AsyncResultClient()),
  );

  runApp(MyApp());
}
```

#### Problema 4: API retorna erro 401

**Causa:** Token de autenticação inválido

**Solução:**

```dart
// Verificar se usuário está autenticado
final isAuthenticated = await authService.isAuthenticated();
if (!isAuthenticated) {
  // Redirecionar para login
  Navigator.pushReplacementNamed(context, '/login');
  return;
}

await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);
```

### Logs e Métricas

#### Logs de Sucesso

```
[info] Buscando pesquisa NPS para o usuário 12442
[info] Pesquisa NPS obtida com sucesso
[info] Verificação de pesquisa NPS concluída
[info] Modal do Survicate será exibido
```

#### Logs de Erro

```
[error] Erro ao buscar pesquisa NPS: Network error
[info] Nenhuma pesquisa NPS disponível (erro tratado)
[warn] UserId não disponível para verificação de NPS
```

#### Métricas no Datadog

- `nps_survey_check` - Cada verificação
- `nps_survey_shown` - Modal exibido
- `nps_survey_completed` - Pesquisa completada
- `nps_survey_error` - Erros na API

### Suporte

Para dúvidas ou problemas:

1. ✅ Verifique este guia primeiro
2. ✅ Consulte os logs do `LoggerService` no Datadog
3. ✅ Verifique o Painel do Survicate
4. ✅ Entre em contato com a equipe de desenvolvimento

---

## 10. Referências

### 📚 Documentação do Projeto

- [Arquitetura do Projeto](./ARQUITETURA.md) - Clean Architecture e estrutura
- [Design Patterns](./DESING_PATTERNS.md) - Command e Result Pattern
- [DRY Principle](./DRY_PRINCIPLE.md) - Don't Repeat Yourself
- [KISS Principle](./KISS_PRINCIPLE.md) - Keep It Simple
- [Testes](./TESTES.md) - Guia de testes unitários

### 🔗 Links Externos

- [Documentação Oficial Survicate](https://developers.survicate.com/mobile-sdk/flutter/)
- [Survicate SDK no pub.dev](https://pub.dev/packages/survicate_sdk)
- [Painel Survicate](https://panel.survicate.com/)
- [Result Dart Package](https://pub.dev/packages/result_dart)
- [Railway Oriented Programming](https://fsharpforfunandprofit.com/rop/)

### 📝 API Routes

```dart
// lib/api/routes/nps_routes.dart
class NpsRoutes {
  static String getCurrentNpsSurvey(int userId) =>
    '/api/nps/current/$userId';

  static String markSurveyAsViewed(int surveyId) =>
    '/api/nps/viewed/$surveyId';

  static String markSurveyAsAnswered(int surveyId) =>
    '/api/nps/answered/$surveyId';
}
```

---

## ✅ Checklist de Implementação

Use este checklist ao implementar NPS em uma nova tela:

- [ ] Importar `NpsSurveyService`
- [ ] Importar `LoggerService` e `LoggerMetadata`
- [ ] Adicionar `addPostFrameCallback` no `initState`
- [ ] Criar método `_checkNpsSurvey()`
- [ ] Obter `userId` do usuário logado
- [ ] Chamar `NpsSurveyService.instance.checkAndShowSurvey()`
- [ ] Adicionar try-catch para falha silenciosa
- [ ] Adicionar logs estruturados
- [ ] Testar com API retornando pesquisa
- [ ] Testar com API retornando null
- [ ] Testar com erro na API
- [ ] Verificar logs no Datadog
- [ ] Confirmar que modal aparece quando `shouldShowSurvey == true`

---

## 📊 Changelog

### v2.0.0 (2025-10-29)

- 📝 Documentação consolidada (3 docs → 1 doc)
- ✨ Índice completo e navegável
- 📚 Seções reorganizadas para melhor legibilidade
- ✅ Exemplos práticos em todas as seções

### v1.0.0 (2025-10-24)

- ✨ Implementação inicial do sistema NPS
- 🏗️ Arquitetura em camadas (Service → Repository → API)
- 📝 Result Pattern para tratamento de erros
- ✅ Testes unitários completos
- 📊 Integração com Datadog

---

**💡 Resumo**: O `NpsSurveyService.checkAndShowSurvey(userId)` faz **tudo** automaticamente. Você só precisa chamar em 1 linha e ele cuida do resto!

**✨ Desenvolvido com ❤️ pela equipe Caveo**
