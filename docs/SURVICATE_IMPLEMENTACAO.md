# 📊 Implementação do Survicate no App Caveo

## 📋 Índice

1. [Visão Geral](#visão-geral)
2. [Arquitetura](#arquitetura)
3. [Componentes Principais](#componentes-principais)
4. [Fluxo de Funcionamento](#fluxo-de-funcionamento)
5. [Rastreamento de Telas (RouteObserver)](#rastreamento-de-telas-routeobserver)
6. [Eventos Implementados](#eventos-implementados)
7. [Integração com Backend](#integração-com-backend)
8. [Boas Práticas](#boas-práticas)
9. [Troubleshooting](#troubleshooting)

---

## 🎯 Visão Geral

O **Survicate** é uma plataforma de pesquisas NPS/CSAT integrada ao app Caveo para coletar feedback dos usuários em momentos estratégicos da jornada. A implementação permite:

- ✅ Exibir pesquisas NPS/CSAT baseadas em eventos específicos
- ✅ Rastrear automaticamente a navegação do usuário entre telas
- ✅ Identificar usuários para personalização de pesquisas
- ✅ Controlar quando e onde as pesquisas aparecem
- ✅ Integração com backend para gerenciamento centralizado

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                    Flutter App (Caveo)                      │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │         SurvicateService (Wrapper Nativo)            │  │
│  │  - initialize()                                      │  │
│  │  - setUserTrait()                                    │  │
│  │  - invokeEvent()                                     │  │
│  │  - enterScreen()                                     │  │
│  └──────────────────────────────────────────────────────┘  │
│                          ▲                                  │
│                          │                                  │
│  ┌──────────────────────┴───────────────────────────────┐  │
│  │      SurvicateRouteObserver (Automático)            │  │
│  │  - Rastreia navegação                               │  │
│  │  - Registra telas automaticamente                   │  │
│  └──────────────────────────────────────────────────────┘  │
│                          ▲                                  │
│                          │                                  │
│  ┌──────────────────────┴───────────────────────────────┐  │
│  │      NpsSurvicateService (Lógica de Negócio)        │  │
│  │  - Busca pesquisas pendentes no backend            │  │
│  │  - Dispara eventos do Survicate                     │  │
│  │  - Marca pesquisas como visualizadas                │  │
│  └──────────────────────────────────────────────────────┘  │
│                          ▲                                  │
│                          │                                  │
│  ┌──────────────────────┴───────────────────────────────┐  │
│  │         Telas do App (ViewControllers)              │  │
│  │  - HomeViewController                               │  │
│  │  - InvoiceScreen                                    │  │
│  │  - PayTaxesViewController                           │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ▲
                          │
                          ▼
┌─────────────────────────────────────────────────────────────┐
│              Survicate SDK (iOS/Android)                    │
│  - Exibe modais de pesquisa                                 │
│  - Gerencia interação do usuário                            │
│  - Envia respostas para o Survicate Cloud                   │
└─────────────────────────────────────────────────────────────┘
                          ▲
                          │
                          ▼
┌─────────────────────────────────────────────────────────────┐
│              Backend Caveo (Painel Admin API)               │
│  - Retorna pesquisas pendentes (NPS)                        │
│  - Define qual evento disparar                              │
│  - Controla quando exibir pesquisas                         │
└─────────────────────────────────────────────────────────────┘
```

---

## 🧩 Componentes Principais

### 1. **SurvicateService** (`lib/shared/services/survicate/survicate_service.dart`)

Wrapper de baixo nível para o SDK nativo do Survicate.

**Responsabilidades:**

- Inicializar o SDK com a Workspace Key
- Identificar usuários com traits (userId, email, etc)
- Disparar eventos customizados
- Registrar entrada em telas manualmente

**Métodos principais:**

```dart
// Inicializa o SDK (chamado no main.dart)
static Future<void> initialize({required String workspaceKey})

// Identifica o usuário
static void setUserTrait(UserTrait trait)

// Dispara um evento customizado
static void invokeEvent(String eventName)

// Registra entrada em uma tela manualmente
static void enterScreen(String screenName)
```

**Quando usar:**

- Use `invokeEvent()` para disparar pesquisas em ações específicas
- Use `enterScreen()` para forçar o nome correto de uma tela (quando o RouteObserver não consegue identificar)
- Use `setUserTrait()` para identificar o usuário antes de mostrar pesquisas

---

### 2. **SurvicateRouteObserver** (`lib/shared/services/survicate/survicate_route_observer.dart`)

Observer que monitora a navegação do app automaticamente.

**Responsabilidades:**

- Detectar quando o usuário entra em uma nova tela
- Extrair o nome da tela (rota)
- Notificar o Survicate SDK sobre mudanças de tela

**Por que é importante:**

- O Survicate precisa saber em qual tela o usuário está para exibir pesquisas contextuais
- Permite configurar no painel do Survicate: "mostrar pesquisa X apenas na tela Y"
- Rastreamento automático = menos código manual

**Como funciona:**

1. É registrado no `MaterialApp` como `navigatorObservers`
2. Toda vez que uma rota é empilhada (`push`) ou desempilhada (`pop`), o observer é notificado
3. Extrai o nome da tela da rota atual
4. Chama `SurvicateService.enterScreen(screenName)`

**Limitações:**

- Rotas sem `settings.name` podem gerar nomes genéricos (ex: `MaterialPageRoute<dynamic>`)
- **Solução:** Registrar o nome da tela manualmente no `initState` com `SurvicateService.enterScreen('NomeDaTela')`

**Exemplo de registro manual:**

```dart
@override
void initState() {
  super.initState();

  // Garante que o Survicate registre o nome correto
  SurvicateService.enterScreen('HomeScreen');

  // ... resto do código
}
```

---

### 3. **NpsSurvicateService** (`lib/shared/services/survicate/nps_survicate_service.dart`)

Camada de lógica de negócio que integra o Survicate com o backend do Caveo.

**Responsabilidades:**

- Buscar pesquisas NPS pendentes no backend
- Verificar se deve exibir uma pesquisa
- Disparar o evento correto no Survicate
- Marcar pesquisas como visualizadas/respondidas

**Métodos principais:**

```dart
// Inicializa o serviço (chamado no AppModule)
static Future<void> initialize({
  required NpsSurveyRepository repository,
  required int? userId,
})

// Verifica e exibe pesquisa pendente
Future<void> checkAndShowSurvey({int? userId})

// Marca pesquisa como visualizada
Future<void> markAsViewed()

// Marca pesquisa como respondida
Future<void> markAsAnswered()
```

**Fluxo típico:**

1. `checkAndShowSurvey()` busca pesquisas pendentes no backend
2. Backend retorna: `{ "id": 123, "event": "csatVisualizarModalFinalOnboarding", "shouldShowSurvey": true }`
3. Serviço dispara: `SurvicateService.invokeEvent('csatVisualizarModalFinalOnboarding')`
4. Survicate SDK exibe o modal configurado no painel
5. Usuário interage com a pesquisa
6. Serviço marca como visualizada: `markAsViewed()`

---

### 4. **NpsSurveyRepository** (`lib/shared/repositories/nps_survicate_repository_impl.dart`)

Repositório que faz a comunicação HTTP com o backend.

**Endpoints:**

```dart
// GET /api/nps/current/{userId}
AsyncResult<NpsSurvicateModel?> getCurrentNpsSurvey(int userId)

// PATCH /api/nps/{surveyId} + body: {"hasViewed": true}
AsyncResult<Unit> markAsViewed(int surveyId)

// PATCH /api/nps/{surveyId} + body: {"hasAnswered": true}
AsyncResult<Unit> markAsAnswered(int surveyId)
```

**Modelo de dados (NpsSurvicateModel):**

```dart
class NpsSurvicateModel {
  final int? id;                    // ID da pesquisa no backend
  final String? event;              // Nome do evento Survicate
  final bool shouldShowSurvey;      // Se deve exibir a pesquisa
  final bool hasViewed;             // Se o usuário já visualizou
  final bool hasAnswered;           // Se o usuário já respondeu
}
```

---

## 🔄 Fluxo de Funcionamento

### Cenário 1: Pesquisa na Home (Automática via Backend)

```
1. Usuário abre o app
   └─> HomeViewController.initState()

2. HomeViewController registra a tela
   └─> SurvicateService.enterScreen('HomeScreen')

3. HomeViewController carrega dados do usuário
   └─> widget.viewModel.loadInitialContent()

4. Após carregar, verifica pesquisa NPS
   └─> _checkAndShowNpsSurvey()

5. Obtém dados NPS do UserProfile (já vem do backend)
   └─> userProfile.nps (contém: id, event, shouldShowSurvey)

6. Se shouldShowSurvey == true:
   ├─> Identifica usuário: SurvicateService.setUserTrait(userId)
   ├─> Dispara evento: SurvicateService.invokeEvent(npsData.event!)
   ├─> Track Mixpanel: eventAnalytics.trackEvent(npsData.event!)
   └─> Marca como visualizada: repository.markAsViewed(npsData.id!)

7. Survicate SDK exibe modal na Home
   └─> Usuário responde ou fecha

8. Backend é notificado que pesquisa foi visualizada
```

---

### Cenário 2: Pesquisa após Emissão de Nota Fiscal (Evento Manual)

```
1. Usuário emite nota fiscal
   └─> InvoiceReviewScreen (tela de revisão)

2. Clica em "Concluir"
   └─> handleEmissionSuccess()

3. Nota é emitida com sucesso
   ├─> Atualiza lista de notas
   └─> Navega para InvoiceDetailScreen

4. Quando volta para InvoiceScreen (lista)
   └─> InvoiceScreen.initState()

5. InvoiceScreen registra a tela
   └─> SurvicateService.enterScreen('InvoiceScreen')

6. InvoiceScreen identifica o usuário
   └─> SurvicateService.setUserTrait(userId)

7. No retorno da navegação, dispara evento
   └─> SurvicateService.invokeEvent('caveoNotasFiscaisClicarConcluirEmissaoNotaFiscal')

8. Survicate SDK exibe modal na tela de lista de notas
   └─> Usuário responde ou fecha
```

---

### Cenário 3: Pesquisa após Pagamento de Tributo (Evento Manual)

```
1. Usuário está em PayTaxesScreen (revisão de pagamentos)
   └─> PayTaxesViewController.initState()

2. Controller registra a tela
   └─> SurvicateService.enterScreen('PayTaxesScreen')

3. Usuário confirma pagamento
   └─> widget.viewModel.confirmPayment()

4. Pagamento é processado com sucesso
   └─> widget.viewModel.onPaymentsSuccessful()

5. Modal de sucesso é exibido
   └─> showDefaultBottomSheet(
         title: 'Pagamentos efetuados com sucesso',
         isDismissible: false, // Força usuário a clicar em "Fechar"
       )

6. Usuário clica em "Fechar"
   ├─> Navigator.pop() // Fecha o modal de sucesso
   └─> onTapCancelButton()

7. Após fechar o modal, dispara evento
   └─> SurvicateService.invokeEvent('csatVisualizarModalPagamento1oTributoSaldoConta')

8. Survicate SDK exibe modal na PayTaxesScreen
   └─> Usuário responde ou fecha

9. Usuário permanece na PayTaxesScreen após responder
```

---

## 🛤️ Rastreamento de Telas (RouteObserver)

### Por que usar RouteObserver?

O Survicate precisa saber **em qual tela o usuário está** para:

1. Exibir pesquisas contextuais (ex: "mostrar pesquisa X apenas na tela Y")
2. Rastrear a jornada do usuário
3. Configurar lógica de exibição no painel do Survicate

### Como o RouteObserver funciona internamente?

```dart
class SurvicateRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);

    // Quando uma nova rota é empilhada (push)
    final screenName = _getScreenName(route);
    if (screenName != null) {
      SurvicateService.enterScreen(screenName); // ✅ Notifica Survicate
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);

    // Quando uma rota é desempilhada (pop)
    final screenName = _getScreenName(previousRoute);
    if (screenName != null) {
      SurvicateService.enterScreen(screenName); // ✅ Notifica Survicate
    }
  }

  String? _getScreenName(Route<dynamic>? route) {
    if (route == null) return null;

    // Tenta pegar nome da rota (ex: '/home', '/invoice')
    final routeName = route.settings.name;
    if (routeName != null && routeName.isNotEmpty && routeName != '/') {
      return _formatScreenName(routeName); // Ex: '/home' -> 'HomeScreen'
    }

    // Fallback: tenta extrair do RouteSettings
    if (route is PageRoute) {
      final routeString = route.toString();
      final settingsMatch = RegExp(r'RouteSettings\("([^"]+)"').firstMatch(routeString);
      if (settingsMatch != null) {
        final extractedName = settingsMatch.group(1);
        if (extractedName != null && extractedName.isNotEmpty) {
          return _formatScreenName(extractedName);
        }
      }
    }

    // Último fallback: usa nome da classe da rota
    return route.runtimeType.toString(); // Ex: 'MaterialPageRoute<dynamic>'
  }
}
```

### Limitações do RouteObserver

❌ **Problema:** Rotas sem `settings.name` geram nomes genéricos

```dart
// ❌ Ruim: Não define nome da rota
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => HomeScreen()),
);
// Resultado no Survicate: 'MaterialPageRoute<dynamic>' ou 'Screen'
```

```dart
// ✅ Melhor: Define nome da rota
Navigator.pushNamed(context, '/home');
// Resultado no Survicate: 'HomeScreen'
```

```dart
// ✅ Ainda melhor: Registra manualmente no initState
@override
void initState() {
  super.initState();
  SurvicateService.enterScreen('HomeScreen'); // ✅ Nome garantido
}
```

### Por que registrar manualmente em algumas telas?

Algumas telas têm comportamentos especiais de navegação ou não usam rotas nomeadas. Para garantir que o Survicate sempre registre o nome correto, adicionamos chamadas manuais:

**Telas com registro manual:**

- `HomeScreen` → `HomeViewController.initState()`
- `InvoiceScreen` → `InvoiceScreen.initState()`
- `PayTaxesScreen` → `PayTaxesViewController.initState()`

---

## 🎯 Eventos Implementados

### 1. **Home - Onboarding Completo**

**Evento:** `csatVisualizarModalFinalOnboarding`  
**Origem:** Backend (NPS API)  
**Disparo:** Automático após carregar Home  
**Tela:** `HomeScreen`

```dart
// HomeViewController
Future<void> _checkAndShowNpsSurvey() async {
  final npsData = userProfile.nps;

  if (npsData?.shouldShowSurvey == true) {
    SurvicateService.invokeEvent(npsData.event!); // Ex: 'csatVisualizarModalFinalOnboarding'
    await repository.markAsViewed(npsData.id!);
  }
}
```

**Configuração Survicate:**

- **Screen:** `HomeScreen`
- **Event:** `csatVisualizarModalFinalOnboarding`
- **Trigger:** Após primeiro onboarding completo

---

### 2. **Nota Fiscal - 6ª Emissão**

**Evento:** `caveoNotasFiscaisClicarConcluirEmissaoNotaFiscal`  
**Origem:** Manual (app)  
**Disparo:** Após emitir nota fiscal com sucesso  
**Tela:** `InvoiceScreen` (lista de notas)

```dart
// InvoiceReviewScreen.handleEmissionSuccess()
Navigator.of(context)
    .pushNamedAndRemoveUntil(
      AppRoutes.invoiceDetail,
      ModalRoute.withName(AppRoutes.invoice),
    )
    .then((_) {
      if (context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          SurvicateService.invokeEvent('caveoNotasFiscaisClicarConcluirEmissaoNotaFiscal');
        });
      }
    });
```

**Configuração Survicate:**

- **Screen:** `InvoiceScreen`
- **Event:** `caveoNotasFiscaisClicarConcluirEmissaoNotaFiscal`
- **Trigger:** Na 6ª emissão de nota fiscal

---

### 3. **Pagamento de Tributo - 1º Pagamento**

**Evento:** `csatVisualizarModalPagamento1oTributoSaldoConta`  
**Origem:** Manual (app)  
**Disparo:** Após pagar tributo com sucesso (ao clicar em "Fechar" no modal)  
**Tela:** `PayTaxesScreen`

```dart
// PayTaxesViewController
widget.viewModel.onPaymentsSuccessful = () {
  showDefaultBottomSheet(
    context: context,
    title: 'Pagamentos efetuados com sucessos',
    isDismissible: false, // ✅ Força usuário a clicar em "Fechar"
    onTapCancelButton: () {
      Navigator.of(context).pop();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        SurvicateService.invokeEvent('csatVisualizarModalPagamento1oTributoSaldoConta');
      });
    },
  );
};
```

**Configuração Survicate:**

- **Screen:** `PayTaxesScreen`
- **Event:** `csatVisualizarModalPagamento1oTributoSaldoConta`
- **Trigger:** No 1º pagamento bem-sucedido

---

## 🔌 Integração com Backend

### Endpoint: `GET /api/nps/current/{userId}`

**Resposta:**

```json
{
  "id": 123,
  "event": "csatVisualizarModalFinalOnboarding",
  "shouldShowSurvey": true,
  "hasViewed": false,
  "hasAnswered": false
}
```

**Campos:**

- `id`: ID da pesquisa no banco de dados
- `event`: Nome do evento Survicate (deve ser **exatamente igual** ao configurado no painel)
- `shouldShowSurvey`: Se deve exibir a pesquisa (backend controla a lógica)
- `hasViewed`: Se o usuário já visualizou (evita mostrar de novo)
- `hasAnswered`: Se o usuário já respondeu

---

### Endpoint: `PATCH /api/nps/{surveyId}`

**Body para marcar como visualizada:**

```json
{
  "hasViewed": true
}
```

**Body para marcar como respondida:**

```json
{
  "hasAnswered": true
}
```

---

## 🎨 Boas Práticas

### 1. **Sempre identifique o usuário antes de disparar eventos**

```dart
// ✅ Bom
SurvicateService.setUserTrait(UserTrait.string('userId', userProfile.userId));
SurvicateService.invokeEvent('meuEvento');

