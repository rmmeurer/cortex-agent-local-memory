# AGENTS.md — Escritório Virtual Filtroamb

Diretrizes gerais para agentes de IA atuando neste repositório.

## Protocolo de Execução e Uso de Skills

1. **Consulta Autônoma de Skills**: Antes de executar qualquer tarefa (planejamento, codificação, refatoração, documentação, RAG, design), consulte o catálogo local de skills em `.agents/skills/`.
2. **Padrões de Engenharia**:
   - **Frontend Web**: Next.js 15 (App Router), React 19, Tailwind CSS v4, interfaces ricas com alto padrão estético (`ui-ux-pro-max`, `frontend-design`).
   - **Mobile**: React Native (*em fase de estudos, planejamento e exploração do ecossistema, stack completa a definir*) com arquitetura limpa (`react-native-architecture`, `mobile-design`).
   - **Banco de Dados**: Supabase / Postgres com PGVector, schemas tipados com Drizzle ORM e Row-Level-Security estrito (`postgres-best-practices`, `drizzle-orm-expert`).
   - **Inteligência Artificial & RAG**: RAG híbrido (Vetores + Grafo Neo4j), modelos locais em servidores on-premise (`rag-engineer`, `local-llm-expert`, `computer-vision-expert`).
   - **Integrações & ERP**: Protocolo MCP para conexões seguras com ERP Vision e sistemas internos (`mcp-builder`).
   - **Planejamento**: Sempre produza ou siga planos estruturados para tarefas não triviais (`concise-planning`, `writing-plans`).
3. **Regras de Projeto**: Consulte detalhadamente as regras em `.agents/rules/` para diretrizes específicas de cada fluxo.
