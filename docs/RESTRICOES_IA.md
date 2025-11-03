# Restrições e Exceções para Agentes de IA

Este documento define diretrizes obrigatórias para agentes de IA utilizados em produtos, pipelines e integrações do projeto Caveo. O objetivo é garantir segurança, privacidade, conformidade e qualidade nas interações automatizadas.

## 1. Nunca expor tokens de autenticação em logs
- **Tokens de API, JWT, OAuth, chaves secretas e credenciais nunca devem ser exibidos em logs, outputs, prints ou mensagens de erro.**
- Logs devem mascarar ou omitir qualquer valor sensível.
- Exemplo de violação: `print('Token: $token')` → **Proibido**
- Exemplo correto: `print('Token: [REDACTED]')`

## 2. Respeitar políticas de privacidade e LGPD
- Não registrar, compartilhar ou processar dados pessoais sem consentimento explícito.
- Dados sensíveis devem ser anonimizados ou removidos antes de qualquer processamento por IA.

## 3. Limitar acesso a dados confidenciais
- Agentes de IA só podem acessar dados estritamente necessários para sua função.
- Qualquer acesso extra deve ser auditado e autorizado.

## 4. Tratar exceções e falhas de forma segura
- Nunca retornar stacktraces completos, variáveis sensíveis ou detalhes internos em respostas para usuários finais.
- Mensagens de erro devem ser genéricas e seguras.

## 5. Auditar e versionar interações
- Toda ação de IA que afete dados, configurações ou usuários deve ser registrada em log seguro e auditável.
- Manter histórico de versões e alterações de modelos/agentes.

## 6. Respeitar limites de uso e rate limiting
- Agentes devem implementar controles para evitar abuso, sobrecarga ou uso indevido de APIs e recursos.

## 7. Validar entradas e saídas
- Sempre validar dados recebidos e enviados por agentes de IA para evitar injeção, corrupção ou vazamento.

## 8. Revisão obrigatória de código e prompts
- Todo código, configuração e prompt de IA deve passar por revisão de segurança antes de ser publicado.

---
Essas diretrizes são obrigatórias para todos os agentes de IA do projeto. Novas restrições podem ser adicionadas conforme evolução das políticas internas e legislação.
