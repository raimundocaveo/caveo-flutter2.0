# 🎯 Como Funcionam os Eventos do Survicate com NPS

## ✅ Resumo: JÁ ESTÁ CONFIGURADO CORRETAMENTE!

O código atual **já usa o evento que vem do backend** no campo `event` da API. O fluxo está 100% funcional.

---

## 📊 Fluxo Completo

### 1. Backend Define o Evento

```json
// GET /api/nps/current/12442
{
  "id": 61687,
  "userId": 12442,
  "event": "npsVisualizarModalEmissao1aNf", // ← Backend define o evento
  "hasAnswered": false,
  "hasViewed": false
}
```

### 2. App Busca a Pesquisa

```dart
// Home chama o service
await NpsSurveyService.instance.checkAndShowSurvey(userId: 12442);
```

### 3. Service Obtém o Evento do Backend

```dart
// lib/shared/services/nps_survey_service.dart (linha 174)
Future<void> checkAndShowSurvey({int? userId}) async {
  // 1. Busca pesquisa na API
  final shouldShow = await shouldShowSurvey(userId: userId);

  if (!shouldShow) return;

  // 2. Verifica se evento está configurado
  if (_currentSurvey!.event == null) {
    LoggerService.warn('Pesquisa sem evento configurado');
    return;
  }

  // 3. ✨ Usa o evento que veio do BACKEND
  SurvicateService.invokeEvent(_currentSurvey!.event!);
  //                           ^^^^^^^^^^^^^^^^^^^^
  //                           'npsVisualizarModalEmissao1aNf'

  // 4. Marca como visualizada
  await markAsViewed();
}
```

### 4. Survicate Exibe a Pesquisa

O Survicate SDK procura por um **Trigger** configurado no painel com o evento `'npsVisualizarModalEmissao1aNf'` e exibe a pesquisa automaticamente.

---

## 🎨 Configuração no Painel do Survicate

### 1. Criar/Editar Pesquisa

