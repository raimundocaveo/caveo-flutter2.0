# Configuração da Pesquisa do Survicate no Botão "Começar"

## 📋 Resumo

Foi adicionada uma integração com o Survicate para exibir uma pesquisa quando o usuário clicar no botão "Começar" na tela de boas-vindas.

## 🔧 Implementação Técnica

### Arquivo Modificado

- **`lib/features/welcome/ui/welcome_screen.dart`**
  - Importado o `SurvicateService`
  - Adicionado evento `botao_comecar_clicado` no método `onPressed` do botão

### Código Adicionado

```dart
// Dispara o evento do Survicate para exibir a pesquisa
SurvicateService.invokeEvent('botao_comecar_clicado');
```

## ⚙️ Configuração no Painel do Survicate

Para que a pesquisa seja exibida corretamente, você precisa configurá-la no painel do Survicate:

### 1. Acesse sua pesquisa

- URL da pesquisa: https://panel.survicate.com/o/1347991/w/1314351/surveys/da94bc957d39e412/editor/create/questions
- ID da pesquisa: `da94bc957d39e412`

### 2. Configure o Trigger (Gatilho)

#### Opção A: Por Tela Específica (Recomendado para Teste)

1. No painel do Survicate, vá até a seção **"Triggers"**
2. Em **"Where would you like to show the survey?"**, selecione: **"Only on certain screens"**
3. No campo **"Screen name"**, digite: **`WelcomeScreen`** (nome exato!)
4. Em **"When would you like to show the survey?"**, selecione: **"Instantly when a user lands on the screen"**
5. Salve as alterações

#### Opção B: Por Evento (Quando disponível no plano)

1. No painel do Survicate, vá até a seção **"Triggers"**
2. Em **"When would you like to show the survey?"**, selecione: **"When a user triggers an event"**
3. Digite o evento: **`botao_comecar_clicado`**
4. Salve as alterações

### 3. Configurações Recomendadas

- **Quando exibir**: Imediatamente após o evento ser disparado
- **Frequência**: Configure se deseja que a pesquisa apareça apenas uma vez por usuário ou múltiplas vezes
- **Plataforma**: Certifique-se de que está habilitado para Mobile (iOS e Android)

## 🧪 Testando

### 1. Execute o aplicativo

```bash
flutter run --flavor sandbox -t lib/main.dart --dart-define-from-file=lib/env/sandbox.json
```

### 2. Navegue até a tela de boas-vindas

### 3. Clique no botão "Começar"

- A pesquisa do Survicate deve aparecer como um modal/overlay
- Após responder ou fechar a pesquisa, o usuário será direcionado para a tela de login

## 📊 Eventos do Survicate

O evento disparado é:

- **Nome**: `botao_comecar_clicado`
- **Contexto**: Tela de boas-vindas (Welcome Screen)
- **Ação do usuário**: Clique no botão "Começar"

## 🔄 Fluxo da Aplicação

```
1. Usuário vê a tela de boas-vindas
   ↓
2. Usuário clica no botão "Começar"
   ↓
3. Evento 'botao_comecar_clicado' é disparado no Survicate
   ↓
4. Pesquisa do Survicate aparece (se configurada no painel)
   ↓
5. Usuário responde ou fecha a pesquisa
   ↓
6. Navegação para tela de login ocorre
```

## 📝 Notas Importantes

- O evento é disparado **antes** da navegação para a tela de login
- A pesquisa aparece como um overlay/modal, não bloqueando a navegação
- Certifique-se de que o SDK do Survicate está inicializado no `main.dart`
- A workspace key deve estar configurada corretamente no `Info.plist` (iOS) e `AndroidManifest.xml` (Android)

## 🎯 Configurações Alternativas

Se você quiser disparar a pesquisa em outros momentos, pode usar:

```dart
// Após o login bem-sucedido
SurvicateService.invokeEvent('login_sucesso');

// Ao abrir uma feature específica
SurvicateService.invokeEvent('abriu_faturamento');

// Com propriedades adicionais
SurvicateService.invokeEventWithProperties(
  'botao_comecar_clicado',
  {'origem': 'welcome_screen', 'versao': '1.0.0'}
);
```

## 🔗 Links Úteis

- Documentação do Survicate: https://developers.survicate.com/mobile-sdk/flutter/
- Painel da pesquisa: https://panel.survicate.com/o/1347991/w/1314351/surveys/da94bc957d39e412/editor/create/questions
