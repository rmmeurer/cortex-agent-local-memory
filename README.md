# 🚀 Repositório Template — Agente de IA com MCP Persistente

Um repositório template de alto desempenho projetado para acelerar o desenvolvimento de novos projetos com **Agentes de IA**, integrando **Servidor MCP Local de Memória Persistente**, **Catálogo de Skills**, **Governança de ADRs** e **Subsistema de Histórico de Tarefas**.

---

## 🏛️ Arquitetura do Template

Este template está estruturado em 4 Camadas de Inteligência Modulares:

```text
.
├── .agents/                      <-- Central de Inteligência do Agente
│   ├── AGENTS.md                 <-- Diretrizes e Regras Globais de Conduta
│   ├── SKILLS_SUMMARY.md         <-- Índice de Metadados de Baixo Consumo de Token
│   └── skills/                   <-- Catálogo de 46+ Skills Pré-Instaladas
│
├── mcp-sequential-thinking/      <-- Servidor MCP Local com Memória Persistente
│   ├── src/                      <-- Código TypeScript do Servidor MCP
│   ├── data/                     <-- Banco Vetorial LanceDB (100% Offline e Privado)
│   └── dist/                     <-- Executável do Servidor MCP
│
├── docs/adrs/                    <-- Registros de Decisões Arquiteturais (ADRs)
│   ├── 0000-adr-template.md      <-- Template Padrão de ADR
│   └── 0001-...                  <-- ADRs da Arquitetura do Projeto
│
├── .tasks/                       <-- Subsistema Task Ledger (Histórico Local)
│   ├── TASKS_SUMMARY.md          <-- Sumário de Metadados em Chunks
│   └── records/                  <-- Registros Individuais de Tarefas (Git-Ignored)
│
├── .mcp.json                     <-- Configuração MCP (Claude Code, Gemini CLI, Cursor)
└── setup.sh                      <-- Script de Onboarding em 1 Comando
```

---

## ⚡ Quick Start (Setup em 1 Comando)

Para clonar e inicializar um novo projeto a partir deste template:

```bash
# 1. Clonar o repositório
git clone <sua-url-do-repositorio> meu-novo-projeto
cd meu-novo-projeto

# 2. Executar o setup completo (compila o MCP, verifica skills, ADRs e histórico)
bash setup.sh
```

---

## 🧰 Recursos Nativos para o Agente de IA

Ao abrir este projeto em assistentes de IA (como Claude Code, Gemini CLI / Antigravity, Cursor, VS Code):

1. **Memória Persistente (MCP Local):** O servidor MCP `localhost-sequential-thinking` é carregado automaticamente via `.mcp.json`, fornecendo memória vetorial LanceDB offline e raciocínio encadeado (`sequentialthinking`).
2. **Uso Eficiente de Tokens:** O agente consulta o índice [`SKILLS_SUMMARY.md`](.agents/SKILLS_SUMMARY.md) em caminhos relativos, abrindo o `SKILL.md` completo apenas da habilidade necessária.
3. **Mapeamento de Skills:** O agente lista explicitamente as habilidades relevantes para cada solicitação do usuário.
4. **Governança de ADRs:** Mudanças de padrão técnico exigem a criação de um novo registro em [`docs/adrs/`](docs/adrs/).
5. **Histórico On-Demand (`.tasks/`):** O histórico de tarefas fica preservado em Markdown local sem poluir a raiz ou estourar a janela de contexto.

---

## 📄 Licença

MIT License. Liberto para uso e modificação em novos projetos.