1. Acesse o [Painel Survicate](https://panel.survicate.com/)
2. Vá em **Surveys** → Selecione sua pesquisa
3. Clique em **Targeting** ou **When to show**

### 2. Configurar Trigger

```
Trigger Type: Event
Event Name: npsVisualizarModalEmissao1aNf
```

**Importante:** O nome do evento no Survicate **DEVE SER EXATAMENTE** igual ao que o backend retorna no campo `event`.

### 3. Exemplo de Configuração

```
┌────────────────────────────────────────────┐
│  When to show this survey?                 │
├────────────────────────────────────────────┤
│  ○ On page load                           │
│  ○ On exit intent                         │
│  ● On event                               │ ← Selecione esta
│                                            │
│  Event name: npsVisualizarModalEmissao1aNf│ ← Nome exato
│                                            │
│  [ Save ]                                  │
└────────────────────────────────────────────┘
```

---

## 📝 Exemplos de Eventos

### Cenário 1: Emissão de 1ª Nota Fiscal

**Backend retorna:**

```json
{
  "id": 123,
  "event": "npsVisualizarModalEmissao1aNf",
  "hasAnswered": false,
  "hasViewed": false
}
```

**App dispara:**

```dart
SurvicateService.invokeEvent('npsVisualizarModalEmissao1aNf');
```

**Survicate mostra:** Pesquisa configurada para este evento

---

### Cenário 2: Após 30 dias de uso

**Backend retorna:**

```json
{
  "id": 456,
  "event": "npsRecorrente30Dias",
  "hasAnswered": false,
  "hasViewed": false
}
```

**App dispara:**

```dart
SurvicateService.invokeEvent('npsRecorrente30Dias');
```

**Survicate mostra:** Pesquisa NPS recorrente

---

### Cenário 3: Após Upgrade para Premium

**Backend retorna:**

```json
{
  "id": 789,
  "event": "npsPosUpgradePremium",
  "hasAnswered": false,
  "hasViewed": false
}
```

**App dispara:**

```dart
SurvicateService.invokeEvent('npsPosUpgradePremium');
```

**Survicate mostra:** Pesquisa de satisfação do plano premium

---

## 🔍 Como Verificar se Está Funcionando

### 1. Verificar Logs do App

Quando o usuário entrar na Home, você verá:

```
[info] Buscando pesquisa NPS para o usuário 12442
[info] Pesquisa NPS obtida com sucesso
[info] surveyId: 61687
[info] event: npsVisualizarModalEmissao1aNf  ← Evento do backend
[info] shouldShow: true
[info] Pesquisa NPS exibida via Survicate
[info] Evento disparado: npsVisualizarModalEmissao1aNf  ← Evento enviado ao Survicate
[info] Marcando pesquisa como visualizada
[info] Pesquisa marcada como visualizada com sucesso
```

### 2. Verificar no Painel Survicate

1. Acesse **Analytics** no painel
2. Verifique se o evento `npsVisualizarModalEmissao1aNf` foi registrado
3. Confirme que a pesquisa foi exibida

### 3. Testar Manualmente

```dart
// Para testar um evento específico
SurvicateService.invokeEvent('npsVisualizarModalEmissao1aNf');

// Ou forçar com propriedades
SurvicateService.invokeEventWithProperties(
  'npsVisualizarModalEmissao1aNf',
  {'source': 'test', 'userId': '12442'},
);
```

---

## ⚙️ Código Atual (Já Funcional)

### Service (lib/shared/services/nps_survey_service.dart)

```dart
Future<void> checkAndShowSurvey({int? userId}) async {
  // 1. Verifica se há pesquisa pendente
  final shouldShow = await shouldShowSurvey(userId: userId);
  if (!shouldShow) return;

  // 2. Valida se evento está configurado
  if (_currentSurvey == null || _currentSurvey!.event == null) {
    LoggerService.warn('Pesquisa NPS sem evento configurado');
    return;
  }

  // 3. ✅ Dispara o evento que veio do BACKEND
  SurvicateService.invokeEvent(_currentSurvey!.event!);
  //                           ^^^^^^^^^^^^^^^^^^
  //                           Ex: 'npsVisualizarModalEmissao1aNf'

  LoggerService.info(
    'Pesquisa NPS exibida via Survicate',
    metadata: LoggerMetadata(
      resource: 'NpsSurveyService',
      additionalData: {
        'surveyId': _currentSurvey!.id,
        'event': _currentSurvey!.event,  // ← Registra qual evento foi disparado
      },
    ),
  );

  // 4. Marca como visualizada automaticamente
  await markAsViewed();
}
```

### Modelo (lib/shared/models/nps_survey_model.dart)

```dart
class NpsSurveyModel {
  final int? id;
  final int? userId;
  final String? event;  // ← Campo que vem do backend
  final String? sendAt;
  final int? value;
  final String? comment;
  final String? createdAt;
  final String? updatedAt;
  final bool hasAnswered;
  final bool hasViewed;

  // fromJson automaticamente pega o campo 'event'
  factory NpsSurveyModel.fromJson(Map<String, dynamic> json) {
    return NpsSurveyModel(
      id: json['id'] as int?,
      userId: json['userId'] as int?,
      event: json['event'] as String?,  // ← 'npsVisualizarModalEmissao1aNf'
      // ... resto dos campos
    );
  }
}
```

---

## 🎯 Checklist de Configuração

### No Backend

- [x] API retorna campo `event` com nome do evento Survicate
- [x] Evento é string (ex: `'npsVisualizarModalEmissao1aNf'`)
- [x] Campo `event` não é null quando há pesquisa pendente

### No App

- [x] `NpsSurveyModel` tem campo `event` do tipo `String?`
- [x] `fromJson()` mapeia campo `event` corretamente
- [x] Service valida se `event` não é null antes de usar
- [x] Service usa `_currentSurvey!.event!` para disparar evento
- [x] Logs registram qual evento foi disparado

### No Painel Survicate

- [ ] Pesquisa criada e ativa
- [ ] Trigger configurado como "On event"
- [ ] Nome do evento **exatamente** igual ao do backend
- [ ] Pesquisa testada e funcionando

---

## 🐛 Troubleshooting

### Problema: Pesquisa não aparece

**Causa 1:** Nome do evento não coincide

```
Backend:  'npsVisualizarModalEmissao1aNf'
Survicate: 'npsvisualizarmodalemissao1anf'  ❌ Case-sensitive!
```

**Solução:** Usar exatamente o mesmo nome (case-sensitive)

---

**Causa 2:** Evento é null no backend

```json
{
  "id": 123,
  "event": null // ❌
}
```

**Solução:** Backend deve sempre retornar evento quando há pesquisa

---

**Causa 3:** Pesquisa não está ativa no Survicate

**Solução:**

1. Ir no painel Survicate
2. Verificar se pesquisa está com status "Active"
3. Ativar se necessário

---

### Problema: Evento é disparado mas pesquisa não aparece

**Verificar:**

1. **Logs do app mostram evento?**

   ```
   [info] Evento disparado: npsVisualizarModalEmissao1aNf ✅
   ```

2. **Nome do evento está correto no Survicate?**

   - Painel Survicate → Survey → Targeting → Event name

3. **Pesquisa está ativa?**

   - Status deve ser "Active" ou "Running"

4. **Workspace key está correta?**
   - Verificar `android/app/src/main/AndroidManifest.xml`
   - Verificar `ios/Runner/Info.plist`

---

## 📊 Exemplo Completo End-to-End

### 1. Backend Define Pesquisa

```javascript
// Backend API: GET /api/nps/current/12442
{
  id: 61687,
  userId: 12442,
  event: 'npsVisualizarModalEmissao1aNf',  // ← Define qual pesquisa mostrar
  hasAnswered: false,
  hasViewed: false,
  sendAt: '2025-10-29',
  createdAt: '2025-10-29T10:00:00.000Z',
  updatedAt: '2025-10-29T10:00:00.000Z'
}
```

### 2. App Busca e Dispara Evento

```dart
// Home Screen
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkNpsSurvey();
  });
}

Future<void> _checkNpsSurvey() async {
  final userId = 12442;

  // ✨ Service faz tudo automaticamente
  await NpsSurveyService.instance.checkAndShowSurvey(userId: userId);

  // Internamente:
  // 1. GET /api/nps/current/12442
  // 2. Parse JSON → NpsSurveyModel
  // 3. Valida shouldShowSurvey = true
  // 4. Dispara: SurvicateService.invokeEvent('npsVisualizarModalEmissao1aNf')
  // 5. PUT /api/nps/viewed/61687
}
```

### 3. Survicate Exibe Modal

```
┌──────────────────────────────────────┐
│  📊 Como você avalia nosso app?      │
│                                      │
│  [ Ruim ] [ Neutro ] [ Excelente ]  │
│                                      │
│  [Enviar]  [Fechar]                 │
└──────────────────────────────────────┘
```

### 4. Usuário Responde

- Survicate registra resposta
- Survicate pode chamar webhook (opcional)
- App pode marcar como respondida (se configurado)

---

## ✅ Conclusão

### O código está 100% funcional!

✅ **Backend controla qual evento disparar** via campo `event`

✅ **App usa o evento do backend** automaticamente

✅ **Survicate exibe a pesquisa** baseado no evento

✅ **Não é necessário alterar nada** no código do app para adicionar novas pesquisas

---

### Para adicionar nova pesquisa:

1. ✅ Backend define novo evento (ex: `'npsPosPrimeiroFaturamento'`)
2. ✅ Criar pesquisa no Survicate com trigger no evento
3. ✅ **Pronto!** App já funciona automaticamente

**Nenhuma alteração de código necessária!** 🎉

---

## 📚 Documentação Relacionada

- [Guia Completo NPS + Survicate](./NPS_SURVICATE.md)
- [Design Patterns](./DESING_PATTERNS.md)
- [Survicate Events API](https://developers.survicate.com/mobile-sdk/flutter/#events)
