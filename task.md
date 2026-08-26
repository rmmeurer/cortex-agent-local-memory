# Task Checklist — Melhorias no repositório `localhost-sequential-thinking`

- [x] **Tarefa 0 — Planejamento Inicial**
  - [x] Ler prompt por completo
  - [x] Executar `sequentialthinking` para decomposição e dependências
  - [x] Inspecionar `package.json`, `src/index.ts`, `README.md`, `.gitignore`, `dist/`
  - [x] Criar `task.md` e `implementation_plan.md`

- [x] **Tarefa 1 — Criar `setup.sh`**
  - [x] Criar `setup.sh` com tratamento de versão Node >= 18, `npm install` e `npm run build`
  - [x] Conceder permissão de execução (`chmod +x setup.sh`)
  - [x] Testar a execução do `setup.sh`

- [x] **Tarefa 2 — Criar `.mcp.json`**
  - [x] Criar `.mcp.json` apontando para `./dist/index.js` e com `DATA_DIR: "./data"` (sem segredos)

- [x] **Tarefa 3 — Criar `AGENTS.md`**
  - [x] Criar `AGENTS.md` descrevendo o protocolo formal de uso proativo da memória vetorial (memory_search -> sequentialthinking -> memory_store)

- [x] **Tarefa 4 — Atualizar `README.md`**
  - [x] Adicionar tabela "Configuração por Harness" (Claude Code, Gemini CLI, Cursor/VS Code) na seção `## ⚙️ Configuration (MCP Clients)`
  - [x] Adicionar subseção "Setup rápido (novos desenvolvedores)"

- [x] **Critérios de Aceite & Commit Final**
  - [x] Validar arquivos criados e executabilidade do `setup.sh`
  - [x] Verificar se nenhum dado local (`data/`, `node_modules/`) foi adicionado ao git
  - [x] Realizar commit git com a mensagem padronizada
