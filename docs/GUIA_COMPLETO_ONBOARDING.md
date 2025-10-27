# 📚 Guia Completo de Onboarding - Caveo Flutter

## 🎯 Visão Geral do Projeto

O **Caveo** é um aplicativo fintech focado em **profissionais da saúde autônomos e MEIs**, oferecendo:

- 💳 **Gestão Financeira**: Controle de faturamento, tributos e finanças
- 📄 **Emissão de NFSe**: Notas fiscais ilimitadas
- 🏦 **Banking Digital**: Conta bancária, PIX, transferências, pagamento de tributos
- 📊 **Relatórios**: Fechamento mensal, relatórios de receitas e despesas
- 📅 **Gestão de Plantões**: Organização de serviços médicos
- 👥 **Gestão de Pagadores**: Cadastro de pacientes e empresas

---

## 🏗️ Arquitetura do Projeto

### 1. **Padrão Arquitetural: Clean Architecture + MVVM**

O projeto segue uma arquitetura em camadas com separação clara de responsabilidades:

```
lib/
├── features/          # Funcionalidades do app (por feature)
│   ├── auth/          # Autenticação
│   │   ├── data/      # Repositórios, APIs, DTOs
│   │   ├── domain/    # Entities, UseCases, Interfaces
│   │   ├── ui/        # Telas e Widgets
│   │   ├── view_models/  # ViewModels (lógica apresentação)
│   │   └── services/  # Serviços específicos da feature
│   ├── banking/       # Funcionalidades bancárias
│   ├── invoice/       # Emissão de notas fiscais
│   ├── home/          # Tela principal
│   ├── v2/            # Nova arquitetura de onboarding
│   └── ...
├── shared/            # Código compartilhado
│   ├── services/      # Serviços globais
│   ├── components/    # Componentes reutilizáveis
│   ├── models/        # Modelos globais
│   └── utils/         # Utilitários
├── design-system/     # Design System (tokens, componentes)
├── core/              # Núcleo (validators, entities base)
├── config/            # Configurações de ambiente
└── support/           # Suporte (extensions, utils)
```

### 2. **Camadas de uma Feature**

Cada feature segue este padrão:

```dart
features/
  auth/
    ├── data/              # Camada de Dados
    │   ├── repositories/  # Implementações de repositórios
    │   ├── models/        # DTOs (Data Transfer Objects)
    │   └── datasources/   # Fontes de dados (API, Cache, etc)
    │
    ├── domain/            # Camada de Domínio
    │   ├── entities/      # Entidades de negócio
    │   ├── repositories/  # Interfaces de repositórios
    │   └── usecases/      # Casos de uso (regras de negócio)
    │
    ├── ui/                # Camada de Apresentação
    │   ├── screens/       # Telas
    │   └── widgets/       # Widgets específicos
    │
    ├── view_models/       # ViewModels (MVVM)
    ├── providers/         # Providers (DI)
    └── services/          # Serviços específicos
```

---

## ⚙️ Gerenciamento de Estado

### **Provider + ChangeNotifier**

O projeto usa **Provider** como gerenciador de estado principal:

```dart
// ViewModel com ChangeNotifier
class LoginViewModel extends ChangeNotifier {
  String email = '';
  String password = '';
  bool isLoading = false;

  void setEmail(String value) {
    email = value;
    notifyListeners();  // Atualiza a UI
  }

  Future<void> login() async {
    isLoading = true;
    notifyListeners();

    // Lógica de login...

    isLoading = false;
    notifyListeners();
  }
}

// Na UI - usando Provider
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: Consumer<LoginViewModel>(
        builder: (context, vm, _) {
          return Column(
            children: [
              TextField(onChanged: vm.setEmail),
              ElevatedButton(
                onPressed: vm.isLoading ? null : vm.login,
                child: Text('Login'),
              ),
            ],
          );
        },
      ),
    );
  }
}
```

### **Result Pattern (result_dart)**

Para tratamento de erros e resultados:

```dart
AsyncResult<User> login() async {
  try {
    final user = await repository.login();
    return Success(user);
  } catch (e) {
    return Failure(Exception('Erro ao fazer login'));
  }
}

// Uso
final result = await login();
if (result.isSuccess()) {
  final user = result.getOrNull();
  // Sucesso
} else {
  final error = result.exceptionOrNull();
  // Erro
}
```

### **Command Pattern (result_command)**

Para encapsular ações assíncronas:

```dart
class MyViewModel extends ChangeNotifier {
  late final ResultCommand loadCommand;

  MyViewModel() {
    loadCommand = ResultCommand(() => _loadData());
  }

  Future<Result<Data>> _loadData() async {
    // Lógica de carregamento
  }
}
```

