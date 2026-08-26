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

## Gestão de Tarefas

Toda pendência do projeto segue o caminho `README.md` → `BACKLOG.md` → Jira, conforme a convenção de
rastreabilidade do [README §13.3](README.md#133-rastreabilidade-de-tarefas).

- **Antes de propor uma nova tarefa**, verifique se ela já existe no [BACKLOG.md](BACKLOG.md). Cada item tem um
  ID (`GP-`, `INF-`, `IA-`, `INT-`, `GOV-`, `REQ-`) que também é *label* e prefixo de título no Jira.
- **Ao criar uma tarefa no Jira**, use o formato `[ID] Título`, aplique o ID como label e cite no corpo o
  responsável, a prioridade MoSCoW, o esforço, a fase do roadmap e a seção do README que a originou.
- **Ao concluir uma tarefa**, atualize os três lugares: status no Jira, checkbox no `BACKLOG.md` e a seção
  correspondente do `README.md`.
- **Não invente responsáveis.** Enquanto as contas do Jira não existirem (GP-01), o responsável é **citado no
  corpo da tarefa**, nunca atribuído no campo.

## Segurança de Credenciais e MCP

> [!CAUTION]
> **Nunca grave segredos em texto puro em arquivos de configuração de MCP** — nem em `.mcp.json`, nem nos
> arquivos de perfil de qualquer harness. Auditoria de 26/08/2026 encontrou credenciais de sistemas internos
> expostas dessa forma; o saneamento está registrado em GOV-03.

- Credenciais vêm de **variáveis de ambiente ou cofre de segredos**; o arquivo de configuração apenas as
  referencia.
- Antes de versionar qualquer configuração de MCP, confirme que ela não contém usuário, senha, token ou string
  de conexão.
- Aplique **menor privilégio** ao usuário de banco de qualquer MCP que acesse dados corporativos — somente
  leitura, restrito às entidades necessárias.
- **Nunca replique o detalhe de uma exposição de credenciais em sistema externo** (ticket, e-mail, chat).
  Descreva o problema em alto nível e mantenha o inventário no repositório.
- Cada harness lê sua **própria** configuração de MCP. Um servidor habilitado no Gemini CLI não está disponível
  no Claude Code. Ao registrar um MCP, declare em qual harness ele foi habilitado.

## Protocolo de Memória e Sessão (MCP localhost-sequential-thinking)

O MCP `localhost-sequential-thinking` é uma **peça de memória persistente** do agente. Seu uso é
**obrigatório e proativo** em todas as sessões de trabalho neste repositório.

### Início de sessão — sempre fazer:

1. Chamar `memory_search` com palavras-chave do tema atual para recuperar planos, análises e decisões
   arquiteturais relevantes de sessões anteriores.
2. Se houver um plano em andamento para a tarefa, carregá-lo via `memory_search` ou `memory_list` antes
   de qualquer ação de codificação ou planejamento.

### Durante tarefas complexas — sempre fazer:

- Usar `sequentialthinking` para todo raciocínio de múltiplos passos, análise de impacto ou tomada de
  decisão arquitetural. Cada thought é salvo automaticamente no LanceDB.
- Para problemas que exijam planejamento: use `concise-planning` ou `writing-plans` **em conjunto** com
  `sequentialthinking` — o raciocínio fica no MCP; o plano textual fica em arquivo Markdown.

### Encerramento de sessão ou conclusão de tarefa — sempre fazer:

- Salvar plano atualizado, decisão arquitetural, resumo de sessão ou lista de próximas ações com
  `memory_store`. Use os tipos apropriados:

  | Tipo | Quando usar |
  | :--- | :--- |
  | `plan` | Plano de implementação em andamento ou concluído |
  | `analysis` | Análise técnica, diagnóstico de bug, comparação de alternativas |
  | `tasklist` | Lista de próximas ações, pendências de sessão |
  | `note` | Decisão arquitetural, contexto de negócio, instrução de harness |
  | `thought` | Raciocínio livre, hipóteses, brainstorming |

> [!IMPORTANT]
> Memórias não são salvas automaticamente. O agente **deve chamar `memory_store` explicitamente** ao
> encerrar qualquer trabalho relevante. Sessões sem encerramento formal perdem contexto.

### Regras de qualidade para memórias:

- **Títulos descritivos:** `"Decisão — Auth por Supabase vs. Clerk"`, não `"nota 1"`.
- **Tags semânticas:** sempre incluir área (`auth`, `mcp`, `frota`, `database`) e status (`em-andamento`,
  `concluido`, `bloqueado`).
- **sessionId:** use o identificador da conversa ou task quando disponível para agrupar memórias.

## Documentos de Referência

| Documento | Quando consultar |
| :--- | :--- |
| [README.md](README.md) | Visão geral, arquitetura, stack, roadmap e convenções |
| [PRD.md](PRD.md) | Requisitos por épico, Gherkin, ERD, matriz RICE e riscos |
| [BACKLOG.md](BACKLOG.md) | Pendências em aberto, responsáveis, prioridades e critérios de aceite |
| [frota.md](frota.md) | Ata da primeira reunião com o setor de Frota |
| [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md) | Matriz domínio → skills |
| [localhost-sequential-thinking/README.md](localhost-sequential-thinking/README.md) | Documentação do servidor MCP local (setup, ferramentas, dashboard) |
