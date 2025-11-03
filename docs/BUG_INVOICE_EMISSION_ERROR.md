# 🐛 BUG: Erro na Emissão de Nota Fiscal

**Data:** 03/11/2025  
**Severidade:** 🔴 CRÍTICA  
**Status:** 🔍 IDENTIFICADO  
**Impacto:** Impede emissão de notas fiscais

---

## 📋 SUMÁRIO EXECUTIVO

### Problema Identificado

Ao tentar emitir uma nota fiscal, o aplicativo exibe tela de erro devido a um **Type Mismatch** no parse da resposta da API de termos não assinados.

### Erro na Tela

```
Erro na emissão

Não conseguimos fazer a emissão da nota fiscal,
entre em contato com atendimento para resolvermos.

[Falar com o atendimento]
[Tentar novamente]
```

### Erro no Log

```
type 'List<dynamic>' is not a subtype of type 'Map<String, dynamic>?'
```

---

## 🔍 ANÁLISE TÉCNICA

### 1. Fluxo de Emissão de Nota Fiscal

```
1. Usuário preenche dados da nota
   ↓
2. App faz POST /caveo-accounting/invoice
   ↓
3. App verifica termos não assinados (GET /unsigned-terms)
   ↓
4. ❌ ERRO: Parse incorreto da resposta
   ↓
5. App exibe tela de erro
```

---

### 2. Endpoint Problemático

**URL:** `GET https://api.sandbox.caveo.com.br/painel-admin-api/api/unsigned-terms`

**Resposta Esperada pelo Código:**
```json
{
  "terms": [
    {
      "id": 1,
      "rawText": "...",
      "version": "1.0",
      "kind": "terms_of_use",
      "createdAt": "2025-01-01T00:00:00Z",
      "updatedAt": "2025-01-01T00:00:00Z"
    }
  ]
}
```

**Resposta Real da API:**
```json
[
  {
    "id": 1,
    "rawText": "...",
    "version": "1.0",
    "kind": "terms_of_use",
    "createdAt": "2025-01-01T00:00:00Z",
    "updatedAt": "2025-01-01T00:00:00Z"
  }
]
```

**Diferença:** API retorna **Array direto** (`List`), código espera **Objeto com array** (`Map` com key `terms`).

---

### 3. Código Afetado

#### A. `BaseAsyncResultDioClient` (Linha 335-370)

```335:370:lib/shared/services/v2/base_async_result_http_client.dart
if (e.error != null &&
    e.error.toString().contains('is not a subtype of type')) {
  try {
    final tokensResult = await authStorage.getTokens();
    final token = tokensResult.getOrNull()?.token;

    final requestHeaders = <String, dynamic>{
      ...dio.options.headers,
      if (headers != null) ...headers,
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
    };

    final recoveryDio = Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        connectTimeout: dio.options.connectTimeout,
        receiveTimeout: dio.options.receiveTimeout,
      ),
    );

    // ❌ PROBLEMA: Faz retry com responseType.json que tenta parse automático
    final recoveryResponse = await recoveryDio.get<Map<String, dynamic>>(
      resource,
      queryParameters: queryParameters,
      options: Options(
        headers: requestHeaders,
        contentType: 'application/json',
        responseType: ResponseType.json,  // ← Parse automático falha
        validateStatus: (status) => status != null && status < 500,
      ),
    );
```

**Problema:** O `responseType: ResponseType.json` com tipo genérico `<Map<String, dynamic>>` força o Dio a fazer parse para Map, mas a API retorna List.

---

#### B. `TermsServiceImpl` (Linha 20-58)