// ❌ Ruim (usuário não identificado)
SurvicateService.invokeEvent('meuEvento');
```

### 2. **Registre manualmente telas críticas**

```dart
@override
void initState() {
  super.initState();

  // ✅ Garante nome correto no Survicate
  SurvicateService.enterScreen('MinhaTelaScreen');
}
```

### 3. **Use `WidgetsBinding.instance.addPostFrameCallback` após navegação**

```dart
// ✅ Bom (aguarda a tela renderizar)
Navigator.pop(context);
WidgetsBinding.instance.addPostFrameCallback((_) {
  SurvicateService.invokeEvent('meuEvento');
});

// ❌ Ruim (pode disparar antes da tela estar pronta)
Navigator.pop(context);
SurvicateService.invokeEvent('meuEvento');
```

### 4. **Não bloqueie a UX se o backend falhar**

```dart
// ✅ Bom (falha silenciosa)
final result = await repository.markAsViewed(npsData.id!);
result.fold(
  (success) => LoggerService.info('Marcado como visualizado'),
  (error) => LoggerService.warn('Falha ao marcar (não crítico)'),
);

// ❌ Ruim (pode quebrar a UX)
await repository.markAsViewed(npsData.id!); // Se falhar, pode crashar
```

### 5. **Use `isDismissible: false` para isolar ações críticas**

```dart
// ✅ Bom (evento só dispara ao clicar no botão)
showDefaultBottomSheet(
  isDismissible: false,
  onTapCancelButton: () {
    Navigator.pop(context);
    SurvicateService.invokeEvent('meuEvento');
  },
);