---

## 🔐 Regras de Negócio Principais

### 1. **Autenticação**

- **Dual Auth**: O app suporta 2 sistemas de autenticação:
  - **Legacy** (antigo)
  - **AWS Cognito** (novo - via feature flag)
- **Feature Flag**: `useCognitoAuth` no Firebase Remote Config
- **Token Management**: JWT com refresh token automático
- **Sessions**: Gerenciadas por `SessionManager`

### 2. **Onboarding (Cadastro)**

O projeto tem **2 versões** de onboarding:

#### **V1 (Legacy)** - `lib/features/onboarding/`

- Fluxo antigo de cadastro
- Ainda em uso para usuários antigos

#### **V2 (Novo)** - `lib/features/v2/onboarding/`

- Arquitetura mais limpa
- Separação Pessoa Física e Pessoa Jurídica
- KYC (Know Your Customer) com QiTech
- Validação de documentos
- Reconhecimento facial

### 3. **Banking**

- **Conta Digital**: Integração com LetsBank
- **PIX**: Registro de chaves, transferências
- **Tributos**: Pagamento de DAS, ISS, etc
- **Simulador de Tributos**: Cálculo de impostos

### 4. **Notas Fiscais**

- **Emissão Ilimitada**: NFSe para serviços prestados
- **Gerenciamento**: Lista, detalhes, cancelamento
- **PDF**: Geração e envio por email
- **Integração**: Com prefeituras via API

### 5. **Faturamento**

- **Serviços**: Cadastro de atendimentos/plantões
- **Clientes**: Gestão de pacientes e empresas
- **Relatórios**: Receitas mensais, anuais
- **Fechamento Mensal**: Consolidação de faturamento

---

## 🎨 Design System

O projeto possui um Design System próprio:

```dart
// Tokens
Tokens.colors.primary.s500
Tokens.typography.heading01Bold
Tokens.spacing.s16

// Componentes
ButtonWidget()
TextInputWidget()
AlertWidget()
```

**Localização**: `lib/design-system/`

---

## 🌍 Ambientes (Flavors)

O projeto possui **5 ambientes**:

1. **local** - Desenvolvimento local
2. **develop** - Desenvolvimento remoto
3. **sandbox** - Testes internos
4. **staging** - Homologação
5. **production** - Produção

**Configuração**: `lib/env/*.json` + `lib/config/environment.dart`

---

## 📦 Principais Dependências

### **Networking**

- `dio` - Cliente HTTP
- Interceptors customizados para tokens

### **State Management**

- `provider` - Gerenciamento de estado
- `result_dart` - Result pattern
- `result_command` - Command pattern

### **Firebase**

- `firebase_core`, `firebase_analytics`
- `firebase_crashlytics` - Crash reporting
- `firebase_messaging` - Push notifications
- `firebase_remote_config` - Feature flags

### **Monitoramento**

- `datadog_flutter_plugin` - APM e logs
- `mixpanel_flutter` - Analytics

### **UI**

- `flutter_svg` - SVGs
- `lottie` - Animações
- `cached_network_image` - Cache de imagens
- `skeletonizer` - Loading states

### **Utilitários**

- `flutter_secure_storage` - Armazenamento seguro
- `intl` - Internacionalização
- `mask_text_input_formatter` - Máscaras de input
- `lucid_validation` - Validações

### **Banking/Fintech**

- `flutter_kyc_qitech` - KYC
- `local_auth` - Biometria

### **Feedback**

- `survicate_sdk` - Pesquisas de usuário

---

## ⚠️ Riscos e Pontos de Atenção

### 🔴 **CRÍTICOS**

1. **Código Legacy vs Novo**

   - ⚠️ O projeto tem **duas arquiteturas coexistindo**:
     - Features antigas: arquitetura menos estruturada
     - Features novas (v2/): arquitetura limpa
   - **Risco**: Confusão sobre qual padrão seguir
   - **Mitigação**: Sempre consulte código em `v2/` para novos desenvolvimentos

2. **Dual Authentication**

   - ⚠️ Dois sistemas de auth (Legacy + Cognito) via feature flag
   - **Risco**: Bugs relacionados a feature flag incorreta
   - **Mitigação**: Sempre testar ambos os fluxos

3. **Tokens e Segurança**

   - ⚠️ Nunca logar tokens ou dados sensíveis (ver `RESTRICOES_IA.md`)
   - **Risco**: Vazamento de dados
   - **Mitigação**: Code review obrigatório

4. **Java 17 Obrigatório**

   - ⚠️ Android builds **REQUEREM Java 17**
   - **Risco**: Build failures com outras versões
   - **Mitigação**: Verificar `JAVA_HOME` antes de buildar