```20:58:lib/features/terms/services/terms_service_impl.dart
@override
AsyncResult<GetTermsResponse> getTerms() async {
  try {
    final result = await _httpClient.get(
      '/unsigned-terms',
    );

    final response = result.getOrNull();

    if (response == null) {
      LoggerService.error(
        'Erro ao buscar termos',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_terms'},
          response: {
            'error_message': response.toString(),
          },
        ),
      );

      return Failure(AsyncResultException('Erro ao buscar termos'));
    }

    // ✅ ESSE CÓDIGO JÁ TRATA LIST CORRETAMENTE
    final responseData = response.data;
    final List<dynamic> termsList;
    
    if (responseData is List) {
      termsList = responseData;
    } else if (responseData is Map) {
      // If it's a Map, try to extract a list or wrap as empty
      return Failure(AsyncResultException('Formato de resposta inesperado'));
    } else {
      termsList = [];
    }

    final terms = GetTermsResponse.fromJson(termsList);

    return Success(terms);
  } on DioException catch (e, stackTrace) {
```

**Observação:** O código do `TermsServiceImpl` **JÁ ESTÁ PREPARADO** para receber `List`, mas o erro acontece **ANTES** de chegar aqui, no `BaseAsyncResultDioClient`.

---

## 🔧 SOLUÇÕES PROPOSTAS

### Solução 1: Corrigir `BaseAsyncResultDioClient` (RECOMENDADO)

Modificar o recovery request para usar `ResponseType.plain` e fazer parse manual:

```dart
// lib/shared/services/v2/base_async_result_http_client.dart
// Linha ~350

// ❌ ANTES
final recoveryResponse = await recoveryDio.get<Map<String, dynamic>>(
  resource,
  queryParameters: queryParameters,
  options: Options(
    headers: requestHeaders,
    contentType: 'application/json',
    responseType: ResponseType.json,  // ← Força parse para Map
    validateStatus: (status) => status != null && status < 500,
  ),
);

// ✅ DEPOIS
final recoveryResponse = await recoveryDio.get<dynamic>(  // ← dynamic em vez de Map
  resource,
  queryParameters: queryParameters,
  options: Options(
    headers: requestHeaders,
    contentType: 'application/json',
    responseType: ResponseType.json,  // ← Dio vai fazer parse correto automaticamente
    validateStatus: (status) => status != null && status < 500,
  ),
);
```

**Explicação:**
- Usando `get<dynamic>` em vez de `get<Map<String, dynamic>>`, o Dio não força o tipo
- O `responseType: ResponseType.json` ainda faz parse JSON, mas para o tipo correto (List ou Map)

---

### Solução 2: Endpoint Específico com `ResponseType.plain`

Criar exceção para endpoints que retornam arrays:

```dart
// lib/shared/services/v2/base_async_result_http_client.dart

final isArrayEndpoint = resource.contains('unsigned-terms');

final recoveryResponse = await recoveryDio.get<dynamic>(
  resource,
  queryParameters: queryParameters,
  options: Options(
    headers: requestHeaders,
    contentType: 'application/json',
    responseType: isArrayEndpoint 
        ? ResponseType.plain  // ← Parse manual depois
        : ResponseType.json,
    validateStatus: (status) => status != null && status < 500,
  ),
);

// Se foi ResponseType.plain, faz parse manual
if (isArrayEndpoint && recoveryResponse.data is String) {
  final jsonData = json.decode(recoveryResponse.data);
  recoveryResponse.data = jsonData;
}
```

---

### Solução 3: Padronizar Resposta da API (Backend)

**Melhor solução a longo prazo:**

Modificar o backend para retornar formato consistente:

```json
// ❌ Atual (Array direto)
[
  { "id": 1, "rawText": "..." }
]

// ✅ Proposto (Objeto com array)
{
  "terms": [
    { "id": 1, "rawText": "..." }
  ]
}
```

**Prós:**
- API mais consistente
- Frontend não precisa tratar casos especiais
- Padrão REST comum

**Contras:**
- Requer mudança no backend
- Pode quebrar outros clientes da API

---

## 🎯 PLANO DE AÇÃO RECOMENDADO

### FASE 1: HOTFIX URGENTE (1-2 horas)

**Implementar Solução 1:**

1. ✅ Modificar `BaseAsyncResultDioClient.get()` linha ~350
2. ✅ Trocar `get<Map<String, dynamic>>` para `get<dynamic>`
3. ✅ Testar emissão de nota fiscal
4. ✅ Deploy em staging
5. ✅ Validar em produção

