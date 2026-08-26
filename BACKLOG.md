---
project: Escritório Virtual Filtroamb
task: Backlog de Pendências e Pontos em Aberto
version: 1.2.0
developer: Rodrigo Machado Meurer
requester: Denilson de Souza e Graziela de Souza
sector: Administrativo
collaborators: Nilson Gama, Jairo, Alex, Victor, Manu, Rodrigo Meurer
date: 26/08/2026
---

# Backlog de Pendências — EVF

> Consolidação de **todas** as questões em aberto, tarefas pendentes, itens em análise, em planejamento e em
> orçamento identificadas no [README.md](README.md), convertidas em tarefas acionáveis com contexto,
> responsável, prioridade e critérios de aceite.

---

## Como ler este documento

### Legenda de status

| Ícone | Status | Significado |
| :-: | :--- | :--- |
| 🔴 | **Pendente** | Não iniciado, sem bloqueio conhecido |
| 🟡 | **Em análise** | Em avaliação técnica ou de viabilidade |
| 🔵 | **Em planejamento** | Definição de abordagem em curso |
| 💰 | **Em orçamento** | Depende de cotação / aprovação de investimento |
| ⏳ | **Aguardando terceiro** | Bloqueado por fornecedor ou área externa |
| ✅ | **Resolvido** | Fechado — mantido para rastreabilidade |

### Legenda de prioridade (MoSCoW — alinhada ao PRD §7)

🔴 **Must Have** · 🟡 **Should Have** · 🟢 **Could Have** · ⚪ **Won't Have (agora)**

### Convenções

