# Guia de Uso do Datadog no Caveo Flutter

Este documento explica como utilizar o monitoramento Datadog na aplicação Caveo Flutter, incluindo inicialização automática e uso de extensões para facilitar logs e rastreamento.

## Inicialização automática

A inicialização do Datadog é feita no `main.dart`:

```dart
import 'config/config_provider.dart';
import 'core/datadog/datadog_config.dart';
import 'core/datadog/datadog_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ConfigProvider.init();
  await DatadogManager.instance.initialize(
    DatadogConfig.fromAppConfig(ConfigProvider.instance),
  );
  // ... restante do setup
  runApp(const AppModule());
}
```

## Extension para logs e rastreamento

Para facilitar o uso do Datadog, utilize as extensions criadas para `BuildContext` e `Object`:

```dart
extension DatadogContextExtension on BuildContext {
  void logDatadogInfo(String message, {Map<String, Object?>? attributes}) {
    DatadogManager.instance.logInfo(message, attributes: attributes);
  }

  void logDatadogDebug(String message, {Map<String, Object?>? attributes}) {
    DatadogManager.instance.logDebug(message, attributes: attributes);
  }
}

extension DatadogObjectExtension on Object {
  void logDatadogError(String message, {Map<String, Object?>? attributes}) {
    DatadogManager.instance.logInfo('ERROR: $message', attributes: attributes);
  }
}
```

## Exemplos de uso

### Log de informação
```dart
context.logDatadogInfo('Usuário acessou tela de extrato');
```

### Log de debug
```dart
context.logDatadogDebug('Valor do formulário: $valor');
```

### Log de erro
```dart
someObject.logDatadogError('Falha ao carregar dados');
```

## Observador de navegação

O monitoramento de navegação é automático via `DatadogNavigatorObserver`:

```dart
MaterialApp(
  navigatorObservers: [DatadogNavigatorObserver()],
  // ...
)
```

## Recomendações
- Sempre inicialize o Datadog antes do `runApp`.
- Use as extensions para logar eventos importantes, erros e informações de navegação.
- Consulte o time de arquitetura para definir atributos customizados relevantes para o negócio.

---

**Dúvidas ou sugestões:**
Abra um PR ou consulte o time de arquitetura Caveo.