// ❌ Ruim (usuário pode fechar arrastando e o evento não dispara)
showDefaultBottomSheet(
  onTapCancelButton: () {
    Navigator.pop(context);
    SurvicateService.invokeEvent('meuEvento');
  },
);
```

### 6. **Track eventos no Mixpanel para análise paralela**

```dart
// ✅ Bom (rastreamento duplo)
SurvicateService.invokeEvent(npsData.event!);
await eventAnalytics.trackEvent(
  npsData.event!,
  parameters: {
    'survey_id': npsData.id,
    'user_id': userProfile.userId,
    'screen': 'home_screen',
  },
);
```

---

## 🐛 Troubleshooting

### Problema 1: Modal do Survicate não aparece

**Possíveis causas:**

1. ❌ Evento não configurado no painel do Survicate
2. ❌ Nome do evento no código diferente do painel
3. ❌ Usuário não identificado (`setUserTrait` não chamado)
4. ❌ Tela registrada com nome diferente do configurado no painel
5. ❌ Pesquisa já foi respondida/visualizada

**Solução:**

```dart
// 1. Verifique os logs
LoggerService.info('Survicate event fired', additionalData: {'event': eventName});

// 2. Identifique o usuário
SurvicateService.setUserTrait(UserTrait.string('userId', userId));

