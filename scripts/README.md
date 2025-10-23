# Scripts de Deploy

Scripts automatizados de deploy para iOS e Android com versionamento semântico.

## Visão Geral

Estes scripts automatizam todo o processo de deploy incluindo:
- ✅ Incremento de versão semântica (patch/bugfix/feature)
- ✅ Gerenciamento automático de build number
- ✅ Clean, build e deploy
- ✅ Upload para TestFlight/Play Store
- ✅ Commit git das mudanças de versão

## Pré-requisitos

### Todos os Scripts
- Ferramentas de linha de comando do Xcode instaladas
- FVM (Flutter Version Management) instalado
- CocoaPods instalado
- Fastlane instalado e configurado
- Ruby e Bundler instalados
- Chave API válida do App Store Connect configurada
- Credenciais da API do Google Play Store configuradas (veja `android/fastlane/README.md`)

## Scripts

### 🚀 Deploy Unificado: `deploy.sh` (RECOMENDADO)

**NOVO!** Faça deploy para iOS e Android com um único comando. Roteia automaticamente os builds para os destinos corretos baseado no flavor.

**Uso:**
```bash
./scripts/deploy.sh [patch|bugfix|feature] [flavor]
```

**Argumentos:**
- `patch` ou `bugfix`: Incrementa a versão patch (ex: 3.4.1 → 3.4.2)
- `feature`: Incrementa a versão minor (ex: 3.4.1 → 3.5.0)
- `flavor`: Um de `local`, `develop`, `sandbox`, `staging`, `production`

**Destinos de Deploy por Flavor:**

| Flavor     | Destino iOS      | Destino Android        |
|------------|------------------|------------------------|
| local      | TestFlight       | Internal Track         |
| develop    | TestFlight       | Internal Track         |
| sandbox    | TestFlight       | Internal Track         |
| staging    | TestFlight       | Internal Track         |
| production | App Store        | Production Track       |

**Exemplos:**
```bash
# Deploy sandbox para TestFlight (iOS) + Internal Track (Android)
./scripts/deploy.sh patch sandbox

# Deploy production com nova feature para App Store + Production Track
./scripts/deploy.sh feature production

# Deploy staging com bugfix
./scripts/deploy.sh bugfix staging
```

**O que faz:**
1. Lê a versão atual do `pubspec.yaml`
2. Incrementa a versão de acordo com o tipo
3. Busca os últimos build numbers do TestFlight (iOS) e Play Store (Android)
4. Incrementa os build numbers em 1
5. Atualiza o `pubspec.yaml` com a nova versão
6. Executa `flutter clean && flutter pub get`
7. **Fase de Build Paralelo:**
   - **iOS:** Compila IPA em background (logs em `build_ios_[flavor].log`)
   - **Android:** Compila AAB em background via Fastlane (logs em `build_android_[flavor].log`)
   - Ambos os builds executam simultaneamente para economizar tempo
   - Aguarda ambos completarem com sucesso
8. **Fase de Upload Sequencial:**
   - Envia IPA do iOS para TestFlight ou App Store Connect
   - Envia AAB do Android para a track apropriada da Play Store
9. Opcionalmente faz commit do incremento de versão no git
10. Opcionalmente envia as mudanças para o remoto

**Benefícios:**
- ✅ Comando único para ambas as plataformas
- ✅ Seleção automática de track/destino
- ✅ Números de versão sincronizados entre plataformas
- ✅ **Builds paralelos economizam tempo significativo (até 50% mais rápido)**
- ✅ Logs de build capturados para debug
- ✅ Processo de deploy consistente
- ✅ Economia de tempo e menos propenso a erros

---

### Deploy iOS: `deploy_ios.sh`

Automatiza o deploy do app iOS para o TestFlight.

**Uso:**
```bash
./scripts/deploy_ios.sh [patch|bugfix|feature] [flavor]
```

**Argumentos:**
- `patch` ou `bugfix`: Incrementa a versão patch (ex: 3.4.1 → 3.4.2)
- `feature`: Incrementa a versão minor (ex: 3.4.1 → 3.5.0)
- `flavor`: Um de `local`, `develop`, `sandbox`, `staging`, `production`

**Exemplos:**
```bash
# Deploy ambiente sandbox com atualização patch
./scripts/deploy_ios.sh patch sandbox

# Deploy production com nova feature
./scripts/deploy_ios.sh feature production

# Deploy staging com bugfix
./scripts/deploy_ios.sh bugfix staging
```

**O que faz:**
1. Lê a versão atual do `pubspec.yaml`
2. Incrementa a versão de acordo com o tipo
3. Busca o último build number do TestFlight
4. Incrementa o build number em 1
5. Atualiza o `pubspec.yaml` com a nova versão
6. Executa `flutter clean && flutter pub get`
7. Instala os pods do iOS
8. Compila o IPA com o flavor e ambiente corretos
9. Envia para o TestFlight
10. Opcionalmente faz commit do incremento de versão no git

**Configuração:**
Edite estas variáveis no script se necessário:
- `API_KEY`: Chave API do App Store Connect
- `API_ISSUER`: ID do emissor da API do App Store Connect
- `BUNDLE_ID_BASE`: Identificador base do bundle

---

### Deploy Android: `deploy_android.sh`

Automatiza o deploy do app Android para a Google Play Store usando Fastlane.

**Uso:**
```bash
./scripts/deploy_android.sh [patch|bugfix|feature] [flavor] [track]
```