5. **Flavors e Environments**
   - ⚠️ 5 ambientes diferentes com configs distintas
   - **Risco**: Usar ambiente errado em produção
   - **Mitigação**: Scripts de deploy automáticos

### 🟡 **MODERADOS**

6. **Provider Overuse**

   - ⚠️ 376 usos de Provider/Consumer/ChangeNotifier
   - **Risco**: Performance issues com rebuilds desnecessários
   - **Mitigação**: Usar `Selector` e `Consumer` com sabedoria

7. **Feature Flags**

   - ⚠️ Dependência de Firebase Remote Config
   - **Risco**: Mudanças de comportamento sem deploy
   - **Mitigação**: Monitorar Crashlytics após mudanças de flags

8. **Banking Integration**

   - ⚠️ Integração com sistema bancário (LetsBank)
   - **Risco**: Falhas em produção afetam dinheiro real
   - **Mitigação**: Testes extensivos em sandbox

9. **KYC e Documentos**

   - ⚠️ Validação de documentos via QiTech
   - **Risco**: Falhas no cadastro de usuários
   - **Mitigação**: Fluxos alternativos e suporte manual

10. **Versionamento Flutter**
    - ⚠️ Recomendado usar **PURO** (não FVM)
    - ⚠️ Versão atual: **3.16.9**
    - **Risco**: Incompatibilidades com versões mais novas
    - **Mitigação**: Testes de regressão completos antes de atualizar

### 🟢 **BAIXOS**

11. **Dependências Desatualizadas**

    - ⚠️ Algumas deps podem estar desatualizadas
    - **Risco**: Vulnerabilidades de segurança
    - **Mitigação**: Auditoria trimestral de dependências

12. **Documentação Incompleta**
    - ⚠️ Nem todas as features têm documentação
    - **Risco**: Curva de aprendizagem mais longa
    - **Mitigação**: Este guia + pair programming

---

## 📚 Plano de Estudos (Step-by-Step)

### **Semana 1: Setup e Fundamentos**

#### Dia 1-2: Ambiente

- [ ] Instalar PURO (não FVM!)
- [ ] Clonar repositório
- [ ] Configurar Java 17
- [ ] Configurar Xcode (se macOS)
- [ ] Ler `docs/ONBOARDING.md`
- [ ] Rodar app em flavor `local`
- [ ] Explorar `.vscode/launch.json`

#### Dia 3-4: Arquitetura

- [ ] Ler `docs/ARQUITETURA.md`
- [ ] Ler `docs/DESING_PATTERNS.md`
- [ ] Estudar estrutura `lib/features/`
- [ ] Analisar feature `auth/`:
  - Ver `data/repositories/`
  - Ver `domain/`
  - Ver `ui/`
  - Ver `view_models/`
- [ ] Entender fluxo de login

#### Dia 5: Provider e Estado

- [ ] Revisar Provider na [documentação oficial](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)
- [ ] Analisar `LoginViewModel`
- [ ] Estudar uso de `ChangeNotifier`
- [ ] Praticar: criar um contador simples com Provider

### **Semana 2: Features Core**

#### Dia 6-7: Autenticação

- [ ] Estudar `lib/features/auth/`
- [ ] Entender dual auth (Legacy vs Cognito)
- [ ] Ver `auth_provider_cognito.dart`
- [ ] Ver `auth_provider_legacy.dart`
- [ ] Entender `SessionManager`
- [ ] Testar login em sandbox

#### Dia 8-9: Onboarding

- [ ] Comparar `features/onboarding/` (v1) vs `features/v2/onboarding/` (v2)
- [ ] Estudar fluxo de cadastro v2
- [ ] Ver integração com QiTech (KYC)
- [ ] Testar cadastro de pessoa física
- [ ] Testar cadastro de pessoa jurídica

#### Dia 10: Banking

- [ ] Estudar `lib/features/banking/`
- [ ] Ver transferências PIX
- [ ] Ver pagamento de tributos
- [ ] Entender simulador de tributos

### **Semana 3: Features Secundárias**

#### Dia 11-12: Notas Fiscais

- [ ] Estudar `lib/features/invoice/`
- [ ] Ver fluxo de emissão de NFSe
- [ ] Entender integração com prefeituras
- [ ] Ver geração de PDF

#### Dia 13-14: Serviços e Faturamento

- [ ] Estudar `lib/features/services/`
- [ ] Ver cadastro de atendimentos
- [ ] Estudar `lib/features/monthly_report/`
- [ ] Ver fechamento mensal

#### Dia 15: Home e Navegação

