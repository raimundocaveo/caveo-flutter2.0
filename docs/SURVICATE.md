# Survicate SDK - Guia de Uso 📊

Este documento descreve como usar o Survicate SDK no app Caveo para coletar feedback dos usuários.

## 📋 Índice

- [Visão Geral](#visão-geral)
- [Configuração](#configuração)
- [Uso Básico](#uso-básico)
- [Exemplos Práticos](#exemplos-práticos)
- [API Completa](#api-completa)
- [Boas Práticas](#boas-práticas)
- [Testes](#testes)
- [Troubleshooting](#troubleshooting)

---

## Visão Geral

O Survicate SDK permite coletar feedback de usuários através de surveys configuradas no painel do Survicate. O SDK já está configurado e pronto para uso através do `SurvicateService`.

### ✨ Principais Recursos

- 🎯 Disparo de eventos customizados
- 👤 Rastreamento de características do usuário
- 📱 Rastreamento de navegação entre telas
- 🌍 Suporte a múltiplos idiomas
- 📊 Event listeners para surveys

---

## Configuração

### Pré-requisitos

O SDK já está configurado nos arquivos nativos:

- ✅ `pubspec.yaml` - Dependência adicionada
- ✅ `AndroidManifest.xml` - Workspace key configurada
- ✅ `android/build.gradle` - Maven repository adicionado
- ✅ `Info.plist` - Workspace key configurada (iOS)

### Inicialização

Inicialize o SDK **uma única vez** no início da aplicação:

```dart
import 'package:caveo/shared/services/survicate/survicate_service.dart';

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    SurvicateService.initialize();
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ...
    );
  }
}
```

---

## Uso Básico

### 1. Disparar Eventos

Use eventos para acionar surveys em momentos específicos:

```dart
// Evento simples
SurvicateService.invokeEvent('purchase_completed');

// Evento com propriedades
SurvicateService.invokeEventWithProperties(
  'purchase_completed',
  {
    'product': 'Premium Plan',
    'price': '99.90',
    'currency': 'BRL',
  },
);
```

### 2. Definir Características do Usuário

```dart
import 'package:survicate_sdk/user_trait.dart';

// Trait individual
SurvicateService.setUserTrait(
  UserTrait('email', 'usuario@example.com'),
);

// Múltiplas traits de uma vez (mais eficiente)
SurvicateService.setUserTraits([
  UserTrait('email', 'usuario@example.com'),
  UserTrait('name', 'João Silva'),
  UserTrait('isPremium', true),
  UserTrait('age', 25),
]);
```

### 3. Rastrear Navegação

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

## Exemplos Práticos

### Exemplo 1: Após Compra Bem-Sucedida

```dart
Future<void> completePurchase() async {
  try {
    // Processar compra
    await processPayment();
    
    // Disparar evento de compra
    SurvicateService.invokeEventWithProperties(
      'purchase_completed',
      {
        'product_id': product.id,
        'product_name': product.name,
        'price': product.price.toString(),
        'payment_method': 'credit_card',
      },
    );
    
    // Atualizar trait do usuário
    SurvicateService.setUserTrait(
      UserTrait('isPremium', true),
    );
  } catch (e) {
    // Handle error
  }
}
```

### Exemplo 2: Login do Usuário

```dart
Future<void> onLoginSuccess(User user) async {
  // Definir traits do usuário após login
  SurvicateService.setUserTraits([
    UserTrait('user_id', user.id),
    UserTrait('email', user.email),
    UserTrait('name', user.name),
    UserTrait('account_type', user.accountType),
    UserTrait('created_at', user.createdAt),
  ]);
  
  // Definir locale
  SurvicateService.setLocale('pt-BR');
  
  // Disparar evento de login
  SurvicateService.invokeEvent('user_logged_in');
}
```

### Exemplo 3: Logout do Usuário

```dart
Future<void> logout() async {
  // Limpar dados do Survicate
  SurvicateService.reset();
  
  // Resto do código de logout
  await authService.logout();
  Navigator.pushReplacementNamed(context, '/login');
}
```

### Exemplo 4: Event Listeners

```dart
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  late SurvicateEventListener _survicateListener;

  @override
  void initState() {
    super.initState();
    
    _survicateListener = SurvicateService.addEventListeners(
      onSurveyDisplayed: (event) {
        print('Survey exibida: ${event.surveyId}');
        // Pode disparar analytics aqui
      },
      onQuestionAnswered: (event) {
        print('Questão ${event.questionId} respondida');
      },
      onSurveyClosed: (event) {
        print('Survey ${event.surveyId} fechada');
      },
      onSurveyCompleted: (event) {
        print('Survey ${event.surveyId} completada!');
        // Pode dar um reward ao usuário aqui
      },
    );
  }

  @override
  void dispose() {
    SurvicateService.removeEventListener(_survicateListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### Exemplo 5: Integração com Provider

```dart
class SurvicateProvider extends ChangeNotifier {
  void trackUserAction(String action, Map<String, String>? properties) {
    if (properties != null) {
      SurvicateService.invokeEventWithProperties(action, properties);
    } else {
      SurvicateService.invokeEvent(action);
    }
  }

  void updateUserProfile(User user) {
    SurvicateService.setUserTraits([
      UserTrait('user_id', user.id),
      UserTrait('email', user.email),
      UserTrait('name', user.name),
      UserTrait('plan', user.plan),
    ]);
  }
}

// Uso
final survicate = Provider.of<SurvicateProvider>(context, listen: false);
survicate.trackUserAction('button_clicked', {'button': 'upgrade'});
```

---

## API Completa

### Métodos Principais

| Método | Descrição | Exemplo |
|--------|-----------|---------|
| `initialize()` | Inicializa o SDK | `SurvicateService.initialize()` |
| `invokeEvent(String)` | Dispara um evento | `SurvicateService.invokeEvent('purchase')` |
| `invokeEventWithProperties(String, Map)` | Dispara evento com dados | `SurvicateService.invokeEventWithProperties('purchase', {'price': '99'})` |
| `enterScreen(String)` | Entra em uma tela | `SurvicateService.enterScreen('Home')` |
| `leaveScreen(String)` | Sai de uma tela | `SurvicateService.leaveScreen('Home')` |
| `setUserTrait(UserTrait)` | Define uma trait | `SurvicateService.setUserTrait(UserTrait('email', 'user@...'))` |
| `setUserTraits(List<UserTrait>)` | Define múltiplas traits | `SurvicateService.setUserTraits([...])` |
| `setLocale(String)` | Define o idioma | `SurvicateService.setLocale('pt-BR')` |
| `reset()` | Limpa todos os dados | `SurvicateService.reset()` |
| `addEventListeners(...)` | Adiciona listeners | `SurvicateService.addEventListeners(onSurveyDisplayed: ...)` |
| `removeEventListener(...)` | Remove listener | `SurvicateService.removeEventListener(listener)` |

### Tipos de UserTrait

O `UserTrait` aceita os seguintes tipos de valores:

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

---

## Boas Práticas

### ✅ DO (Faça)

1. **Inicialize apenas uma vez** no início da app
   ```dart
   SurvicateService.initialize();
   ```

2. **Use traits significativas** para segmentação
   ```dart
   SurvicateService.setUserTrait(UserTrait('plan_type', 'premium'));
   ```

3. **Rastreie navegação importante**
   ```dart
   SurvicateService.enterScreen('CheckoutScreen');
   ```

4. **Limpe dados no logout**
   ```dart
   SurvicateService.reset();
   ```

5. **Use nomes de eventos descritivos**
   ```dart
   SurvicateService.invokeEvent('checkout_completed');
   ```

### ❌ DON'T (Não Faça)

1. **Não inicialize múltiplas vezes**
   ```dart
   // ❌ Ruim
   SurvicateService.initialize();
   SurvicateService.initialize(); // Desnecessário
   ```

2. **Não envie informações sensíveis**
   ```dart
   // ❌ Ruim - não envie senhas ou dados bancários
   SurvicateService.setUserTrait(UserTrait('password', '12345'));
   ```

3. **Não rastreie todas as telas**
   ```dart
   // ❌ Ruim - rastreie apenas telas relevantes
   SurvicateService.enterScreen('LoadingScreen');
   ```

4. **Não crie eventos genéricos demais**
   ```dart
   // ❌ Ruim
   SurvicateService.invokeEvent('button');
   
   // ✅ Bom
   SurvicateService.invokeEvent('checkout_button_clicked');
   ```

---

## Testes

### Executar Testes

```bash
# Executar todos os testes do Survicate
flutter test lib/shared/services/survicate/survicate_service_test.dart

# Executar com coverage
flutter test --coverage lib/shared/services/survicate/survicate_service_test.dart
```

### Estrutura dos Testes

Os testes estão organizados em:

- ✅ Testes de inicialização
- ✅ Testes de eventos
- ✅ Testes de user traits
- ✅ Testes de navegação
- ✅ Testes de listeners
- ✅ Testes de edge cases

---

## Troubleshooting

### Problema: Survey não aparece

**Possíveis causas:**

1. SDK não foi inicializado
2. Workspace key incorreta
3. Survey não está ativa no painel
4. Condições de disparo não foram atendidas

**Solução:**

```dart
// Verificar se está inicializado
if (!SurvicateService.isInitialized) {
  SurvicateService.initialize();
}

// Verificar logs
// Os logs do SurvicateService mostram todas as operações
```

### Problema: Eventos não estão sendo rastreados

**Solução:**

```dart
// Adicionar listener para debug
final listener = SurvicateService.addEventListeners(
  onSurveyDisplayed: (event) {
    print('✅ Survey exibida: ${event.surveyId}');
  },
);
```

### Problema: App crasha ao usar Survicate

**Solução:**

O `SurvicateService` tem tratamento de erros embutido. Todos os erros são logados mas não crasham o app. Verifique os logs:

```dart
// Todos os erros são logados via LoggerService
LoggerService.error('Erro ao inicializar Survicate', ...);
```

---

## Links Úteis

- 📚 [Documentação Oficial Survicate](https://developers.survicate.com/mobile-sdk/flutter/)
- 📦 [Survicate SDK no pub.dev](https://pub.dev/packages/survicate_sdk)
- 🏠 [Painel Survicate](https://panel.survicate.com/)

---

## Changelog

### v1.0.0 (2025-10-24)
- ✨ Implementação inicial do SurvicateService
- 📝 Documentação completa
- ✅ Testes unitários
- 🔧 Configuração Android e iOS

---

## Suporte

Para dúvidas ou problemas:

1. Verifique este guia primeiro
2. Consulte os logs do `LoggerService`
3. Entre em contato com a equipe de desenvolvimento

---

**Desenvolvido com ❤️ pela equipe Caveo**