**Argumentos:**
- `patch` ou `bugfix`: Incrementa a versão patch (ex: 3.4.1 → 3.4.2)
- `feature`: Incrementa a versão minor (ex: 3.4.1 → 3.5.0)
- `flavor`: Um de `local`, `develop`, `sandbox`, `staging`, `production`
- `track`: Um de `internal`, `alpha`, `beta`, `production`

**Exemplos:**
```bash
# Deploy para production track
./scripts/deploy_android.sh patch production production

# Deploy staging para teste interno
./scripts/deploy_android.sh bugfix staging internal

# Deploy nova feature para beta
./scripts/deploy_android.sh feature production beta
```

**O que faz:**
1. Lê a versão atual do `pubspec.yaml`
2. Incrementa a versão de acordo com o tipo
3. Atualiza o `pubspec.yaml` com a nova versão
4. Executa `flutter clean && flutter pub get`
5. Chama o Fastlane para:
   - Buscar o último version code da Play Store
   - Incrementar o version code em 1
   - Compilar APK/AAB com o flavor correto
   - Enviar para a track especificada
6. Opcionalmente faz commit do incremento de versão no git

---

## Gerenciamento de Versão

### Versionamento Semântico

Ambos os scripts seguem versionamento semântico (semver):

```
MAJOR.MINOR.PATCH
  3  . 4  .  1
```

- **MAJOR**: Mudanças incompatíveis (incremento manual necessário, não suportado pelos scripts)
- **MINOR**: Novas funcionalidades (use o argumento `feature`)
- **PATCH**: Correções de bugs (use o argumento `patch` ou `bugfix`)

### Build Numbers

**iOS (TestFlight):**
- Buscado automaticamente do TestFlight usando `xcrun altool`
- Cada flavor tem sua própria sequência de build number por bundle ID
- Build numbers são independentes entre flavors

**Android (Play Store):**
- Buscado automaticamente da Play Store via Fastlane
- Version codes começam em 261 (configurável em `android/app/build.gradle`)
- Cada track pode ter diferentes version codes

---

## Configuração de Ambiente/Flavor

### Bundle IDs do iOS
- `local`: `br.com.caveo.app.local`
- `develop`: `br.com.caveo.app.develop`
- `sandbox`: `br.com.caveo.app.sandbox`
- `staging`: `br.com.caveo.app.staging`
- `production`: `br.com.caveo.app`

### Package Names do Android
Mesmos do iOS (configurados em `android/app/build.gradle`)

### Arquivos de Ambiente
Cada flavor requer um arquivo de ambiente correspondente:
- `lib/env/local.json`
- `lib/env/develop.json`
- `lib/env/sandbox.json`
- `lib/env/staging.json`
- `lib/env/production.json` (se existir)

---

## Exemplos de Fluxo de Trabalho

### Liberar Atualização Patch para Produção

**iOS:**
```bash
./scripts/deploy_ios.sh patch production
```

**Android:**
```bash
./scripts/deploy_android.sh patch production production
```

### Deploy de Nova Feature para Staging

**iOS:**
```bash
./scripts/deploy_ios.sh feature staging
```

**Android:**
```bash
./scripts/deploy_android.sh feature staging internal
```

### Deploy de Bugfix para Sandbox

**iOS:**
```bash
./scripts/deploy_ios.sh bugfix sandbox
```

**Android:**
```bash
./scripts/deploy_android.sh bugfix sandbox internal
```

---

## Solução de Problemas

### Problemas no iOS

**Erro: "xcrun: error: unable to find utility 'altool'"**
- Instale as ferramentas de linha de comando do Xcode: `xcode-select --install`

**Erro: "Unable to validate your application"**
- Verifique se a chave API e o emissor estão corretos
- Certifique-se de que o bundle ID está registrado no App Store Connect
- Verifique se você tem as permissões adequadas para a chave API

**Erro: "No builds found in TestFlight"**
- O primeiro build começará com build number 1
- Certifique-se de que o bundle ID corresponde exatamente

### Problemas no Android

**Erro: "Could not find Play Store API credentials"**
- Siga as instruções de configuração em `android/fastlane/README.md`
- Certifique-se de que o arquivo JSON de chave está configurado em `android/fastlane/Appfile`

**Erro: "Could not find track"**
- Certifique-se de que a track existe no Play Console
- Crie a track (internal/alpha/beta) se ela não existir

**Erro: "Version code already exists"**
- O script auto-incrementa, mas se houver conflito, verifique o Play Console
- Pode ser necessário ajustar manualmente o version code no Play Console

---

## Incremento Manual de Versão

Se você precisar incrementar manualmente a versão major (ex: 3.x.x → 4.0.0):

1. Edite o `pubspec.yaml`:
   ```yaml
   version: 4.0.0
   ```

2. Então use os scripts normalmente:
   ```bash
   ./scripts/deploy_ios.sh patch production
   ```

---

## Observações

- Sempre teste com flavors não-produção primeiro
- Os scripts solicitarão confirmação antes de fazer deploy
- Incrementos de versão podem ser commitados no git automaticamente
- Build numbers são gerenciados independentemente por plataforma
- Certifique-se de ter as credenciais e permissões apropriadas configuradas

---

## Suporte

Para problemas ou dúvidas:
1. Consulte a seção de solução de problemas
2. Revise a documentação do Fastlane: https://docs.fastlane.tools
3. Verifique o App Store Connect / Play Console para o status do upload