- **Esforço:** camisa (XS · S · M · L) — estimativa relativa, não compromisso de prazo.
- **Origem:** seção exata do README (ou documento) que originou a tarefa. Todo item é rastreável à fonte.
- **Fase:** fase do roadmap ([README §14](README.md#14-roadmap-por-fases)) em que a tarefa deve ser concluída.
- Itens marcados **(derivado)** não estão escritos literalmente no README — foram inferidos de uma lacuna
  explícita do documento e estão sinalizados para validação do time.

---

## 1. Quadro Consolidado

**38 tarefas** abertas, distribuídas em 6 blocos.

### Bloco A — Governança e Gestão do Projeto

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| GP-01 | Criar contas no Jira para toda a equipe | §15.2 | 🔴 | Equipe | 🔴 | 0 |
| GP-02 | Criar repositórios no GitHub (web e mobile) | §15.2 · §16.2 | 🔴 | Equipe TI | 🔴 | 0 |
| GP-03 | Vincular contas da equipe ao projeto no GitHub | §15.2 | 🔴 | Equipe TI | 🔴 | 0 |
| GP-04 | Configurar quadro Scrum no Jira (sprints de 15 dias) | §16.6 · §11.1 | 🔴 | Equipe TI | 🔴 | 0 |
| GP-05 | Definir papéis de Product Owner e Scrum Master *(derivado)* | §11.1 · §11.2 | 🔵 | Direção / TI | 🟡 | 0 |
| GP-06 | Concluir a tarefa "Escopo Inicial do Projeto EVF" | §4.2 | 🔵 | Rodrigo | 🔴 | 0 |
| GP-07 | Validar PRD com Victor e Manu | §15.2 | 🔴 | Rodrigo / Victor / Manu | 🔴 | 0 |
| GP-08 | Validar o roadmap de fases com os solicitantes | §14 | 🔵 | Rodrigo / Direção | 🔴 | 0 |
| GP-09 | Atribuir responsáveis às tarefas sem dono | §15.2 | 🔴 | Coordenação TI | 🔴 | 0 |
| GP-10 | Customizar o Harness com a identidade visual Filtroamb | §15.2 · §17 | 🔴 | Rodrigo | 🟡 | 0 |
| GP-11 | Definir critérios de sucesso e KPIs do EVF | §16.5 | 🔵 | Nilson / Alex | 🟡 | 1→4 |
| GP-12 | Rodada de descoberta com os demais setores | §3 | 🔵 | Rodrigo / Equipe TI | 🟡 | 0→2 |
| GP-13 | Instalar skills candidatas sob demanda | §12.2 | 🔴 | Rodrigo | 🟢 | 0→3 |

### Bloco B — Infraestrutura, Ambientes e Entrega

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| INF-01 | Definir estratégia de ambientes (dev / homologação / produção) | §7.3 | 🔴 | Jairo | 🔴 | 1 |
| INF-02 | Definir versionamento e migrações de banco de dados | §7.3 | 🔴 | Jairo / Alex | 🔴 | 1 |
| INF-03 | Definir o pipeline de CI/CD | §7.3 | 🔴 | Jairo | 🔴 | 1 |
| INF-04 | Fechar a stack completa do app mobile (React Native) | §6.1 · AGENTS.md | 🟡 | Equipe TI | 🔴 | 1 |
| INF-05 | Registrar as decisões arquiteturais já assumidas como ADRs | §5.1 | 🔴 | Rodrigo / Jairo | 🟡 | 0 |

### Bloco C — Camada de Inteligência Artificial

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| IA-01 | Concluir a arquitetura da camada de IA | §8.1 | 🔵 | Equipe TI | 🔴 | 1→3 |
| IA-02 | Orçamento e upgrade de hardware do servidor local | §8.1 · §16.4 | 💰 | Jairo | 🔴 | 1 |
| IA-03 | Definir os modelos de LLM a serem utilizados | §16.4 | 🟡 | Equipe TI | 🔴 | 1 |
| IA-04 | Homologar o Ollama como runtime de inferência local | §9 | 🟡 | Jairo | 🟡 | 1 |

### Bloco D — Integrações e MCP

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| INT-01 | Implementar o MCP Supabase | §8.5 | 🔴 | Jairo | 🟡 | 1 |
| INT-02 | Implementar o MCP n8n | §8.5 | 🔴 | Jairo | 🟡 | 2 |
| INT-03 | Auditar, documentar e portar o MCP do ERP Vision para o Claude Code | §8.5 · §9 | 🟡 | Jairo | 🔴 | 1→3 |
| INT-04 | Solicitar a API atualizada do SASCAR | §9 · §15.2 | ⏳ | Victor → Tony | 🟡 | 1→3 |
| INT-05 | Padronizar a especificação de integrações em OpenAPI | §9 | 🔴 | Jairo / Alex | 🟢 | 2 |

### Bloco E — Segurança, Privacidade e LGPD

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| GOV-01 | Elaborar a política formal de LGPD | §10 · §16.3 | 🔵 | A definir | 🔴 | 1 |
| GOV-02 | Definir o modelo de auditoria e rastreabilidade | §10 | 🔴 | Jairo / Alex | 🔴 | 1 |
| GOV-03 | Sanear credenciais em texto puro nas configurações de MCP | Auditoria 26/08 | 🔴 | Jairo | 🔴 | 0 |

### Bloco F — Requisitos Setoriais

| ID | Tarefa | Origem | Status | Responsável | Prior. | Fase |
| :-- | :--- | :--- | :-: | :--- | :-: | :-: |
| REQ-01 | Levantar requisitos do Checklist de Veículos | §4.1 · §15.2 | 🔴 | Victor | 🔴 | 0→2 |
| REQ-02 | Levantar requisitos do Controle de Manutenção | §4.1 | 🔴 | Victor | 🟡 | 0→4 |
| REQ-03 | Detalhar o Mapa de Oficinas Credenciadas | §4.1 · §15.2 | 🔴 | Victor | 🟡 | 0→4 |
| REQ-04 | Levantar requisitos do Sistema da Portaria | §4.1 · §15.2 | 🔴 | Manu | 🔴 | 0→2 |
| REQ-05 | Avaliar o aplicativo existente de Almoxarifado | §4.1 · §15.2 | 🟡 | Victor | 🟡 | 0→4 |
| REQ-06 | Diagnosticar o cenário atual do EXP e plano de migração | §4.1 · §9 · §15.2 | 🔴 | A definir | 🔴 | 0→4 |
| REQ-07 | Estruturar o módulo de Treinamentos | §15.2 | 🔴 | A definir | ⚪ | 4 |
| REQ-08 | Definir os POPs a publicar na Área do Colaborador | §15.2 | 🔴 | A definir | 🟡 | 2 |

---

## 2. Bloco A — Governança e Gestão do Projeto

### GP-01 · Criar contas no Jira para toda a equipe

**Origem:** README §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Equipe (cada membro informa o e-mail) — **Prioridade:** 🔴 Must — **Esforço:** XS — **Fase:** 0 — **Bloqueia:** GP-04, GP-06

O projeto já existe no Jira e o MCP Jira está configurado, mas os membros ainda não têm acesso. Sem contas, o backlog não sai do documento e as cerimônias definidas em §16.6 não têm onde acontecer.

**Critérios de aceite**
- [ ] E-mails de Nilson, Jairo, Alex, Victor, Manu e Rodrigo coletados.
- [ ] Todos convidados ao projeto EVF no Jira com licença ativa.
- [ ] Cada membro confirmou o primeiro login.

---

### GP-02 · Criar repositórios no GitHub (web e mobile)

**Origem:** README §15.2 · §16 item 2 — **Status:** 🔴 Pendente — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** S — **Fase:** 0 — **Bloqueia:** GP-03, INF-03

O ponto §16.2 já decidiu por **repositórios separados** para web e mobile. Este vault é apenas documentação (§12) — nenhuma linha de código existe ainda.

**Critérios de aceite**
- [ ] Repositório `evf-web` criado (Next.js 15 / React 19 / Tailwind v4 / TypeScript).
- [ ] Repositório `evf-mobile` criado (React Native — ver INF-04).
- [ ] Ambos com README inicial, `.gitignore`, licença interna e branch protection na `main`.
- [ ] Convenção de branches e de commits definida e documentada.

---

### GP-03 · Vincular contas da equipe ao projeto no GitHub

**Origem:** README §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** XS — **Fase:** 0 — **Depende de:** GP-02

**Critérios de aceite**
- [ ] Todos os membros adicionados à organização/repositórios com o papel correto.
- [ ] Permissões de revisão e merge definidas por papel.
- [ ] 2FA obrigatório habilitado na organização.

---

### GP-04 · Configurar quadro Scrum no Jira (sprints de 15 dias)

**Origem:** README §16 item 6 · §11.1 — **Status:** 🔴 Pendente — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** S — **Fase:** 0 — **Depende de:** GP-01

A cadência já está **definida** em §16.6 (reunião semanal de alinhamento, sprints de 15 dias, demandas levantadas junto aos setores). Falta materializar isso na ferramenta.

**Critérios de aceite**
- [ ] Board Scrum criado com sprints de 15 dias configuradas.
- [ ] Épicos EP01–EP08 do [PRD.md](PRD.md) §3 criados no Jira.
- [ ] Fluxo de status e definição de pronto (DoD) acordados com o time.
- [ ] Reunião semanal de alinhamento e as cerimônias de sprint agendadas no calendário.

---

### GP-05 · Definir papéis de Product Owner e Scrum Master *(derivado)*

**Origem:** README §11.1 · §11.2 — **Status:** 🔵 Em planejamento — **Responsável:** Direção / Coordenação TI — **Prioridade:** 🟡 Should — **Esforço:** XS — **Fase:** 0

§11.1 adota **Scrum**, mas a tabela de papéis em §11.2 não nomeia Product Owner nem Scrum Master. Sem PO, a priorização do backlog e o aceite das entregas ficam sem dono formal — e várias tarefas desta lista já estão com responsável "A definir" (ver GP-09).

**Critérios de aceite**
- [ ] PO e Scrum Master nomeados e comunicados ao time.
- [ ] §11.2 do README atualizada com os papéis.
- [ ] Responsabilidades de priorização e aceite formalizadas.

---

### GP-06 · Concluir a tarefa "Escopo Inicial do Projeto EVF"

**Origem:** README §4.2 — **Status:** 🔵 Em planejamento — **Responsável:** Rodrigo — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 0 — **Bloqueia:** GP-08

O README registra que "o escopo formal está em elaboração na tarefa *Escopo Inicial do Projeto EVF* (Jira)". §14 afirma que prazos e conteúdo das fases **dependem** desse escopo — é a tarefa que destrava o sequenciamento.

**Critérios de aceite**
- [ ] Escopo incluído e fora de escopo formalizados (base: README §4.1 e §4.2).
- [ ] Escopo referenciado aos épicos e à matriz RICE do [PRD.md](PRD.md) §7.
- [ ] Aprovado pelos solicitantes (Denilson e Graziela).
- [ ] Tarefa fechada no Jira e README §4.2 atualizado.

---

### GP-07 · Validar PRD com Victor e Manu

**Origem:** README §15.2 — **Status:** 🔴 Pendente — **Responsável:** Rodrigo / Victor / Manu — **Prioridade:** 🔴 Must — **Esforço:** S — **Fase:** 0 — **Bloqueia:** REQ-01, REQ-02, REQ-04

Validação dos épicos de Checklist, Manutenção e Portaria com quem conhece a operação, antes de qualquer implementação.

**Critérios de aceite**
- [ ] Reunião de validação realizada com Victor e Manu.
- [ ] Divergências e ajustes registrados no [PRD.md](PRD.md).
- [ ] Critérios de aceite em Gherkin dos épicos 03 e 05 confirmados pelos setores.

---

### GP-08 · Validar o roadmap de fases com os solicitantes

**Origem:** README §14 — **Status:** 🔵 Em planejamento — **Responsável:** Rodrigo / Direção — **Prioridade:** 🔴 Must — **Esforço:** S — **Fase:** 0 — **Depende de:** GP-06

O próprio README alerta: *"As fases acima são uma proposta de sequenciamento, ainda não validada com os solicitantes."* O cronograma Gantt do [PRD.md](PRD.md) §9 parte de 01/09/2026 e depende dessa validação.

**Critérios de aceite**
- [ ] Fases 0 a 4 apresentadas a Denilson e Graziela.
- [ ] Sequenciamento e expectativa de prazo acordados.
- [ ] Gantt do PRD §9 reconciliado com o que foi acordado.
- [ ] README §14 atualizado, removendo a ressalva de "não validado".

---

### GP-09 · Atribuir responsáveis às tarefas sem dono

**Origem:** README §15.2 — **Status:** 🔴 Pendente — **Responsável:** Coordenação TI (ou PO, ver GP-05) — **Prioridade:** 🔴 Must — **Esforço:** XS — **Fase:** 0

Cinco tarefas da tabela §15.2 estão com responsável **"A definir"**: diagnóstico do EXP, mapa de oficinas, módulo de treinamentos, definição de POPs — além da política de LGPD (§16.3). Tarefa sem dono não avança entre sprints.

**Critérios de aceite**
- [ ] REQ-03, REQ-06, REQ-07, REQ-08 e GOV-01 com responsável nomeado.
- [ ] README §15.2 atualizado sem nenhum "A definir" na coluna de responsável.

---

### GP-10 · Customizar o Harness com a identidade visual Filtroamb

**Origem:** README §15.2 · §17 (Glossário) · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Rodrigo — **Prioridade:** 🟡 Should — **Esforço:** M — **Fase:** 0

Ambiente de execução dos agentes de IA a ser customizado com informações e identidade visual da empresa. Skills aplicáveis pela matriz: `ui-ux-pro-max`, `frontend-design`.

**Critérios de aceite**
- [ ] Identidade visual (logo, paleta, tipografia) aplicada ao Harness.
- [ ] Contexto institucional da Filtroamb carregado no ambiente.
- [ ] Validado com a equipe que usa o ambiente no dia a dia.

---

### GP-11 · Definir critérios de sucesso e KPIs do EVF

**Origem:** README §16 item 5 — **Status:** 🔵 Progressivo — **Responsável:** Nilson / Alex — **Prioridade:** 🟡 Should — **Esforço:** M — **Fase:** 1 → 4

§16.5 decidiu tratar KPIs de forma **progressiva**: "com mais informações reais, melhores serão os critérios definidos". O [PRD.md](PRD.md) §1 já traz NSM e OKRs — a tarefa é confirmá-los contra dados reais assim que os primeiros módulos estiverem em produção, e instrumentar a coleta.

**Critérios de aceite**
- [ ] NSM e OKRs do PRD §1 revisados com dados reais após a Fase 2.
- [ ] Baseline medida antes de cada módulo entrar em produção.
- [ ] Instrumentação de coleta definida (skills: `kpi-dashboard-design`, `startup-metrics-framework`).
- [ ] Revisão dos KPIs incluída como ponto fixo da revisão de sprint.

---

### GP-12 · Rodada de descoberta com os demais setores

**Origem:** README §3 — **Status:** 🔵 Em planejamento — **Responsável:** Rodrigo / Equipe TI — **Prioridade:** 🟡 Should — **Esforço:** L — **Fase:** 0 → 2

§3 lista **22 setores** a serem contemplados, mas o detalhamento setorial está declaradamente "em fase de levantamento de requisitos" — só Frota ([frota.md](frota.md)) e, parcialmente, Portaria têm ata. Sem esse levantamento, as Fases 3 e 4 não têm insumo.

**Critérios de aceite**
- [ ] Cronograma de entrevistas por setor definido e comunicado.
- [ ] Uma ata por setor no vault, no padrão de §13.2 (`# Context` + `## Lista de tarefas`).
- [ ] Demandas priorizadas por RICE e incorporadas ao PRD §7.
- [ ] Skills da matriz aplicadas: `rich-elicitation`, `jobs-to-be-done-analyst`, `brainstorming`.

---

### GP-13 · Instalar skills candidatas sob demanda

**Origem:** README §12.2 · `.agents/rules/skill-routing-protocol.md` §4 — **Status:** 🔴 Pendente — **Responsável:** Rodrigo — **Prioridade:** 🟢 Could — **Esforço:** S — **Fase:** 0 → 3

Dez skills estão mapeadas na matriz mas **ausentes** do catálogo local: `nextjs-app-router-patterns`, `nextjs-best-practices`, `nextjs-supabase-auth`, `privacy-by-design`, `e2e-testing-patterns`, `observability-engineer`, `monorepo-architect`, `i18n-localization`, `accessibility-compliance-accessibility-audit`, `whatsapp-cloud-api`.

**Critérios de aceite**
- [ ] Skills de Next.js/Supabase instaladas antes do início da Fase 1.
- [ ] `privacy-by-design` instalada antes de GOV-01.
- [ ] Registro de instalação atualizado no `skill-routing-protocol.md` §4.
- [ ] Lacunas sem cobertura (Neo4j/Cypher, ERP Vision, Redis, LGPD, Scrum) tratadas via `deep-research` + ADR.

---

## 3. Bloco B — Infraestrutura, Ambientes e Entrega

> ⚠️ Os três primeiros itens deste bloco são **bloqueadores explícitos**. README §7.3: *"A estratégia de ambientes,
> o versionamento de banco e o pipeline de CI/CD ainda não foram definidos e devem ser tratados antes do início
> da implementação."*

### INF-01 · Definir estratégia de ambientes (dev / homologação / produção)

**Origem:** README §7.3 — **Status:** 🔴 Pendente — **Responsável:** Jairo — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Bloqueia:** início da implementação

Os três ambientes estão com situação **"A definir"** na tabela §7.3. Envolve decidir como Vercel (web), VPS Oracle (serviços) e servidores on-premise (modelos) se separam por ambiente.

**Critérios de aceite**
- [ ] Topologia dos três ambientes definida para as camadas pública, autogerida e on-premise.
- [ ] Estratégia de dados de homologação definida (dados sintéticos ou anonimizados — ver GOV-01).
- [ ] Gestão de segredos e variáveis por ambiente definida.
- [ ] Decisão registrada como ADR (§5.1) e §7.3 do README atualizada.

---

### INF-02 · Definir versionamento e migrações de banco de dados

**Origem:** README §7.3 — **Status:** 🔴 Pendente — **Responsável:** Jairo / Alex — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Bloqueia:** início da implementação

A stack já define **Drizzle ORM** com "schemas tipados e migrações versionadas" (§6.1) e Supabase self-hosted. Falta o processo: quem gera, quem revisa, como se promove entre ambientes e como se reverte.

**Critérios de aceite**
- [ ] Fluxo de criação, revisão e promoção de migrações documentado.
- [ ] Estratégia de rollback e de backup/restore definida.
- [ ] Convenção de nomenclatura e versionamento de schema definida.
- [ ] Política de RLS versionada junto do schema (§10).
- [ ] Skills consultadas: `drizzle-orm-expert`, `postgres-best-practices`, `database-design`.

---

### INF-03 · Definir o pipeline de CI/CD

**Origem:** README §7.3 — **Status:** 🔴 Pendente — **Responsável:** Jairo — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Depende de:** GP-02, INF-01

Deploy contínuo do web via Vercel a partir do GitHub (§7.2) e publicação dos serviços autogeridos via Portainer/Traefik na VPS.

**Critérios de aceite**
- [ ] Pipeline de build, lint, teste e deploy definido para web, mobile e serviços.
- [ ] Gates de qualidade acordados (skills `lint-and-validate`, `test-driven-development`).
- [ ] Promoção entre ambientes automatizada e auditável.
- [ ] Decisão registrada como ADR.

---

### INF-04 · Fechar a stack completa do app mobile (React Native)

**Origem:** README §6.1 · [AGENTS.md](AGENTS.md) — **Status:** 🟡 Em análise — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Bloqueia:** GP-02 (repo mobile), REQ-01

§6.1 marca o mobile como *"em fase de estudos e planejamento — stack completa a definir"*. É crítico: §2.2 define mobile como "cidadão de primeira classe" e o risco **R1** do [PRD.md](PRD.md) §8 exige arquitetura **offline-first** com SQLite local e retry em background — decisão que precisa entrar na escolha da stack.

**Critérios de aceite**
- [ ] Definidos: Expo vs. bare, navegação, estado, camada offline/sync e build/distribuição.
- [ ] Requisito offline-first (risco R1) contemplado na arquitetura escolhida.
- [ ] Decisão registrada como ADR e §6.1 do README atualizada.
- [ ] Skills consultadas: `react-native-architecture`, `mobile-design`.

---

### INF-05 · Registrar as decisões arquiteturais já assumidas como ADRs

**Origem:** README §5.1 · §13.2 — **Status:** 🔴 Pendente — **Responsável:** Rodrigo / Jairo — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 0

§5.1 determina que decisões relevantes sejam registradas como ADRs, mas as **cinco decisões já assumidas** (Supabase self-hosted, RAG híbrido, MCP como protocolo, Vercel + VPS, modelos locais) existem apenas como linhas de tabela, sem racional formal, alternativas descartadas ou consequências.

**Critérios de aceite**
- [ ] Diretório `.agents/adr/` (ou equivalente) criado com template.
- [ ] ADR-001 a ADR-005 escritos para as cinco decisões da tabela §5.1.
- [ ] Skill `architecture-decision-records` aplicada.
- [ ] README §5.1 passa a apontar para os ADRs.

---

## 4. Bloco C — Camada de Inteligência Artificial

### IA-01 · Concluir a arquitetura da camada de IA

**Origem:** README §8.1 — **Status:** 🔵 Em planejamento — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** L — **Fase:** 1 → 3

§8.1 informa que *"a equipe está desenvolvendo a arquitetura da camada de IA"*. Abrange o RAG híbrido (§8.4), os agentes e MCP (§8.5) e a segurança de dados sensíveis (§8.3).

**Critérios de aceite**
- [ ] Arquitetura documentada (C4 container/component) cobrindo PGVector, Neo4j, Redis e Ollama.
- [ ] Pipeline de ingestão e de embeddings especificado.
- [ ] Estratégia de fallback do GraphRAG definida — risco **R4** do PRD §8 exige recusa quando similaridade < 82%.
- [ ] Fronteira de dados definida: o que jamais sai da rede corporativa (§8.3).
- [ ] Skills consultadas: `rag-engineer`, `hybrid-search-implementation`, `embedding-strategies`, `agent-memory-systems`.

---

### IA-02 · Orçamento e upgrade de hardware do servidor local

**Origem:** README §8.1 · §16 item 4 — **Status:** 💰 Em orçamento — **Responsável:** Jairo — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Bloqueia:** IA-03, IA-04

Um dos servidores locais destinados a executar os modelos próprios está **em fase de orçamento de upgrade de hardware**. É o item que sustenta toda a promessa de soberania de dados de §8.3 — sem capacidade de inferência local, dados sensíveis não têm onde rodar.

**Critérios de aceite**
- [ ] Requisitos de hardware dimensionados a partir dos modelos candidatos (ver IA-03).
- [ ] Ao menos três cotações levantadas e comparadas.
- [ ] Investimento aprovado pela direção.
- [ ] Compra, instalação e homologação do servidor concluídas.

---

### IA-03 · Definir os modelos de LLM a serem utilizados

**Origem:** README §16 item 4 — **Status:** 🟡 Em análise — **Responsável:** Equipe TI — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Relacionado a:** IA-02, IA-04

§16.4 registra explicitamente: *"Modelos de LLM ainda não foram definidos."* A escolha determina o dimensionamento do hardware (IA-02) — e vice-versa; tratar as duas em conjunto.

**Critérios de aceite**
- [ ] Modelos candidatos avaliados por qualidade em pt-BR, latência, footprint de VRAM e licença de uso comercial.
- [ ] Benchmark executado com casos reais da operação (POPs, checklists).
- [ ] Modelos escolhidos por tipo de carga (geração, embeddings, visão).
- [ ] Decisão registrada como ADR e §16.4 do README atualizada.
- [ ] Skill `local-llm-expert` aplicada.

---

### IA-04 · Homologar o Ollama como runtime de inferência local

**Origem:** README §9 (situação: "Em análise") · §8.1 — **Status:** 🟡 Em análise — **Responsável:** Jairo — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 1 — **Depende de:** IA-02, IA-03

O Ollama consta em §8.1 como o runtime previsto, mas a tabela de integrações §9 ainda o classifica como "Em análise" — a homologação formal está pendente.

**Critérios de aceite**
- [ ] Ollama instalado e validado no servidor on-premise.
- [ ] Testes de carga e de concorrência executados com os modelos de IA-03.
- [ ] Exposição segura à rede corporativa definida (sem saída para a internet).
- [ ] Status em §9 do README atualizado de "Em análise" para "Concluído".

---

## 5. Bloco D — Integrações e MCP

### INT-01 · Implementar o MCP Supabase

**Origem:** README §8.5 ("Falta implementar") — **Status:** 🔴 Pendente — **Responsável:** Jairo — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 1 — **Depende de:** INF-01

**Critérios de aceite**
- [ ] MCP Supabase configurado e acessível aos agentes.
- [ ] Acesso restrito por ambiente e respeitando o RLS (§10).
- [ ] Operações de escrita auditadas (ver GOV-02).
- [ ] §8.5 do README atualizada.

---

### INT-02 · Implementar o MCP n8n

**Origem:** README §8.5 ("Falta implementar") · §8.6 — **Status:** 🔴 Pendente — **Responsável:** Jairo — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 2

Permite que os agentes criem e operem os workflows que orquestrarão EVF ↔ ERP ↔ telemetria (§8.6).

**Critérios de aceite**
- [ ] MCP n8n configurado e autenticado.
- [ ] Escopo de permissões definido (o que o agente pode publicar sem revisão humana).
- [ ] Skills consultadas: `n8n-workflow-patterns`, `workflow-orchestration-patterns`.
- [ ] §8.5 do README atualizada.

---

### INT-03 · Auditar, documentar e portar o MCP do ERP Vision para o Claude Code

**Origem:** README §8.5 ("Falta implementar — usaremos o MCP criado pelo Jairo") · §9 · confirmação de 26/08/2026 — **Status:** 🟡 Em análise — **Responsável:** **Jairo** — **Prioridade:** 🔴 Must — **Esforço:** L — **Fase:** 1 → 3 — **Depende de:** GOV-03

**O MCP existe e é este.** A auditoria de configuração de 26/08/2026 localizou em `~/.gemini/config/mcp_config.json` o servidor `sqlserver-erp` (pacote `mcpql`), apontando para a base `CONTROLLER` em `loadbalance.filtroamb.com.br` — confirmado como o MCP do Jairo e como **o MCP que será usado** pelo EVF.

Portanto a tarefa **não é construir do zero**, e sim amadurecer o que já existe antes de acoplá-lo à plataforma: aplicar as skills do catálogo para melhorá-lo, auditá-lo, documentá-lo e produzir a versão de configuração para o **Claude Code** (hoje ele só existe para o Gemini CLI).

Continua valendo que §9 registra o acesso ao Vision pelo **banco de dados do ERP**, e que o risco **R5** do PRD §8 exige *idempotency keys* com fila de reprocessamento no Redis.

**Etapa 1 — Melhoria e auditoria**
- [ ] Revisão do MCP com as skills `mcp-builder` e `mcp-tool-developer`.
- [ ] Auditoria de segurança: superfície exposta, risco de injeção de SQL e escopo das queries permitidas (`logic-lens`, `auth-implementation-patterns`).
- [ ] Menor privilégio aplicado ao usuário de banco — somente leitura nas entidades necessárias (`postgres-best-practices`).
- [ ] Verificar a porta configurada: consta `433`, e o padrão do SQL Server é `1433`.

**Etapa 2 — Documentação**
- [ ] Ferramentas expostas pelo MCP documentadas (nome, parâmetros, efeito, tabelas alcançadas) — skills `documentation`, `docs-architect`.
- [ ] Contrato de dados especificado em OpenAPI, conforme exige §9 do README (ver INT-05).
- [ ] Entidades mestras a consumir mapeadas contra o ERD do [PRD.md](PRD.md) §5.

**Etapa 3 — Versão para o Claude Code**
- [ ] Configuração equivalente criada para o Claude Code, **sem credenciais em texto puro** (depende de GOV-03).
- [ ] Servidor validado por handshake MCP e testes de leitura em ambiente de homologação (ver INF-01).
- [ ] Decisão de forma de acesso (leitura direta vs. camada de serviço) registrada como ADR.

**Etapa 4 — Acoplamento ao EVF (Fase 3)**
- [ ] Somente leitura na primeira entrega; escrita bidirecional apenas na Fase 3 (PRD §7).
- [ ] Idempotência e reprocessamento implementados conforme mitigação do risco R5 (`saga-orchestration`).

---

### INT-04 · Solicitar a API atualizada do SASCAR

**Origem:** README §9 ("Aguardando API atualizada") · §15.2 · [frota.md](frota.md) — **Status:** ⏳ Aguardando terceiro — **Responsável:** Victor → Tony (SASCAR) — **Prioridade:** 🟡 Should — **Esforço:** XS (solicitação) — **Fase:** 1 → 3

Bloqueio externo mapeado como risco **R3** no PRD §8 (severidade média, probabilidade média). A mitigação já está definida: *Mock Adapter* na Fase 1 com input manual do odômetro até a liberação.

**Critérios de aceite**
- [ ] Solicitação formal enviada ao Tony com registro de data.
- [ ] Documentação e credenciais da API recebidas.
- [ ] Contrato de dados validado contra o Épico 04 do PRD (odômetro, geofencing, alertas).
- [ ] *Mock Adapter* implementado enquanto a API não chega (não bloquear a Fase 1).
- [ ] Status em §9 do README atualizado.

---

### INT-05 · Padronizar a especificação de integrações em OpenAPI

**Origem:** README §9 (nota final) — **Status:** 🔴 Pendente — **Responsável:** Jairo / Alex — **Prioridade:** 🟢 Could — **Esforço:** S — **Fase:** 2

§9 determina que *"integrações com sistemas externos deverão ser especificadas via OpenAPI"*, com os padrões de autenticação do `skill-routing-protocol.md`. Falta o padrão prático: onde vivem os specs, como são versionados e revisados.

**Critérios de aceite**
- [ ] Template e local de armazenamento dos specs definidos.
- [ ] Padrão de autenticação documentado (skill `auth-implementation-patterns`).
- [ ] Ao menos uma integração existente especificada como referência.
- [ ] Skill `openapi-spec-generation` aplicada.

---

## 6. Bloco E — Segurança, Privacidade e LGPD

### GOV-01 · Elaborar a política formal de LGPD

**Origem:** README §10 · §16 item 3 — **Status:** 🔵 Será desenvolvida futuramente — **Responsável:** A definir (ver GP-09) — **Prioridade:** 🔴 Must — **Esforço:** L — **Fase:** 1

§10 registra que a LGPD *"requer política formal de tratamento, retenção e titularidade dos dados"* e §16.3 adia a decisão para "futuramente". O EVF tratará dados pessoais de colaboradores (matrícula, CPF, fotos de checklist, assinatura digital de EPI, geolocalização de motoristas) — a política precisa existir **antes** de o primeiro módulo entrar em produção, não depois.

> §10 alerta que LGPD **não possui skill correspondente** no catálogo: tratar via `deep-research` + `architecture-decision-records`, e instalar `privacy-by-design` (ver GP-13).

**Critérios de aceite**
- [ ] Inventário de dados pessoais tratados pelo EVF, por módulo.
- [ ] Bases legais, prazos de retenção e titularidade definidos.
- [ ] Fluxo de atendimento a direitos do titular definido.
- [ ] Responsável pelo tratamento (encarregado/DPO) nomeado.
- [ ] Política aprovada pela direção e publicada no vault.

---

### GOV-02 · Definir o modelo de auditoria e rastreabilidade

**Origem:** README §10 ("Rastreabilidade de acessos e alterações a definir") · §8.3 — **Status:** 🔴 Pendente — **Responsável:** Jairo / Alex — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 1 — **Relacionado a:** GOV-01, INT-01

A tabela §10 fecha com auditoria **"a definir"**, embora §8.3 já prometa que "políticas de acesso e auditoria garantirão rastreabilidade de todas as interações com os modelos" e o Épico 01 do PRD preveja "logs de auditoria estritos".

**Critérios de aceite**
- [ ] Eventos auditáveis definidos (acesso, alteração, exportação, interação com IA).
- [ ] Modelo de armazenamento, retenção e consulta dos logs definido.
- [ ] Trilha imutável garantida no PostgreSQL (skill `postgres-best-practices`).
- [ ] Alinhado à política de LGPD (GOV-01) e registrado como ADR.

---

### GOV-03 · Sanear credenciais em texto puro nas configurações de MCP

**Origem:** Auditoria de configuração de MCP em 26/08/2026 *(não consta no README)* — **Status:** 🔴 Pendente — **Responsável:** **Jairo** *(ainda sem conta no Jira — ver GP-01; responsável citado na tarefa, não atribuído no campo)* — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 0 (imediato) — **Bloqueia:** INT-03

Durante a verificação do MCP Sequential Thinking, constatou-se que o arquivo `~/.gemini/config/mcp_config.json` armazena **credenciais em texto puro**, sem qualquer proteção:

- Usuário e senha de acesso ao **SQL Server do ERP** (usuário `consulta`, base `CONTROLLER` em `loadbalance.filtroamb.com.br`), usados pelo MCP `sqlserver-erp`.
- Senha de usuário, senha de **root** e senha de infraestrutura do servidor `svr-docker`.

O arquivo é legível por qualquer processo em execução sob a conta Windows do usuário e acompanha o perfil em backups e sincronizações. O risco se agrava porque o projeto declara em §10 do README a diretriz de RLS estrito, segregação por setor e conformidade com a LGPD — controles que uma credencial de banco exposta contorna por completo. Relaciona-se diretamente a **GOV-01** (política de LGPD) e **GOV-02** (auditoria e rastreabilidade).

**Critérios de aceite**
- [ ] Inventário de todos os arquivos de configuração de MCP que contenham segredos (Gemini CLI, Claude Code, Antigravity, VS Code e demais harnesses).
- [ ] Credenciais migradas para variáveis de ambiente ou cofre de segredos — os arquivos de configuração passam a **referenciar**, nunca conter.
- [ ] Senhas já expostas **rotacionadas** (usuário `consulta` do SQL Server e as contas do `svr-docker`).
- [ ] Permissões dos arquivos restringidas ao usuário e confirmação de que nenhum deles está versionado em Git.
- [ ] Prática registrada no [AGENTS.md](AGENTS.md) para que novos MCPs não repitam o padrão.
- [ ] Princípio do menor privilégio aplicado ao usuário de banco do MCP do ERP (ver INT-03).

---

## 7. Bloco F — Requisitos Setoriais

### REQ-01 · Levantar requisitos do Checklist de Veículos

**Origem:** README §4.1 · §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Victor — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 0 → 2 — **Depende de:** GP-07

Maior prioridade do módulo de Frota — **RICE 144,0**, Must Have no PRD §7, e o primeiro módulo funcional previsto para o foco da primeira etapa (§3.1). Riscos associados: **R1** (sem sinal em rota rural → offline-first) e **R2** (resistência dos motoristas → menos de 5 cliques).

**Critérios de aceite**
- [ ] Itens do checklist pré e pós-viagem levantados com a operação.
- [ ] Regras de bloqueio e de exceção definidas (o que impede a saída do veículo).
- [ ] Requisitos de foto e de validação por visão computacional definidos (§8.2).
- [ ] Comportamento offline especificado (risco R1).
- [ ] Critérios de aceite em Gherkin do Épico 03 confirmados no [PRD.md](PRD.md).

---

### REQ-02 · Levantar requisitos do Controle de Manutenção

**Origem:** README §4.1 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Victor — **Prioridade:** 🟡 Should — **Esforço:** M — **Fase:** 0 → 4

**Critérios de aceite**
- [ ] Fluxo de ordem de serviço mapeado (abertura → execução → fechamento).
- [ ] Manutenção preventiva por quilometragem definida — dependência da telemetria (INT-04).
- [ ] Necessidade de integração com o ERP Vision avaliada (custos e peças).
- [ ] Épico 03 do PRD atualizado.

---

### REQ-03 · Detalhar o Mapa de Oficinas Credenciadas

**Origem:** README §4.1 ("A detalhar") · §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Victor — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 0 → 4

**RICE 90,0**, Should Have. O [frota.md](frota.md) registra que *"será implementada a solução atual já desenvolvida por Victor"* — logo, a tarefa é de **incorporação**, não de construção do zero: entender o que existe e definir o caminho de migração para o EVF.

**Critérios de aceite**
- [ ] Solução atual do Victor documentada (stack, dados, estado).
- [ ] Decisão registrada: migrar, reescrever ou integrar.
- [ ] Cadastro de oficinas credenciadas e seus atributos definidos.
- [ ] Status "A detalhar" removido de §4.1 do README.

---

### REQ-04 · Levantar requisitos do Sistema da Portaria

**Origem:** README §4.1 · §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** Manu — **Prioridade:** 🔴 Must — **Esforço:** M — **Fase:** 0 → 2 — **Depende de:** GP-07

**RICE 126,0**, Must Have. Épico 05 do PRD: entrada/saída por placa/QR e registro de visitantes.

**Critérios de aceite**
- [ ] Fluxo atual de entrada e saída mapeado (veículos, visitantes, colaboradores).
- [ ] Método de identificação definido (placa, QR ou ambos).
- [ ] Requisitos de operação 24×7 e de contingência sem rede definidos.
- [ ] Critérios de aceite em Gherkin do Épico 05 confirmados.

---

### REQ-05 · Avaliar o aplicativo existente de Almoxarifado

**Origem:** README §4.1 · §15.2 · [frota.md](frota.md) — **Status:** 🟡 Em análise — **Responsável:** Victor — **Prioridade:** 🟡 Should — **Esforço:** S — **Fase:** 0 → 4

Decisão de **build vs. buy vs. integrar** antes de comprometer o Épico 06 (bipagem por QR e ficha de EPI com assinatura digital, RICE 64,0).

**Critérios de aceite**
- [ ] Aplicativo atual avaliado: funcionalidades, dados, limitações e custo.
- [ ] Lacunas frente ao Épico 06 do PRD identificadas.
- [ ] Recomendação formal registrada (manter, substituir ou integrar).
- [ ] Status do requisito em §4.1 do README atualizado.

---

### REQ-06 · Diagnosticar o cenário atual do EXP e plano de migração

**Origem:** README §4.1 ("Diagnóstico pendente") · §9 · §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** A definir (ver GP-09) — **Prioridade:** 🔴 Must — **Esforço:** L — **Fase:** 0 → 4

A eliminação do EXP é uma **visão da Manu** e um dos objetivos declarados em §2.1 ("substituir sistemas legados"). O cronograma do PRD §9 já prevê "Descomissionamento EXP Frota" a partir de 18/10/2026 — mas o diagnóstico que sustenta esse prazo ainda não foi feito. É a maior fonte de escopo desconhecido do projeto.

**Critérios de aceite**
- [ ] Setores que ainda usam o EXP mapeados, com volume e criticidade de uso.
- [ ] Funcionalidades em uso levantadas e requisitos extraídos.
- [ ] Dados a migrar identificados, com estratégia de migração e de corte.
- [ ] Plano de descomissionamento por fases aprovado.
- [ ] Status "Diagnóstico pendente" removido de §4.1 e §9 do README.

---

### REQ-07 · Estruturar o módulo de Treinamentos

**Origem:** README §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** A definir (ver GP-09) — **Prioridade:** ⚪ Won't Have (agora) — **Esforço:** L — **Fase:** 4

Classificado no PRD §7 como **Won't Have nesta rodada** (RICE 16,0 — "Treinamentos em Vídeo Gamificados", Fase 4). Mantido no backlog para não se perder, mas **não deve consumir capacidade das Fases 0 a 2**.

**Critérios de aceite**
- [ ] Trilhas de capacitação e público-alvo por setor definidos.
- [ ] Formato de conteúdo e controle de conclusão definidos.
- [ ] Reavaliação de prioridade agendada para o início da Fase 3.
- [ ] Skills a consultar: `wiki-onboarding`, `onboarding-psychologist`.

---

### REQ-08 · Definir os POPs a publicar na Área do Colaborador

**Origem:** README §15.2 · [frota.md](frota.md) — **Status:** 🔴 Pendente — **Responsável:** A definir (ver GP-09) — **Prioridade:** 🟡 Should — **Esforço:** M — **Fase:** 2

**RICE 108,0**, Must Have no PRD §7 ("Visualizador de POPs & Confirmação de Leitura"). Além do valor direto, os POPs são o **corpus inicial do RAG** (§8.4) — sem eles, o Copilot não tem base sobre a qual responder.

**Critérios de aceite**
- [ ] Inventário dos POPs existentes por setor, com responsável por cada documento.
- [ ] Formato de publicação e fluxo de versionamento/aprovação definidos.
- [ ] Requisito de confirmação de leitura especificado (Épico 02).
- [ ] Conjunto inicial de POPs priorizado para ingestão no RAG.

---

## 8. Itens Encerrados — Rastreabilidade

Registrados aqui para que a varredura do README fique completa e nenhum ponto pareça esquecido.

### Pontos em aberto já resolvidos (§16)

| # | Questão | Decisão |
| :-: | :--- | :--- |
| 1 | Diferença entre ERP (Vision) e infraestrutura de hospedagem (VPS Oracle) | ✅ Esclarecida |
| 2 | Repositórios separados para web e mobile | ✅ Decidido — execução em **GP-02** |
| 6 | Cadência e cerimônias (semanal + sprints de 15 dias) | ✅ Definido — execução em **GP-04** |

### Tarefas concluídas (§15.1)

Projeto criado no Jira · tarefa "Escopo Inicial do Projeto EVF" criada · CNAME `evf.filtroamb.com.br` ajustado ·
MCP Jira configurado · MCP Localhost Sequential Thinking configurado · catálogo local de 100 skills estruturado ·
[PRD.md](PRD.md) elaborado · documentação arquitetural e de governança estruturada.

### Integrações já concluídas (§9)

VPS Oracle · Vercel · Docker · Supabase · GitHub · Jira (MCP).

---

## 9. Sequenciamento Sugerido

Ordem de ataque, considerando dependências e os bloqueadores declarados em §7.3 do README.

```mermaid
flowchart TD
    subgraph S0["Destravar agora - Fase 0"]
        A1[GP-01 Contas Jira] --> A2[GP-04 Board Scrum]
        A3[GP-02 Repos GitHub] --> A4[GP-03 Vincular contas]
        A6[GP-07 Validar PRD] --> A7[GP-06 Escopo inicial]
        A7 --> A8[GP-08 Validar roadmap]
    end
    subgraph S1["Bloqueadores da implementacao - Fase 1"]
        B1[INF-01 Ambientes] --> B2[INF-03 CI/CD]
        B3[INF-02 Migracoes DB]
        B4[INF-04 Stack mobile]
        B5[GOV-01 LGPD] --> B6[GOV-02 Auditoria]
    end
    subgraph S2["IA e integracoes"]
        C1[IA-03 Modelos LLM] --> C2[IA-02 Orcamento HW]
        C2 --> C3[IA-04 Homologar Ollama]
        C3 --> C4[IA-01 Arquitetura IA]
        D1[INT-04 API SASCAR]
    end
    subgraph S3["Requisitos setoriais - em paralelo"]
        E1[REQ-01 Checklist]
        E2[REQ-04 Portaria]
        E3[REQ-06 Diagnostico EXP]
    end
    A8 --> S1
    A4 --> B2
    S1 --> S2
    A6 --> S3
```

### Recomendações do backlog

1. **Bloqueadores primeiro.** INF-01, INF-02 e INF-03 estão declarados no README como pré-condição do início
   da implementação. Enquanto não fecharem, a Fase 1 não deve começar — e o Gantt do PRD §9 parte de 01/09/2026.
2. **GOV-01 (LGPD) não é tarefa de fim de projeto.** O EVF trata CPF, foto, geolocalização e assinatura digital.
   A política precisa preceder o primeiro módulo em produção, não sucedê-lo.
3. **IA-02 e IA-03 andam juntas.** O orçamento de hardware depende dos modelos escolhidos e vice-versa —
   resolver as duas na mesma rodada evita comprar errado.
4. **REQ-06 (EXP) é o maior risco de escopo.** O descomissionamento já está no cronograma do PRD sem que o
   diagnóstico tenha sido feito. Priorizar o diagnóstico ou remover a data do Gantt até que exista.
5. **REQ-07 (Treinamentos) está corretamente fora desta rodada.** Won't Have no PRD §7 — mantê-lo visível,
   mas sem consumo de capacidade antes da Fase 3.

---

## 10. Rastreabilidade no Jira

Sincronizado em **26/08/2026** com o projeto **SCRUM** — *Projeto - Escritório Virtual Filtroamb*
(`escritorio-virtual-filtroamb.atlassian.net`). Toda tarefa carrega o ID do backlog como **label** e no
prefixo do título, o que permite localizar qualquer item por `labels = "GP-04"` no JQL.

| ID | Jira | ID | Jira | ID | Jira |
| :-- | :-- | :-- | :-- | :-- | :-- |
| GP-01 | SCRUM-5 | INF-01 | SCRUM-33 | GOV-01 | SCRUM-46 |
| GP-02 | SCRUM-7 | INF-02 | SCRUM-34 | GOV-02 | SCRUM-47 |
| GP-03 | SCRUM-6 | INF-03 | SCRUM-35 | GOV-03 | SCRUM-25 |
| GP-04 | SCRUM-24 | INF-04 | SCRUM-36 | REQ-01 | SCRUM-11 |
| GP-05 | SCRUM-26 | INF-05 | SCRUM-37 | REQ-02 | SCRUM-13 |
| GP-06 | SCRUM-2 | IA-01 | SCRUM-38 | REQ-03 | SCRUM-12 |
| GP-07 | SCRUM-27 | IA-02 | SCRUM-39 | REQ-04 | SCRUM-14 |
| GP-08 | SCRUM-28 | IA-03 | SCRUM-40 | REQ-05 | SCRUM-10 |
| GP-09 | SCRUM-29 | IA-04 | SCRUM-41 | REQ-06 | SCRUM-9 |
| GP-10 | SCRUM-8 | INT-01 | SCRUM-43 | REQ-07 | SCRUM-15 |
| GP-11 | SCRUM-30 | INT-02 | SCRUM-44 | REQ-08 | SCRUM-16 |
| GP-12 | SCRUM-31 | INT-03 | SCRUM-42 | | |
| GP-13 | SCRUM-32 | INT-04 | SCRUM-17 | | |
| | | INT-05 | SCRUM-45 | | |

### Épicos do PRD no Jira

Criados em 26/08/2026 a partir do [PRD.md](PRD.md) §3.

| Épico | Jira | Tarefas vinculadas |
| :--- | :-- | :--- |
| EP01 — Plataforma Núcleo, Autenticação e Perfis | SCRUM-48 | GOV-02 |
| EP02 — Hub do Colaborador, POPs e Treinamentos | SCRUM-49 | REQ-07, REQ-08 |
| EP03 — Gestão de Frota e Logística | SCRUM-50 | REQ-01, REQ-02, REQ-03, REQ-06 |
| EP04 — Telemetria e Integração SASCAR | SCRUM-51 | INT-04 |
| EP05 — Sistema de Portaria e Controle de Acessos | SCRUM-52 | REQ-04 |
| EP06 — Almoxarifado Digital e Gestão de EPIs | SCRUM-53 | REQ-05, INT-03 |
| EP07 — Camada de Inteligência Transversal | SCRUM-54 | IA-01, IA-02, IA-03, IA-04 |
| EP08 — Cockpit Executivo, Métricas e KPIs | SCRUM-55 | GP-11 |

**23 tarefas seguem sem épico** — GP-01 a GP-10, GP-12, GP-13, INF-01 a INF-05, INT-01, INT-02, INT-05, GOV-01 e
GOV-03. São itens de fundação, governança e infraestrutura, que por natureza não pertencem a nenhum épico de
produto do PRD. Decidir em **GP-04** se ganham um épico próprio (algo como "EP00 — Fundação e Governança") ou se
permanecem soltos no backlog.

### Estado do quadro após a higienização de 26/08/2026

| Item | Situação |
| :--- | :--- |
| **Coluna "A fazer"** | ✅ Esvaziada (0 issues). SCRUM-2 movido para "Em andamento", que reflete seu estado real. **Pronta para exclusão manual** — o MCP não expõe configuração de workflow. |
| **SCRUM-22** | ✅ Corrigida para `evf.filtroamb.com.br`, conforme confirmação de Rodrigo e README §7.1. |
| **SCRUM-3** e **SCRUM-4** | ⚠️ Renomeadas com prefixo `[EXCLUIR]`, etiquetadas e movidas para Concluído. **Exclusão manual pendente** — o MCP Atlassian não expõe exclusão de issues. |
| **SCRUM-21** | ✅ Renomeada para "Criar a tarefa Escopo Inicial do Projeto EVF no Jira", eliminando a duplicidade com SCRUM-2. Preservada por registrar uma ação concluída no README §15.1. |
| **Nomes de status** | ⚠️ O status "Tarefa" pertence à categoria *To Do*. Como "A fazer" será removida, resta decidir se "Tarefa" é renomeada para algo mais claro. Tratar em GP-04. |
| **Nenhum responsável atribuído** | Todos os tickets estão sem responsável no campo próprio, porque as contas ainda não existem (GP-01). Os responsáveis estão citados no texto das descrições. |

---

## Documentos Relacionados

- [README.md](README.md) — Visão geral e índice mestre (fonte de todos os itens deste backlog)
- [PRD.md](PRD.md) — Épicos, critérios em Gherkin, matriz RICE, riscos e rollout
- [AGENTS.md](AGENTS.md) — Padrões de engenharia para agentes de IA
- [frota.md](frota.md) — Ata da primeira reunião com o setor de Frota
- [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md) — Matriz de roteamento de skills

---

## Histórico de Versões

| Versão | Data | Autor | Alterações |
| :--- | :--- | :--- | :--- |
| 1.0.0 | 26/08/2026 | Equipe de Tecnologia | Criação do backlog a partir da varredura completa do README v1.1.0 — 37 tarefas em 6 blocos |
| 1.1.0 | 26/08/2026 | Equipe de Tecnologia | Inclusão de GOV-03 (credenciais em texto puro, resp. Jairo); reformulação de INT-03 (MCP do ERP confirmado — auditar, documentar e portar para o Claude Code); sincronização com o Jira e mapa de rastreabilidade |
| 1.2.0 | 26/08/2026 | Equipe de Tecnologia | Criação dos épicos EP01–EP08 no Jira com 15 tarefas vinculadas; higienização do quadro (coluna "A fazer" esvaziada, cards placeholder marcados, duplicidade SCRUM-21/SCRUM-2 resolvida); rota CNAME corrigida para evf.filtroamb.com.br |
