# Guia de Onboarding – Caveo Flutter

Bem-vindo ao time! Este guia foi criado para facilitar sua entrada no projeto Caveo Flutter, cobrindo os principais passos, padrões e dicas para começar a contribuir rapidamente.

---

## 1. Pré-requisitos
- [FVM (Flutter Version Management)](https://fvm.app/) – recomendado para gerenciar múltiplas versões do Flutter
- Flutter SDK (versão recomendada: 3.x, gerenciado via FVM)
- Dart SDK
- **Java 17** (obrigatório para builds Android)
- Android Studio ou VS Code
- Git
- Conta no Firebase (acesso ao projeto)
- Permissão no repositório GitHub

---

## 2. Clonando o Projeto e Instalando Dependências
```sh
git clone https://github.com/caveo-app/caveo-flutter.git
cd caveo-flutter
# Instale o FVM globalmente (se não tiver)
dart pub global activate fvm
# Instale a versão do Flutter usada no projeto
fvm install
# Use o Flutter do FVM
fvm use
# Instale dependências do projeto
fvm flutter pub get
```

## 3. Configurando o Java 17 (Android) e Xcode (iOS)
### Java 17 para Android
O projeto exige Java 17 para builds Android. Siga os passos:

#### Instalação (macOS)
```sh
brew install openjdk@17
```
Adicione ao seu `.zshrc` ou `.bash_profile`:
```sh
export JAVA_HOME="$(/usr/libexec/java_home -v 17)"
export PATH="$JAVA_HOME/bin:$PATH"
```
Reinicie o terminal e verifique:
```sh
java -version
# Deve mostrar: openjdk version "17..."
```

#### Instalação (Windows)
Baixe o [OpenJDK 17](https://adoptium.net/pt/temurin/releases/?version=17) e configure JAVA_HOME nas variáveis de ambiente.

#### Verificação no Android Studio
No Android Studio, vá em Preferences > Build, Execution, Deployment > Build Tools > Gradle e selecione o JDK 17.

### Xcode para iOS
Para builds iOS, siga os passos:

#### Instalação do Xcode
1. Baixe o Xcode pela App Store ou [Apple Developer](https://developer.apple.com/xcode/).
2. Após instalar, abra o Xcode uma vez para aceitar os termos.
3. Instale as ferramentas de linha de comando:
   ```sh
   xcode-select --install
   ```

#### Configuração de Certificados e Provisionamento
1. Crie uma conta Apple Developer (individual ou do time).
2. No Xcode, acesse Preferences > Accounts e adicione sua Apple ID.
3. No projeto, selecione o target iOS e configure o Team.
4. Para builds de produção, gere certificados e provisioning profiles no [Apple Developer Portal](https://developer.apple.com/account/resources/certificates/list).
5. Baixe e instale os certificados no seu Mac.
6. No Xcode, selecione o provisioning profile correto para o target.

#### Dicas
- Use o comando abaixo para verificar se o Xcode está configurado:
  ```sh
  xcodebuild -version
  # Deve mostrar a versão instalada
  ```
- Para builds locais, o Xcode pode gerar certificados automáticos para o seu Apple ID.
- Para builds CI/CD, mantenha os certificados e profiles seguros e nunca os compartilhe em repositórios públicos.

---

## 3. Estrutura do Projeto
- `lib/` – Código principal do app
- `lib/config/` – Configuração de ambiente
- `lib/env/` – Arquivos de ambiente por flavor
- `docs/` – Documentação técnica
- `.vscode/launch.json` – Configurações de execução
- `android/app/build.gradle` – Flavors Android

Consulte o [Índice de Documentação](./INDEX.md) para detalhes.

---

## 4. Configuração de Ambiente
- Escolha o flavor desejado: local, develop, sandbox, staging, production
- Ajuste o arquivo de ambiente em `lib/env/`
- Use o launch.json para rodar o app com o flavor correto
- Certifique-se que o JAVA_HOME está apontando para o Java 17 antes de rodar builds Android

---

## 5. Rodando o App
- Execute o app com FVM e Java 17:
  ```sh
  fvm flutter run --flavor local -t lib/main.dart --dart-define-from-file=lib/env/local.json
  ```
  *(ou selecione a configuração no VS Code, que já está pronta para cada flavor)*

- Scripts úteis:
  ```sh
  ./scripts/run_local.sh         # Executa flavor local
  ./scripts/run_develop.sh       # Executa flavor develop
  ./scripts/run_sandbox.sh       # Executa flavor sandbox
  ./scripts/run_staging.sh       # Executa flavor staging
  ./scripts/build_production.sh  # Build flavor production
  ```

---

## 6. Boas Práticas do Projeto
- Siga o [Guia de Arquitetura](./ARQUITETURA_FLUTTER.md)
- Use FVM para garantir consistência de versão do Flutter
- Use Java 17 para builds Android
- Nunca commit segredos reais (API_KEY, production.json)
- Use scripts e hooks de pre-commit (`scripts/precommit-guard.sh`)
- Documente decisões e fluxos relevantes
- Escreva testes para novas funcionalidades
- Consulte o [Índice de Documentação](./INDEX.md) para dúvidas
- Escreva testes para novas funcionalidades

---

## 7. Dúvidas e Suporte
- Consulte os documentos em `docs/`
- Fale com o líder técnico ou abra uma issue no GitHub
- Participe das reuniões semanais de alinhamento

---

> Este guia é vivo: contribua com sugestões para melhorar o onboarding!
