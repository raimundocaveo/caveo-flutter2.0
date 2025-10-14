# Manual de Variáveis de Ambiente no Flutter (com Flavors/Schemes) – **Seguro por Padrão**
*Atualizado em 09/10/2025*

Este guia entrega um **padrão de especialista**: *flavors/schemes* + `--dart-define(-from-file)` + **config tipada** em Dart, com **guard-rails** (testes, hooks e CI) para impedir trocas acidentais de `BASE_URL`/`API_KEY`.

---

## 1) Visão Geral
- **Fonte de verdade**: `--dart-define` (ou `--dart-define-from-file`).
- **Config centralizada**: `lib/config/environment.dart` + `ConfigProvider`.
- **Ambientes**: `dev`, `stage`, `prod`.
- **Proteções**: 
  - validação no start do app,
  - testes de guarda por ambiente,
  - *pre-commit* que barra URLs/chaves hardcoded,
  - CI que reprova PRs se algo estiver incoerente.
- **Segredos reais** não vão no app: para `prod`, injete `env/prod.json` **apenas no CI** (Secret).

---

## 2) Estrutura sugerida
```
/env
  dev.json
  stage.json
  prod.sample.json   # (NÃO comitar prod.json real)
/lib/config
  environment.dart
  config_provider.dart
/test
  config_guard_test.dart
/scripts
  run_dev.sh
  run_stage.sh
  build_prod.sh
  precommit-guard.sh
/.github/workflows
  ci-env-guards.yml
```
> Você pode baixar um **starter zip** pronto com todos esses arquivos: veja os links no final.

---

## 3) Flavors/Schemes
### Android – `app/build.gradle`
```gradle
android {
  flavorDimensions "env"
  productFlavors {
    dev {
      dimension "env"
      applicationIdSuffix ".dev"
      versionNameSuffix "-dev"
    }
    stage {
      dimension "env"
      applicationIdSuffix ".stage"
      versionNameSuffix "-stage"
    }
    prod {
      dimension "env"
    }
  }
}
```
### iOS – Schemes e Configurations (Xcode)
1. Duplique o Scheme para `App Dev`, `App Stage`, `App Prod`.
2. Crie Build Configurations (ex.: `Debug-Dev`, `Debug-Stage`, `Release-Prod`) e associe por Scheme.
3. Ajuste os Bundle IDs: `com.example.app.dev`, `com.example.app.stage`, `com.example.app`.
4. **Não** coloque URL/chaves em `Info.plist`. Tudo vem via `--dart-define`.

---

## 4) Arquivos de ambiente (`env/*.json`)
**`env/dev.json`**
```json
{
  "ENV": "dev",
  "BASE_URL": "https://api.dev.example.com",
  "API_KEY": "DEV_xxxxxxxxxxxxxxxxxxxxx"
}
```

**`env/stage.json`**
```json
{
  "ENV": "stage",
  "BASE_URL": "https://api.stage.example.com",
  "API_KEY": "STAGE_xxxxxxxxxxxxxxxxxxx"
}
```

**`env/prod.sample.json`** (commitável; o real é secreto no CI)
```json
{
  "ENV": "prod",
  "BASE_URL": "https://api.example.com",
  "API_KEY": "PROD_xxxxxxxxxxxxxxxxxxxx"
}
```

---

## 5) Config tipada e validações
**`lib/config/environment.dart`**
```dart
enum Environment { dev, stage, prod }

class AppConfig {
  final Environment env;
  final Uri baseUrl;
  final String apiKey;

  const AppConfig({
    required this.env,
    required this.baseUrl,
    required this.apiKey,
  });

  void validate() {
    if (!["dev","stage","prod"].contains(env.name)) {
      throw StateError("Env inválido: ${env.name}");
    }
    if (!baseUrl.hasScheme || !baseUrl.hasAuthority) {
      throw StateError("BASE_URL inválida: $baseUrl");
    }
    if (apiKey.isEmpty || apiKey.length < 20) {
      throw StateError("API_KEY suspeita (vazia/curta).");
    }
  }

  static AppConfig fromDartDefine() {
    const envStr = String.fromEnvironment("ENV", defaultValue: "dev");
    const base = String.fromEnvironment("BASE_URL", defaultValue: "");
    const key  = String.fromEnvironment("API_KEY",   defaultValue: "");

    final env = Environment.values.firstWhere(
      (e) => e.name == envStr,
      orElse: () => Environment.dev,
    );

    final config = AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      apiKey: key,
    );
    config.validate();
    return config;
  }
}

```

**`lib/config/config_provider.dart`**
```dart
import 'environment.dart';

class ConfigProvider {
  static late final AppConfig _instance;
  static AppConfig get I => _instance;

  static void init() {
    _instance = AppConfig.fromDartDefine();
  }
}

```

**Uso no `main.dart`:**
```dart
import 'config/config_provider.dart';

void main() {
  ConfigProvider.init();
  // A partir daqui use ConfigProvider.I
  runApp(const App());
}
```

> As validações quebram cedo se algo vier errado (URL inválida, API_KEY vazia/curta, etc.).

---