// 3. Registre a tela manualmente
SurvicateService.enterScreen('MinhaTelaScreen');

// 4. Dispare o evento
SurvicateService.invokeEvent('meuEventoExato');

// 5. Verifique no painel Survicate se o evento está configurado
```

---

### Problema 2: Modal aparece na tela errada

**Causa:** Tela registrada com nome incorreto

**Solução:**

```dart
@override
void initState() {
  super.initState();

  // ✅ Força o nome correto
  SurvicateService.enterScreen('NomeCorretoScreen');
}
```

---

### Problema 3: Modal aparece múltiplas vezes

**Causa:** Backend retorna `shouldShowSurvey: true` mesmo após visualizar

**Solução:**

```dart
// Certifique-se de marcar como visualizada
if (npsData.id != null) {
  await repository.markAsViewed(npsData.id!);
}
```

---

### Problema 4: Evento dispara antes da tela estar pronta

**Causa:** Evento disparado antes do `build` completar

**Solução:**

```dart
// ✅ Aguarda a tela renderizar
WidgetsBinding.instance.addPostFrameCallback((_) {
  SurvicateService.invokeEvent('meuEvento');
});
```

---

### Problema 5: Logs mostram nome genérico de tela

**Exemplo:** `[SURVICATE] Registrando tela: MaterialPageRoute<dynamic>`

**Solução:**

```dart
// Registre manualmente no initState
@override
void initState() {
  super.initState();
  SurvicateService.enterScreen('MinhaTelaScreen'); // ✅
}
```

---

## 📊 Logs e Debugging

### Logs disponíveis:

```dart
// HomeViewController
LoggerService.info('Verificando NPS na Home', additionalData: {
  'hasNpsData': npsData != null,
  'shouldShow': npsData?.shouldShowSurvey,
  'event': npsData?.event,
  'npsId': npsData?.id,
});

