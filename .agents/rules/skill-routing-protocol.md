# Protocolo de Descoberta e Execução Autônoma de Skills

Este protocolo orienta o comportamento autônomo do agente de IA para o projeto **Escritório Virtual - Filtroamb**.

---

## 1. Princípio da Ação Orientada a Skills

Antes de planejar, documentar, desenhar arquitetura ou escrever código:
1. **Mapeamento de Habilidade**: Inspecione o diretório local de skills do projeto em `.agents/skills/` e identifique as skills especializadas aplicáveis ao domínio da tarefa.
2. **Leitura Prévia Obrigatória**: Leia o arquivo `SKILL.md` da skill identificada antes de iniciar a execução ou proposição de código.
3. **Aderência aos Padrões**: Siga estritamente as diretrizes, restrições e padrões de arquitetura descritos no `SKILL.md` de cada domínio.

---

## 2. Matriz de Roteamento por Domínio Técnico (Filtroamb HUB)

| Domínio da Tarefa | Skills Primárias a Consultar |
| :--- | :--- |
| **Planejamento & Sprints** | `concise-planning`, `writing-plans`, `executing-plans`, `planning-with-files` |
| **Arquitetura & C4 Model** | `c4-architecture-c4-architecture`, `c4-container`, `architecture-decision-records`, `docs-architect` |
| **Frontend Web (Next.js / Tailwind)** | `ui-ux-pro-max`, `frontend-design`, `tailwind-patterns`, `react-patterns` |
| **Aplicativo Mobile (React Native)** | `react-native-architecture`, `mobile-design`, `ui-ux-pro-max` |
| **Banco de Dados & Supabase** | `postgres-best-practices`, `claimable-postgres`, `drizzle-orm-expert`, `database-design` |
| **RAG & Busca Híbrida (PGVector + Neo4j)** | `rag-engineer`, `rag-implementation`, `embedding-strategies`, `hybrid-search-implementation` |
| **IA Localhost & Servidor de Visão** | `local-llm-expert`, `computer-vision-expert`, `agent-memory-systems` |
| **Integração Oracle ERP & Conectores** | `mcp-builder`, `mcp-tool-developer`, `auth-implementation-patterns` |
| **Automação & Processos Administrativos** | `n8n-workflow-patterns`, `workflow-orchestration-patterns` |
| **Treinamento & Adoção de Colaboradores** | `wiki-architect`, `wiki-onboarding`, `onboarding-psychologist`, `jobs-to-be-done-analyst` |
| **Testes & Validação** | `test-driven-development`, `lint-and-validate`, `systematic-debugging` |
| **Descoberta & Requisitos (fase atual)** | `brainstorming`, `rich-elicitation`, `idea-os`, `jobs-to-be-done-analyst`, `multi-agent-brainstorming` |
| **Modelo de Negócio & Escopo** | `osterwalder-canvas-architect`, `kotler-macro-analyzer`, `business-analyst`, `progressive-estimation` |
| **KPIs, Métricas & Painéis Interativos** | `kpi-dashboard-design`, `business-analyst`, `startup-metrics-framework`, `grafana-dashboards` |
| **Infra Híbrida (Vercel + Servidores Locais)** | `hybrid-cloud-networking`, `docker-expert`, `server-management`, `deployment-procedures` |
| **Observabilidade & Operação** | `prometheus-configuration`, `grafana-dashboards`, `server-management` |
| **Segurança, Acessos & Privacidade (LGPD)** | `auth-implementation-patterns`, `postgres-best-practices` (RLS), `logic-lens` |
| **Transações Distribuídas (ERP ↔ HUB)** | `saga-orchestration`, `workflow-orchestration-patterns`, `openapi-spec-generation` |
| **Documentação & Base de Conhecimento** | `documentation`, `readme`, `wiki-page-writer`, `docs-architect`, `openapi-spec-generation` |
| **Adoção, Onboarding & UX Comportamental** | `onboarding-psychologist`, `ux-persuasion-engineer`, `product-inventor` |
| **Orquestração de Agentes & Contexto** | `subagent-orchestrator`, `subagent-driven-development`, `context-window-management`, `prompt-caching`, `agent-memory-systems` |

---

## 3. Descoberta e Expansão de Novas Skills

Se uma nova demanda surgir sem cobertura completa nas skills instaladas em `.agents/skills/`:
1. O agente deve consultar o catálogo global (`C:\Users\USER\.gemini\config\skills/` ou catálogo do `agentic-awesome-skills`).
2. Identificar a skill mais aderente e sugerir ou copiar para `.agents/skills/`.
3. Notificar o desenvolvedor sobre a inclusão da nova capacidade no ecossistema.

---

## 4. Registro de Instalações

Catálogo global verificado: `C:\Users\USER\.gemini\config\skills` (1.453 skills disponíveis).
Catálogo local do projeto: `.agents/skills/` (100 skills instaladas).

**Instaladas em 25/08/2026** (estavam citadas na matriz mas ausentes do catálogo local):
`react-patterns`, `database-design`, `test-driven-development`, `lint-and-validate`, `systematic-debugging`.

**Candidatas mapeadas, ainda não instaladas** (importar sob demanda, quando a fase exigir):
`nextjs-app-router-patterns`, `nextjs-best-practices`, `nextjs-supabase-auth`, `privacy-by-design`,
`e2e-testing-patterns`, `observability-engineer`, `monorepo-architect`, `i18n-localization`,
`accessibility-compliance-accessibility-audit`, `whatsapp-cloud-api`.

**Sem cobertura no catálogo global** (exigem pesquisa/documentação própria): Neo4j / Cypher,
Oracle ERP e ERP Vision, Redis, LGPD, Scrum. Tratar via `deep-research` + `architecture-decision-records`.
