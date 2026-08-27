# AGENTS.md — localhost-sequential-thinking

Diretrizes para agentes de IA que utilizam ou contribuem com este repositório.

## O que é este servidor

O **localhost-sequential-thinking** é um servidor MCP local com memória vetorial persistente.
Ele permite que agentes de IA armazenem e recuperem planos, análises e raciocínios entre sessões,
usando **LanceDB** como banco vetorial e embeddings **offline** (`all-MiniLM-L6-v2`).

## Protocolo de Uso — Memória Persistente

O uso do MCP é **proativo e obrigatório** em todos os projetos que o utilizam.

### Início de sessão — sempre fazer:

1. Chamar `memory_search` com palavras-chave do tema atual para recuperar contexto relevante.
2. Se houver um plano em andamento, carregá-lo via `memory_search` ou `memory_list` antes
   de qualquer ação de codificação ou planejamento.

### Durante tarefas complexas — sempre fazer:

- Usar `sequentialthinking` para todo raciocínio de múltiplos passos.
  Cada thought é **salvo automaticamente** no LanceDB.
- Para planejamento: use `sequentialthinking` para o raciocínio e um arquivo Markdown
  para o plano textual — os dois se complementam.

### Encerramento de sessão ou conclusão de tarefa — sempre fazer:

Salvar plano, decisão ou resumo com `memory_store`:

| Tipo | Quando usar |
| :--- | :--- |
| `plan` | Plano de implementação em andamento ou concluído |
| `analysis` | Análise técnica, diagnóstico, comparação de alternativas |
| `tasklist` | Lista de próximas ações, pendências de sessão |
| `note` | Decisão arquitetural, contexto de negócio |
| `thought` | Raciocínio livre, hipóteses, brainstorming |

> [!IMPORTANT]
> Memórias **não são salvas automaticamente**. O agente deve chamar `memory_store` explicitamente
> ao encerrar qualquer trabalho relevante. Sessões sem encerramento formal perdem contexto.

### Regras de qualidade para memórias:

- **Títulos descritivos:** `"Decisão — LanceDB vs pgvector"`, não `"nota 1"`.
- **Tags semânticas:** sempre incluir área e status (ex: `["mcp", "setup", "concluido"]`).
- **sessionId:** use o ID da conversa ou task para agrupar memórias relacionadas.

## Padrões de Engenharia

- **Linguagem:** TypeScript (Node.js ≥ 18, ESM)
- **Build:** `npm run build` → `dist/`
- **Dados:** `data/` (excluído do git) — banco vetorial LanceDB + Markdown de memórias
- **Embeddings:** `all-MiniLM-L6-v2` via `@huggingface/transformers` (offline)
- **Protocolo:** MCP via stdio (`@modelcontextprotocol/sdk`)

## Contribuindo

1. Rode `bash setup.sh` após clonar.
2. Nunca commite a pasta `data/` (banco local, pessoal de cada desenvolvedor).
3. Nunca commite `node_modules/`.
4. Ao adicionar uma nova ferramenta MCP, documente-a no `README.md`.
5. Mantenha o servidor **100% offline** — nenhuma chamada a APIs externas.

## Segurança

> [!CAUTION]
> Este servidor não usa credenciais. Nunca adicione tokens, senhas ou strings de conexão
> nos arquivos de configuração (`.mcp.json`, `package.json`, etc.).
