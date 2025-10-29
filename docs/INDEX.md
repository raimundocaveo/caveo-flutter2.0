# Índice de Documentação do Projeto Caveo Flutter

Este índice reúne os principais documentos técnicos e guias do projeto. Use como ponto de partida para onboarding, consulta rápida e referência de arquitetura.

---

## 🚀 Navegação Rápida

**Novo no projeto?**

1. Comece pelo [README](../README.md) para setup inicial
2. Leia o [Guia de Onboarding](./ONBOARDING.md) ou [Guia Completo de Onboarding](./GUIA_COMPLETO_ONBOARDING.md)
3. Estude a [Arquitetura](./ARQUITETURA.md) e [Design Patterns](./DESING_PATTERNS.md)
4. Revise os [Princípios DRY](./DRY_PRINCIPLE.md) e [KISS](./KISS_PRINCIPLE.md)

**Precisa integrar algo?**

- NPS/Pesquisas: [Guia Completo NPS + Survicate](./NPS_SURVICATE.md) ⭐
- Analytics: [Monitoramento Datadog](./DATADOG_MONITORING.md)

**Quer contribuir?**

- [Testes](./TESTES.md) - Como escrever testes
- [Restrições IA](./RESTRICOES_IA.md) - Diretrizes ao usar IA

---

## 📚 Documentação

### 🏗️ Arquitetura e Padrões

- [Guia de Arquitetura Flutter](./ARQUITETURA.md) - Clean Architecture, camadas e estrutura do projeto
- [Design Patterns](./DESING_PATTERNS.md) - Command Pattern, Result Pattern e outros padrões utilizados
- [DRY Principle](./DRY_PRINCIPLE.md) - Don't Repeat Yourself - Evite duplicação de código
- [KISS Principle](./KISS_PRINCIPLE.md) - Keep It Simple, Stupid - Mantenha simples

### 🔧 Configuração e Build

- [Build Seguro por Flavor](./BUILD_FLAVOR_AMBIENTES_SEGURO.md) - Configuração de ambientes e flavors
- [Monitoramento Datadog](./DATADOG_MONITORING.md) - Integração com Datadog para logs e analytics

### 🎨 Features e Integrações

- [Guia Completo NPS + Survicate](./NPS_SURVICATE.md) - Documentação completa de NPS com Survicate SDK ⭐

### 📖 Guias e Onboarding

- [Guia de Onboarding](./ONBOARDING.md) - Guia rápido para novos desenvolvedores
- [Guia Completo de Onboarding](./GUIA_COMPLETO_ONBOARDING.md) - Guia detalhado e aprofundado de onboarding
- [Testes Unitários](./TESTES.md) - Guia de testes e boas práticas
- [Restrições IA](./RESTRICOES_IA.md) - Diretrizes para uso de IA no projeto

### 📄 Documentação Geral

- [README do Projeto](../README.md) - Informações gerais, setup inicial e comandos básicos

---

## 🗂️ Outros Arquivos Úteis

- `lib/config/environment.dart` – Configuração tipada de ambiente
- `lib/config/config_provider.dart` – Provider singleton de config
- `lib/env/` – Arquivos de ambiente por flavor
- `.vscode/launch.json` – Configurações de execução por flavor
- `android/app/build.gradle` – Configuração de flavors Android

---

## 🔗 Links Externos

- [Flutter App Architecture Guide](https://docs.flutter.dev/app-architecture/guide)
- [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt/intro)
- [Dart Effective](https://dart.dev/guides/language/effective-dart)

---

## 📊 Estatísticas da Documentação

- **Total de Documentos**: 12 arquivos
- **Última Atualização**: 29 de outubro de 2025
- **Categorias**: 5 (Arquitetura, Configuração, Features, Onboarding, Geral)
- **Padrões Documentados**: Command Pattern, Result Pattern, DRY, KISS

---

## 🗺️ Mapa Visual da Documentação

```
📁 docs/
│
├── 🚀 INÍCIO RÁPIDO
│   ├── README.md (setup inicial)
│   ├── ONBOARDING.md (guia rápido)
│   └── GUIA_COMPLETO_ONBOARDING.md (guia detalhado)
│
├── 🏗️ ARQUITETURA & PADRÕES
│   ├── ARQUITETURA.md (Clean Architecture)
│   ├── DESING_PATTERNS.md (Command + Result Pattern)
│   ├── DRY_PRINCIPLE.md (Don't Repeat Yourself)
│   └── KISS_PRINCIPLE.md (Keep It Simple)
│
├── 🔧 CONFIGURAÇÃO & BUILD
│   ├── BUILD_FLAVOR_AMBIENTES_SEGURO.md (Flavors)
│   └── DATADOG_MONITORING.md (Logs & Analytics)
│
├── 🎨 FEATURES & INTEGRAÇÕES
│   └── NPS_SURVICATE.md (Guia Completo NPS + Survicate) ⭐ CONSOLIDADO
│
└── 📖 GUIAS & BOAS PRÁTICAS
    ├── TESTES.md (Testes unitários)
    └── RESTRICOES_IA.md (Uso de IA)
```

---

> **💡 Dica**: Use `Ctrl+F` ou `Cmd+F` para buscar rapidamente por tópicos específicos neste índice.
>
> Mantenha este índice atualizado conforme novos documentos forem criados.