// SurvicateService
LoggerService.info('[SURVICATE] Disparando evento', additionalData: {
  'event': eventName,
  'timestamp': DateTime.now().toIso8601String(),
});

LoggerService.info('[SURVICATE] Registrando tela', additionalData: {
  'screen': screenName,
});
```

---

## 🔐 Segurança

### Identificação de Usuários

**Sempre use `UserTrait` para identificar usuários:**

```dart
// ✅ Seguro e rastreável
SurvicateService.setUserTrait(UserTrait.string('userId', userProfile.userId));
```

**Traits disponíveis:**

- `UserTrait.string('userId', value)` - ID do usuário
- `UserTrait.string('email', value)` - Email
- `UserTrait.string('name', value)` - Nome
- `UserTrait.number('account_age', value)` - Idade da conta (dias)

---

## 📈 Métricas e Analytics

### RUM Metrics (Datadog)

```dart
RUMMetricsService.trackFeatureUsage(
  feature: 'nps_survey',
  action: 'check_started',
  additionalData: {
    'screen': 'home_screen',
    'user_id': userProfile.userId,
  },
);
```

### Mixpanel

```dart
await eventAnalytics.trackEvent(
  npsData.event!,
  parameters: {
    'survey_id': npsData.id,
    'user_id': userProfile.userId,
    'screen': 'home_screen',
  },
);
```

---

## 🎓 Resumo

✅ **SurvicateService**: Wrapper para SDK nativo  
✅ **SurvicateRouteObserver**: Rastreamento automático de navegação  
✅ **NpsSurvicateService**: Lógica de negócio + integração com backend  
✅ **Registro manual de telas**: Para garantir nomes corretos  
✅ **Identificação de usuários**: Essencial para personalização  
✅ **Eventos isolados**: Use `isDismissible: false` para controlar quando disparar  
✅ **Integração com Mixpanel**: Para análise paralela de dados

---

**Documentação criada em:** 04/11/2025  
**Versão:** 1.0  
**Autor:** Equipe Caveo
