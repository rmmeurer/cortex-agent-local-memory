# 0003 — Subsistema de Histórico de Tarefas (Task Ledger) e Acesso On-Demand

* **Data:** 2026-08-26
* **Status:** Aceito
* **Decisores:** Time de Arquitetura de IA / Antigravity

---

## Contexto e Problema
Sessões de desenvolvimento com agentes de IA geram relatórios de tarefas, checklists e auditorias. Se esses arquivos ficarem soltos na raiz do projeto (ex: `task.md`), poluem a estrutura pública do repositório. Por outro lado, se forem apagados, o histórico legível por humanos é perdido.

Além disso, se o agente lesse todos os relatórios passados na inicialização da conversa, causaria um desperdício massivo de tokens.

## Alternativas Consideradas
* **Opção 1 (Arquivos soltos na raiz):** Manter `task.md` na raiz (causa poluição visual do template).
* **Opção 2 (Exclusão total):** Apagar os checklists ao fim de cada sessão (perde o histórico para auditoria humana).
* **Opção 3 (Subsistema `.tasks/` com `.gitignore` e `TASKS_SUMMARY.md`):** Salvar os relatórios em `.tasks/records/` (ignorado no git), expor um índice conciso `.tasks/TASKS_SUMMARY.md` com chunks de metadados, e proibir a leitura automática pelo agente (acesso estrito *On-Demand*).

## Decisão Escolhida
Adotou-se a **Opção 3**. O repositório passa a ter o subsistema `.tasks/` estruturado em dois níveis (índice público/rastreado `TASKS_SUMMARY.md` + registros locais `records/`).

## Consequências
### Positivas
* **Raiz Limpa:** Nenhum arquivo temporário ou checklist residual fica na raiz do repositório.
* **Privacidade & Git Limpo:** Os relatórios em `.tasks/records/` são ignorados no `.gitignore` por padrão.
* **Economia Extrema de Tokens:** O agente lê apenas o `.tasks/TASKS_SUMMARY.md` quando o usuário solicita o histórico de tarefas.

### Riscos ou Trade-offs
* O agente deve manter a disciplina de registrar o resumo da nova tarefa no `.tasks/TASKS_SUMMARY.md` ao criar um novo registro em `records/`.
