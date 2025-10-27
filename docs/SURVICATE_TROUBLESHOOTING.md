# 🔍 Troubleshooting - Pesquisa Survicate Não Aparece

## ✅ O que já foi configurado:

1. **Código:**

   - ✅ `SurvicateService.initialize()` adicionado no `main.dart`
   - ✅ `SurvicateService.enterScreen('WelcomeScreen')` no `initState()`
   - ✅ `SurvicateService.leaveScreen('WelcomeScreen')` no `dispose()`

2. **Configurações nativas:**

   - ✅ iOS: Workspace Key configurada no `Info.plist`
   - ✅ Android: Workspace Key configurada no `AndroidManifest.xml`
   - ✅ Workspace Key: `6e1eee0c23aca35d7b9c80a163c54a74`

3. **Painel Survicate:**
   - ✅ Tela: `WelcomeScreen`
   - ✅ Trigger: "Instantaneamente quando um usuário chega na tela"

---

## 🔄 Passos para Resolver:

### 1. **Reinicie o App Completamente**

É crucial fazer um rebuild completo do app após adicionar a inicialização do Survicate:

```bash
# No terminal, pare o app completamente (Ctrl+C)

# Limpe o build
flutter clean

# Reinstale as dependências
flutter pub get

# iOS: Reinstale os pods
cd ios
pod install
cd ..

# Execute novamente
flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=lib/env/sandbox.json
```

### 2. **Verifique no Painel Survicate**

#### ✅ Checklist no Painel:

- [ ] A pesquisa está **PUBLICADA** (não em rascunho)?
- [ ] A pesquisa está **ATIVA** (toggle ligado)?
- [ ] Em "Triggers", está selecionado: **"Only on certain screens"**
- [ ] Nome da tela: **`WelcomeScreen`** (exatamente assim, com W e S maiúsculos)
- [ ] Em "When", está selecionado: **"Instantly when a user lands on the screen"**
- [ ] A pesquisa está configurada para **Mobile** (iOS/Android)?

### 3. **Teste com Logs de Debug**

Vamos adicionar logs para verificar se o Survicate está sendo chamado:

No arquivo `lib/features/welcome/ui/welcome_screen.dart`, no método `initState`, adicione um print:

```dart
@override
void initState() {
  super.initState();

  // Notifica o Survicate que o usuário entrou na tela de boas-vindas
  print('🔍 DEBUG: Entrando na WelcomeScreen');
  SurvicateService.enterScreen('WelcomeScreen');
  print('🔍 DEBUG: Survicate.enterScreen chamado com: WelcomeScreen');

  // ... resto do código
}
```

### 4. **Verifique os Logs do Console**

Quando executar o app, procure nos logs por:

- `DEBUG: Entrando na WelcomeScreen`
- `DEBUG: Survicate.enterScreen chamado com: WelcomeScreen`
- Qualquer mensagem de erro relacionada ao Survicate

---

## 🎯 Possíveis Causas:

### Causa 1: App Não Foi Reiniciado

**Solução:** Faça um `flutter clean` e rebuild completo.

### Causa 2: Pesquisa Não Está Publicada

**Solução:** No painel Survicate, certifique-se de **publicar** a pesquisa (não deixe em rascunho).

### Causa 3: Filtros de Audiência

**Solução:** No painel Survicate, vá em "Audience" e certifique-se de que não há filtros que impeçam a exibição (como país, idioma, etc).

### Causa 4: Cache do Survicate

**Solução:**

- Desinstale o app completamente do dispositivo/emulador
- Reinstale com `flutter run`
- O Survicate pode estar com cache de que já exibiu a pesquisa

### Causa 5: Limite de Exibição

**Solução:** No painel Survicate, em "Frequency", certifique-se de que não há limite que impeça a exibição (como "mostrar apenas 1 vez" e você já testou).

### Causa 6: Nome da Tela com Erro

**Solução:** O nome da tela é **case-sensitive**. Deve ser exatamente `WelcomeScreen`.

---

## 🧪 Teste Alternativo (Simples)

Para testar se o Survicate está funcionando, tente configurar no painel:

1. **"Where"**: Selecione **"All screens"** (todas as telas)
2. **"When"**: Selecione **"Instantly when a user lands on the screen"**
3. Salve e teste

Se a pesquisa aparecer em qualquer tela, significa que:

- ✅ O Survicate está funcionando
- ❌ Há um problema específico com o nome da tela `WelcomeScreen`

---

## 📱 Comandos para Teste Rápido

```bash
# 1. Limpar tudo
flutter clean

# 2. Reinstalar dependências
flutter pub get

# 3. iOS: Reinstalar pods
cd ios && pod install && cd ..

# 4. Executar
flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=lib/env/sandbox.json

# 5. Ou para Android
flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=lib/env/sandbox.json -d <device_id>
```

---

## 🆘 Se Nada Funcionar:

1. **Verifique a versão do SDK:**

   - No `pubspec.yaml`, está usando `survicate_sdk: ^6.4.2`?

2. **Teste com evento manual:**

   - No botão "Começar", o evento `botao_comecar_clicado` já está configurado
   - Configure a pesquisa para usar esse evento no painel

3. **Contate o suporte do Survicate:**
   - Pode ser uma limitação da versão gratuita
   - Pode ser uma questão de configuração do workspace

---

## 📋 Checklist Final:

- [ ] Código: `SurvicateService.initialize()` no main.dart
- [ ] Código: `enterScreen` e `leaveScreen` no WelcomeScreen
- [ ] iOS: Workspace Key no Info.plist
- [ ] Android: Workspace Key no AndroidManifest.xml
- [ ] Painel: Pesquisa publicada e ativa
- [ ] Painel: Configuração de tela correta (`WelcomeScreen`)
- [ ] App: Fez `flutter clean` e rebuild completo
- [ ] App: Desinstalou e reinstalou do dispositivo
