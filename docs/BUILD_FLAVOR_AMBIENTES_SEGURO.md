# Build Seguro por Flavor no Flutter (Android)# Build Seguro por Flavor no Flutter (Android)

## Estrutura de Flavors

No arquivo `android/app/build.gradle`:
```gradle
android {
  flavorDimensions "env"
  productFlavors {
    local {
      dimension "env"
      versionNameSuffix "-local"
    }
    develop {
      dimension "env"
      versionNameSuffix "-develop"
    }
    sandbox {
      dimension "env"
      versionNameSuffix "-sandbox"
    }
    staging {
      dimension "env"
      versionNameSuffix "-staging"
    }
    production {
      dimension "env"
    }
  }
}
```

## Configuração de Ambiente

Os arquivos de ambiente ficam em `lib/env/`:
- `local.json`
- `develop.json`
- `sandbox.json`
- `staging.json`
- `production.json`

Exemplo de arquivo:
```json
{
  "ENV": "local",
  "BASE_URL": "http://localhost:3000",
  "API_KEY": "LOCAL_xxxxxxxxxxxxxxxxxxxxx"
}
```

## Inicialização Segura no Flutter

No início do `main.dart`:
```dart
import 'config/config_provider.dart';
...
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ConfigProvider.init();
  ...
}
```

## Comandos de Build e Execução

Para rodar cada flavor, utilize:

- **Local:**
  ```sh
  flutter run --flavor local -t lib/main.dart --dart-define-from-file=lib/env/local.json
  ```
- **Develop:**
  ```sh
  flutter run --flavor develop -t lib/main.dart --dart-define-from-file=lib/env/develop.json
  ```
- **Sandbox:**
  ```sh
  flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=lib/env/sandbox.json
  ```
- **Staging:**
  ```sh
  flutter run --flavor staging -t lib/main.dart --dart-define-from-file=lib/env/staging.json
  ```
- **Production:**
  ```sh
  flutter run --flavor production -t lib/main.dart --dart-define-from-file=lib/env/production.json
  ```

Esses comandos usam o parâmetro `--dart-define-from-file` para passar variáveis do JSON de ambiente.

## Boas Práticas
- Nunca commit API keys reais ou arquivos de ambiente de produção.
- Use o script `precommit-guard.sh` para evitar vazamento de segredos.
- Centralize o acesso às variáveis via `AppConfig` e `ConfigProvider`.

## Referências
- [Documentação oficial Flutter flavors](https://docs.flutter.dev/deployment/flavors)
- [Dart define](https://docs.flutter.dev/deployment/dart-define)

---
Dúvidas ou sugestões? Adapte este guia conforme o padrão do seu time.