## 6) Execução por ambiente
Scripts prontos:
```bash
# Local
scripts/run_local.sh

# Develop
scripts/run_develop.sh

# Sandbox
scripts/run_sandbox.sh

# Staging
scripts/run_staging.sh

# Production (apenas em CI com env/production.json)
scripts/build_production.sh
```

Se preferir inline:
```bash
flutter run --flavor local -t lib/main.dart --dart-define-from-file=env/local.json
flutter run --flavor develop -t lib/main.dart --dart-define-from-file=env/develop.json
flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=env/sandbox.json
flutter run --flavor staging -t lib/main.dart --dart-define-from-file=env/staging.json
flutter build apk --flavor production -t lib/main.dart --dart-define-from-file=env/production.json
```

---

## 7) Testes de guarda por ambiente
**`test/config_guard_test.dart`**
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:your_app/config/environment.dart';
import 'package:your_app/config/config_provider.dart';

void main() {
  test('BASE_URL bate com o padrão do ENV', () {
    ConfigProvider.init();
    final cfg = ConfigProvider.I;

    final expectedHostByEnv = {
      Environment.dev: 'api.dev.example.com',
      Environment.stage: 'api.stage.example.com',
      Environment.prod: 'api.example.com',
    };

    expect(cfg.baseUrl.host, expectedHostByEnv[cfg.env]);
  });

  test('API_KEY possui prefixo coerente por ENV', () {
    ConfigProvider.init();
    final cfg = ConfigProvider.I;

    final prefixByEnv = {
      Environment.dev: 'DEV_',
      Environment.stage: 'STAGE_',
      Environment.prod: 'PROD_',
    };

    expect(cfg.apiKey.startsWith(prefixByEnv[cfg.env]!), isTrue);
  });
}

```
Rode no CI (e local, se quiser) passando o arquivo do ambiente:
```bash
flutter test --dart-define-from-file=env/dev.json
flutter test --dart-define-from-file=env/stage.json
flutter test --dart-define-from-file=env/prod.json  # apenas no CI
```

---

## 8) Pre-commit que bloqueia erros comuns
**`scripts/precommit-guard.sh`**
```bash
#!/usr/bin/env bash
# Bloqueia URLs hardcoded e chaves em lib/ (exceto arquivos de config)
set -euo pipefail
echo "[pre-commit] Rodando guardas de ambiente..."

# 1) Proíbe URLs http(s) hardcoded em lib/ fora de config
violations=$(grep -RInE "https?://[^\"']+" lib/ | grep -v "lib/config/environment.dart" || true)
if [[ -n "$violations" ]]; then
  echo "❌ URLs hardcoded detectadas fora de lib/config/environment.dart:"
  echo "$violations"
  echo "Dica: use dart-define e AppConfig."
  exit 1
fi

# 2) Proíbe API_KEY hardcoded
violations_key=$(grep -RInE "API_KEY\s*[:=]" lib/ | grep -v "lib/config" || true)
if [[ -n "$violations_key" ]]; then
  echo "❌ API_KEY hardcoded detectada:"
  echo "$violations_key"
  exit 1
fi

echo "✅ Guardas de ambiente OK."

```
Ative no repositório:
```bash
chmod +x scripts/precommit-guard.sh
ln -sf ../../scripts/precommit-guard.sh .git/hooks/pre-commit
```

---

## 9) CI (GitHub Actions) que reprova PRs
**`.github/workflows/ci-env-guards.yml`**
```yaml
name: CI - Env Guards

on:
  push:
  pull_request:

jobs:
  test-envs:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        envfile: [dev.json, stage.json, prod.json]
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: 'stable'
      - name: Setup env files
        run: |
          mkdir -p env
          # Para prod, use secret do CI; aqui criamos um placeholder para rodar testes
          if [[ "${{ matrix.envfile }}" == "prod.json" ]]; then
            echo '${{ secrets.PROD_ENV_JSON }}' > env/prod.json
          else
            cp env/${{ matrix.envfile }} env/${{ matrix.envfile }}
          fi
      - run: flutter pub get
      - name: Run tests with env
        run: flutter test --dart-define-from-file=env/${{ matrix.envfile }}

```
> Armazene `PROD_ENV_JSON` como **Secret** (conteúdo do `env/prod.json`). Assim o arquivo real **não é commitado**.

---

## 10) Políticas recomendadas
- **Nunca** ler `.env` em produção; use apenas `--dart-define(-from-file)`.
- **Proíba `ENV=prod` em `flutter run`**; execute `prod` só no CI/CD.
- **Mapeie hosts e prefixos por ambiente** nos testes (como acima).
- **Não espalhe strings de URL/chave**; sempre leia de `ConfigProvider.I`.
- **Revisão de PRs**: busque por `http(s)://` em `lib/` (o pre-commit já ajuda).

---

## 11) Dúvidas rápidas
- **Isso esconde segredos?** Não. Protege contra erro humano e centraliza config. Segredos sensíveis devem ficar no **server** (proxy) ou **CI Secrets**.
- **E se eu precisar de valores em tempo de execução?** Exponha via sua API (ex.: *feature flags*), não hardcode no app.

---

## 12) Starter Pack
- Baixe o zip com templates prontos (arquivos acima).
- Ajuste `package`/paths (`your_app` → seu pacote).
- Crie o secret `PROD_ENV_JSON` no GitHub (ou variável equivalente no seu CI).