- [ ] Estudar `lib/features/home/`
- [ ] Ver componentes principais
- [ ] Entender `mobile_router.dart`
- [ ] Mapear fluxo completo do app

### **Semana 4: Aprofundamento**

#### Dia 16-17: Design System

- [ ] Estudar `lib/design-system/`
- [ ] Ver `tokens.dart`
- [ ] Estudar componentes:
  - `ButtonWidget`
  - `TextInputWidget`
  - `AlertWidget`
- [ ] Criar uma tela de exemplo usando o DS

#### Dia 18: Networking e APIs

- [ ] Estudar `lib/api/`
- [ ] Ver interceptors (especialmente `token_interceptor.dart`)
- [ ] Entender `api_provider.dart`
- [ ] Ver tratamento de erros

#### Dia 19: Monitoramento

- [ ] Ler `docs/DATADOG_MONITORING.md`
- [ ] Estudar `LoggerService`
- [ ] Ver uso de Datadog
- [ ] Entender Crashlytics
- [ ] Ver Mixpanel integration

#### Dia 20: Testes

- [ ] Ler `docs/TESTES.md`
- [ ] Estudar `test/` directory
- [ ] Ver exemplos de unit tests
- [ ] Rodar testes: `flutter test`
- [ ] Criar um teste simples

### **Semana 5-6: Prática e Contribuição**

#### Semana 5: Bug Fixes

- [ ] Pegar issues pequenas (good first issue)
- [ ] Fazer pair programming com time
- [ ] Contribuir com fixes menores
- [ ] Fazer code review de PRs

#### Semana 6: Feature Development

- [ ] Implementar uma feature pequena completa:
  - Data layer
  - Domain layer
  - UI layer
  - ViewModel
  - Testes
- [ ] Seguir padrões do projeto
- [ ] Documentar mudanças

---

## 📖 Checklist de Conhecimento

Após o onboarding, você deve saber:

### **Arquitetura**

- [ ] Explicar Clean Architecture no projeto
- [ ] Diferenciar camadas data/domain/ui
- [ ] Saber quando usar ViewModel vs Controller
- [ ] Entender fluxo completo de uma feature

### **Estado**

- [ ] Usar Provider corretamente
- [ ] Saber quando usar Consumer vs Selector
- [ ] Evitar rebuilds desnecessários
- [ ] Usar Result pattern

### **Features Core**

- [ ] Entender fluxo de autenticação
- [ ] Saber como funciona dual auth
- [ ] Explicar onboarding v1 vs v2
- [ ] Entender banking integration

### **Boas Práticas**

- [ ] Seguir padrões de código
- [ ] Escrever testes
- [ ] Usar Design System
- [ ] Documentar código
- [ ] Nunca logar dados sensíveis

### **Deploy**

- [ ] Saber usar flavors
- [ ] Rodar builds Android/iOS
- [ ] Entender CI/CD
- [ ] Conhecer processo de deploy

---

## 🔗 Links Úteis

### **Documentação Interna**

- [Índice de Docs](./INDEX.md)
- [Arquitetura](./ARQUITETURA.md)
- [Onboarding](./ONBOARDING.md)
- [Design Patterns](./DESING_PATTERNS.md)
- [Testes](./TESTES.md)
- [Datadog](./DATADOG_MONITORING.md)
- [Survicate](./SURVICATE.md)
- [Restrições IA](./RESTRICOES_IA.md)

### **Acessos**

- [Firebase Console](https://console.firebase.google.com/u/0/project/caveo-app-notification/)
- [Crashlytics](https://console.firebase.google.com/u/0/project/caveo-app-notification/crashlytics/)
- [Mixpanel](https://mixpanel.com/project/2728437/)
- [Postman](https://web.postman.co/workspace/)

### **Recursos Externos**

- [Flutter Docs](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Result Dart](https://pub.dev/packages/result_dart)

---

## 💡 Dicas de Produtividade

1. **Use VS Code com extensões Flutter**
2. **Configure snippets para boilerplate**
3. **Use Flutter DevTools** para debug
4. **Mantenha Hot Reload ativo**
5. **Teste em dispositivos reais** quando possível
6. **Use breakpoints** para entender fluxos
7. **Leia o código existente** antes de criar novo
8. **Faça pair programming** nas primeiras semanas
9. **Pergunte** quando tiver dúvidas
10. **Documente** suas descobertas

---

## 🤝 Suporte

- **Dúvidas técnicas**: Abra issue no GitHub
- **Pair programming**: Agende com tech lead
- **Code review**: Solicite revisão antes de merge
- **Reuniões**: Participar de daily/weekly meetings

---

**Boa jornada no projeto Caveo! 🚀**

> Este documento é vivo e deve ser atualizado conforme o projeto evolui.
