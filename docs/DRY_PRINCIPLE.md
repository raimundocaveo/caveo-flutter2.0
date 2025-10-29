# 🔁 Princípio DRY - Don't Repeat Yourself

**"Não se repita"** - Cada pedaço de conhecimento deve ter uma representação única, não ambígua e autoritativa dentro de um sistema.

---

## 📚 Índice

1. [O que é DRY?](#o-que-é-dry)
2. [Exemplos Ruins](#-exemplos-ruins)
3. [Exemplos Bons](#-exemplos-bons)
4. [Outros Exemplos](#-outros-exemplos-de-dry)
5. [Quando Aplicar](#-quando-aplicar-dry)
6. [Checklist](#-checklist-dry)

---

## 🎯 O que é DRY?

### Princípio Central

> Duplicação de código = duplicação de bugs + duplicação de manutenção

**DRY** significa que cada pedaço de lógica deve existir em **um único lugar** no sistema. Quando você precisa fazer uma mudança, deve alterar apenas um local.

---

## ❌ Exemplos RUINS

### Exemplo 1: Tratamento de Erro Repetido

**Antes da Refatoração (SurvicateService original)**

```dart
class SurvicateService {
  static void initialize() {
    if (_isInitialized) return;

    // ❌ Bloco try-catch repetido 12 vezes!
    try {
      SurvicateSdk.initializeSdk();
      _isInitialized = true;
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  static void enterScreen(String screenName) {
    if (screenName.isEmpty) return;

    // ❌ Mesmo padrão repetido
    try {
      SurvicateSdk.enterScreen(screenName);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  static void leaveScreen(String screenName) {
    if (screenName.isEmpty) return;

    // ❌ Mesmo padrão repetido novamente
    try {
      SurvicateSdk.leaveScreen(screenName);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  // ❌ Mais 9 métodos com o MESMO padrão try-catch...
}
```

**Problemas:**

- 🔴 12 blocos try-catch idênticos
- 🔴 Se precisar melhorar o logging, precisa alterar 12 lugares
- 🔴 Se precisar adicionar analytics, precisa alterar 12 lugares
- 🔴 Alto risco de inconsistências
- 🔴 Manutenção cara e propensa a erros

---

### Exemplo 2: Validação Repetida

```dart
class UserForm {
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email é obrigatório';
    }
    if (!value.contains('@')) {
      return 'Email inválido';
    }
    return null;
  }

  String? validateEmailOnSignup(String? value) {
    // ❌ Duplicação!
    if (value == null || value.isEmpty) {
      return 'Email é obrigatório';
    }
    if (!value.contains('@')) {
      return 'Email inválido';
    }
    return null;
  }

  String? validateEmailOnLogin(String? value) {
    // ❌ Duplicação de novo!
    if (value == null || value.isEmpty) {
      return 'Email é obrigatório';
    }
    if (!value.contains('@')) {
      return 'Email inválido';
    }
    return null;
  }
}
```

**Problemas:**

- 🔴 Mesma lógica em 3 lugares
- 🔴 Se mudar regex do email, precisa mudar 3 vezes
- 🔴 Risco de esquecer um dos lugares

---

### Exemplo 3: Configuração Repetida

```dart
// ❌ Em múltiplos arquivos
final client1 = Dio(BaseOptions(
  baseUrl: 'https://api.caveo.com.br',
  connectTimeout: Duration(seconds: 30),
  receiveTimeout: Duration(seconds: 30),
  headers: {'Content-Type': 'application/json'},
));

final client2 = Dio(BaseOptions(
  baseUrl: 'https://api.caveo.com.br',
  connectTimeout: Duration(seconds: 30),
  receiveTimeout: Duration(seconds: 30),
  headers: {'Content-Type': 'application/json'},
));

final client3 = Dio(BaseOptions(
  baseUrl: 'https://api.caveo.com.br',
  connectTimeout: Duration(seconds: 30),
  receiveTimeout: Duration(seconds: 30),
  headers: {'Content-Type': 'application/json'},
));
```

**Problemas:**

- 🔴 Configuração duplicada em múltiplos arquivos
- 🔴 Mudar timeout requer editar vários lugares
- 🔴 Difícil manter consistência

---

## ✅ Exemplos BONS

### Exemplo 1: Tratamento de Erro Centralizado

**Depois da Refatoração (SurvicateService refatorado)**

```dart
class SurvicateService {
  static void initialize() {
    if (_isInitialized) return;

    // ✅ Usa método centralizado
    _executeSafely(
      operation: () => SurvicateSdk.initializeSdk(),
      onSuccess: () => _isInitialized = true,
      operationName: 'initialize',
    );
  }

  static void enterScreen(String screenName) {
    if (screenName.isEmpty) return;

    // ✅ Mesma função reutilizável
    _executeSafely(
      operation: () => SurvicateSdk.enterScreen(screenName),
      operationName: 'enterScreen',
    );
  }

  static void leaveScreen(String screenName) {
    if (screenName.isEmpty) return;

    // ✅ Consistente e fácil de manter
    _executeSafely(
      operation: () => SurvicateSdk.leaveScreen(screenName),
      operationName: 'leaveScreen',
    );
  }

  /// ✅ ÚNICO lugar com tratamento de erro
  /// Aplica DRY centralizando a lógica
  static void _executeSafely({
    required void Function() operation,
    void Function()? onSuccess,
    required String operationName,
  }) {
    try {
      operation();
      onSuccess?.call();
    } on Exception catch (error) {
      // ✅ Logging centralizado - fácil de melhorar
      LoggerService.error(
        'Erro no Survicate [$operationName]: $error',
        error: error,
      );
    } on Error catch (error) {
      LoggerService.error(
        'Erro crítico no Survicate [$operationName]: $error',
        error: error,
      );
    }
  }
}
```

**Benefícios:**

- ✅ Apenas 1 lugar para tratamento de erro
- ✅ Melhorias afetam todos os métodos automaticamente
- ✅ Consistência garantida
- ✅ Fácil adicionar analytics, tracing, etc.
- ✅ Código limpo e manutenível

---

### Exemplo 2: Validação Centralizada

```dart
class Validators {
  /// ✅ Validador único e reutilizável
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email é obrigatório';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Email inválido';
    }

    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.isEmpty) {
      return 'CPF é obrigatório';
    }

    // Validação de CPF
    final cpfClean = value.replaceAll(RegExp(r'[^\d]'), '');
    if (cpfClean.length != 11) {
      return 'CPF inválido';
    }

    return null;
  }

  static String? cnpj(String? value) {
    // Validação de CNPJ centralizada
  }
}

// ✅ Uso simples e consistente em todo o app
TextFormField(
  validator: Validators.email,
)

TextFormField(
  validator: Validators.cpf,
)
```

**Benefícios:**

- ✅ Um único lugar para cada validação
- ✅ Reutilizável em todo o app
- ✅ Fácil de testar
- ✅ Fácil de atualizar

---

### Exemplo 3: Configuração Centralizada

```dart
// ✅ Factory centralizado
class DioFactory {
  static Dio create() {
    return Dio(BaseOptions(
      baseUrl: ConfigProvider.instance.baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ))..interceptors.addAll([
      LoggingInterceptor(),
      AuthInterceptor(),
      RetryInterceptor(),
    ]);
  }
}

// ✅ Uso consistente em todo o projeto
final client = DioFactory.create();
```

**Benefícios:**

- ✅ Configuração em um único lugar
- ✅ Todos os clientes Dio compartilham mesma config
- ✅ Fácil adicionar interceptors globalmente
- ✅ Mudanças se propagam automaticamente

---

## 📊 Outros Exemplos de DRY

### Exemplo 4: Formatação de Dados

❌ **RUIM - Formatação repetida**

```dart
// Em múltiplos lugares do app
final formatted1 = '\$${value.toStringAsFixed(2)}';
final formatted2 = 'R\$ ${value.toStringAsFixed(2)}';
final formatted3 = 'R\$${value.toStringAsFixed(2)}';
```

✅ **BOM - Formatação centralizada**

```dart
class CurrencyFormatter {
  static String format(double value) {
    return 'R\$ ${value.toStringAsFixed(2)}';
  }
}

// Uso
final formatted = CurrencyFormatter.format(value);
```

---

### Exemplo 5: Constantes Mágicas

❌ **RUIM - Valores hardcoded repetidos**

```dart
if (user.age >= 18) { ... }
if (person.age >= 18) { ... }
if (customer.age >= 18) { ... }
```

✅ **BOM - Constante nomeada**

```dart
class AgeConstants {
  static const int legalAge = 18;
}

if (user.age >= AgeConstants.legalAge) { ... }
if (person.age >= AgeConstants.legalAge) { ... }
```

---

## 🎯 Quando Aplicar DRY

### ✅ Aplique DRY quando:

#### 1. Mesma lógica repetida 3+ vezes

```dart
// Regra prática: Se você vê o mesmo padrão em 3 lugares, extraia!
```

#### 2. Código idêntico com pequenas variações

```dart
// Use parâmetros para as variações
void _executeSafely({required String operationName}) { ... }
```

#### 3. Regras de negócio duplicadas

```dart
// Centralize em services ou use cases
class TaxCalculationService {
  double calculate(Invoice invoice) { ... }
}
```

#### 4. Validações repetidas

```dart
// Crie classes Validators
class Validators {
  static String? email(String? value) { ... }
}
```

#### 5. Formatações repetidas

```dart
// Crie classes Formatters
class DateFormatter {
  static String format(DateTime date) { ... }
}
```

---

### ❌ Não aplique DRY quando:

#### 1. Código apenas parecer similar

```dart
// Lógicas diferentes que coincidem = OK manter separado
validateUserAge() vs validateProductPrice()
// Ambos validam números, mas são conceitos diferentes
```

#### 2. Acoplamento seria pior que duplicação

```dart
// Se unificar criar dependência complexa = mantenha separado
// Exemplo: User.toJson() vs Invoice.toJson()
// São similares mas pertencem a domínios diferentes
```

#### 3. Domínios diferentes

```dart
// Cada domínio pode ter sua própria implementação
class User {
  Map<String, dynamic> toJson() { ... }
}

class Invoice {
  Map<String, dynamic> toJson() { ... }
}
// É OK ter lógica similar mas em contextos diferentes
```

#### 4. Mudanças futuras podem divergir

```dart
// Se você acha que as implementações vão divergir,
// mantenha separadas mesmo que sejam iguais agora
```

---

## ✅ Checklist DRY

Use este checklist antes de fazer commit:

- [ ] **Há código duplicado 3+ vezes?**

  - Se sim: Extraia para função/classe

- [ ] **Mesma lógica em lugares diferentes?**

  - Se sim: Centralize em service/util

- [ ] **Validações repetidas?**

  - Se sim: Crie classe Validators

- [ ] **Configurações duplicadas?**

  - Se sim: Crie Factory ou Config centralizado

- [ ] **Try-catch patterns repetidos?**

  - Se sim: Crie wrapper function

- [ ] **Constantes mágicas repetidas?**

  - Se sim: Defina constantes nomeadas

- [ ] **Formatações repetidas?**
  - Se sim: Crie classe Formatter

---

## 🎓 Pergunta de Auto-Revisão

### "Se eu precisar mudar esta lógica, quantos lugares terei que editar?"

- **Resposta = 1**: ✅ Excelente! DRY aplicado
- **Resposta = 2**: ⚠️ Aceitável, mas considere refatorar
- **Resposta ≥ 3**: 🔴 Viola DRY - Refatore AGORA!

---

## 📚 Referências

- [The Pragmatic Programmer - DRY Principle](https://pragprog.com/titles/tpp20/the-pragmatic-programmer-20th-anniversary-edition/)
- [Clean Code - Robert Martin](https://www.amazon.com/Clean-Code-Handbook-Software-Craftsmanship/dp/0132350882)
- [Martin Fowler - Code Smell: Duplicated Code](https://refactoring.guru/smells/duplicate-code)

---

## 🔗 Ver Também

- [KISS Principle](KISS_PRINCIPLE.md) - Mantenha simples
- [Design Patterns](DESING_PATTERNS.md) - Padrões de projeto
- [Clean Architecture](ARQUITETURA.md) - Arquitetura limpa

---

**💡 Lembre-se**: DRY não é apenas sobre não duplicar código, é sobre não duplicar **conhecimento** e **intenção**.
