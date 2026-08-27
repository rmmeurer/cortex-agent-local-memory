# Diretrizes e Regras Globais do Projeto

> **REGRAS OBRIGATÓRIAS A SEREM SEGUIDAS EM TODAS AS REQUISIÇÕES DO USUÁRIO**

---

## 1. Mapeamento e Recomendação de Skills por Contexto
- Em **todas as requisições**, o agente deve analisar a solicitação do usuário e **listar explicitamente as habilidades (skills) que fazem mais sentido para aquele contexto**.
- As skills sugeridas/utilizadas devem ser apresentadas de forma clara e com links diretos para a especificação do projeto.

---

## 2. Otimização de Tokens via Índice de Metadados (`SKILLS_SUMMARY.md`)
- Para economizar tokens e garantir alta eficiência, **o agente NUNCA deve ler todos os arquivos `SKILL.md` de uma só vez**.
- O agente deve consultar o arquivo de metadescrições concisas [`SKILLS_SUMMARY.md`](.agents/SKILLS_SUMMARY.md) (ou `skills_index.json`) para conhecer o propósito de cada skill com consumo mínimo de tokens.
- O agente deve abrir o arquivo `SKILL.md` completo **apenas** da skill específica que for acionada/necessária no momento da execução.

---

## 3. Origem e Download de Novas Skills
- **Repositório Oficial de Origem:** `https://github.com/sickn33/agentic-awesome-skills`
- **Instruções para o Agente em futuras adições de skills:**
  - Caso o usuário solicite uma nova skill não presente em [`skills`](.agents/skills), o agente deve instalá-la usando a CLI oficial:
    ```bash
    npx agentic-awesome-skills --antigravity --skills <nome-da-skill>
    ```
  - Após instalar uma nova skill, o agente deve reexecutar a atualização do índice [`SKILLS_SUMMARY.md`](.agents/SKILLS_SUMMARY.md) para manter o arquivo de metadados sincronizado.

---

## 4. Registro e Governança de Decisões Arquiteturais (ADRs)
- Sempre que houver uma mudança de arquitetura, escolha técnica relevante ou alteração de padrão no projeto, o agente deve propor ou criar um novo registro em [`docs/adrs/`](docs/adrs/).
- Novos ADRs devem seguir o modelo padrão [`0000-adr-template.md`](docs/adrs/0000-adr-template.md) com numeração sequencial (ex: `0003-título.md`).

---

## 5. Subsistema de Histórico de Tarefas (`.tasks/`) e Acesso On-Demand
- Relatórios, auditorias e checklists de tarefas executadas devem ser salvos em registros individuais em `.tasks/records/` (protegidos via `.gitignore`).
- **Acesso Estrito On-Demand:** O agente **NUNCA** deve ler a pasta `.tasks/records/` espontaneamente na inicialização da conversa.
- O agente só deve consultar o histórico se o usuário solicitar explicitamente. Nessas situações, o agente deve ler primeiro o índice conciso `.tasks/TASKS_SUMMARY.md` e abrir apenas o registro específico necessário.