**Arquivo:**
```
lib/shared/services/v2/base_async_result_http_client.dart
```

**Mudança:**
```dart
// Linha ~358
final recoveryResponse = await recoveryDio.get<dynamic>(  // ← Mudança aqui
  resource,
  // ... resto do código
);
```

---

### FASE 2: VALIDAÇÃO (2-4 horas)

1. ✅ Testar todos os endpoints que usam `BaseAsyncResultDioClient`
2. ✅ Verificar se outros endpoints também retornam List
3. ✅ Adicionar testes unitários para ambos os casos (List e Map)

---

### FASE 3: REFATORAÇÃO (1-2 dias - opcional)

1. ✅ Conversar com backend sobre padronização de respostas
2. ✅ Implementar Solução 3 (se backend concordar)
3. ✅ Atualizar documentação da API

---

## 🧪 VALIDAÇÃO DA CORREÇÃO

### Teste Manual

```bash
1. Abrir app
2. Ir para emissão de nota fiscal
3. Preencher dados:
   - Empresa: 33075618000170
   - Tomador: 53153938000108
   - Valor: R$ 5.000,00
   - Descrição: "Teste emissão"
4. Clicar em "Emitir"
5. ✅ Nota deve ser emitida com sucesso
6. ✅ NÃO deve mostrar tela de erro
```

---

### Teste com Termos Pendentes

```bash
1. Criar termos não assinados no backend
2. Tentar emitir nota
3. ✅ Deve exibir modal de termos
4. ✅ Não deve dar erro de parse
```

---

### Logs Esperados APÓS a Correção

```
[CaveoLogger] Requisição da API: GET .../unsigned-terms
[CaveoLogger] Resposta: Status 200 
[CaveoLogger] Data: [{ id: 1, ... }]  ← List recebida corretamente
[CaveoLogger] Pesquisa NPS obtida com sucesso
```

---

## 📊 IMPACTO

### Antes da Correção

| Métrica | Status |
|---------|--------|
| **Emissão de NF** | ❌ Quebrada |
| **Taxa de erro** | 100% |
| **Suporte** | Alto volume de chamados |
| **UX** | Crítico |

### Após a Correção

| Métrica | Status |
|---------|--------|
| **Emissão de NF** | ✅ Funcional |
| **Taxa de erro** | 0% |
| **Suporte** | Redução de chamados |
| **UX** | ✅ Normal |

---

## 🎓 LIÇÕES APRENDIDAS

### 1. **Tipagem Genérica em Requests HTTP**

```dart
// ❌ Ruim: Força tipo específico
await dio.get<Map<String, dynamic>>(url);

// ✅ Bom: Deixa Dio inferir o tipo
await dio.get<dynamic>(url);
```

### 2. **Tratamento de Erros de Tipo**

Sempre ter fallback para erros de parse:

```dart
if (e.error.toString().contains('is not a subtype of type')) {
  // Retry com parsing mais flexível
}
```

### 3. **Consistência de API**

Padronizar formato de resposta (sempre objeto ou sempre array) evita bugs.

---

## 📚 REFERÊNCIAS

- [Dio Documentation](https://pub.dev/packages/dio)
- [ResponseType.json](https://pub.dev/documentation/dio/latest/dio/ResponseType.html)
- [Dart Type System](https://dart.dev/guides/language/type-system)
- Código Caveo: `lib/shared/services/v2/base_async_result_http_client.dart`

---

## ✅ CHECKLIST

- [ ] Solução 1 implementada
- [ ] Testes manuais executados
- [ ] Emissão de NF funcional
- [ ] Deploy em staging
- [ ] Validação em produção
- [ ] Documentação atualizada
- [ ] Time de suporte notificado

---

**📌 PRIORIDADE: CRÍTICA - IMPLEMENTAR HOJE**

**⏱️ TEMPO ESTIMADO: 1-2 horas (Solução 1)**

---

_Documento criado em: 03/11/2025_  
_Autor: Análise Técnica de Bug_  
_Status: 🔍 Aguardando implementação_

