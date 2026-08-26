---
project: Escritório Virtual Filtroamb
task: Estrutura do Projeto
version: 1.3.0
requester: Denilson de Souza e Graziela de Souza
sector: Administrativo
collaborators: Nilson Gama, Jairo, Alex, Victor e Rodrigo Meurer
date: 26/08/2026
status: Descoberta / PRD Elaborado
---

# Escritório Virtual Filtroamb (EVF)

> HUB de ferramentas digitais inteligentes que colocará o colaborador da Filtroamb no centro do ecossistema tecnológico da empresa.

---

## Sumário

1. [Visão Geral](#1-visão-geral)
2. [Objetivos e Princípios](#2-objetivos-e-princípios)
3. [Público-Alvo e Setores](#3-público-alvo-e-setores)
4. [Escopo do Produto](#4-escopo-do-produto)
5. [Arquitetura](#5-arquitetura)
6. [Stack Tecnológica](#6-stack-tecnológica)
7. [Infraestrutura e Ambientes](#7-infraestrutura-e-ambientes)
8. [Camada de Inteligência Artificial](#8-camada-de-inteligência-artificial)
9. [Integrações](#9-integrações)
10. [Segurança, Acessos e LGPD](#10-segurança-acessos-e-lgpd)
11. [Metodologia e Equipe](#11-metodologia-e-equipe)
12. [Estrutura do Repositório](#12-estrutura-do-repositório)
13. [Convenções de Documentação](#13-convenções-de-documentação)
14. [Roadmap por Fases](#14-roadmap-por-fases)
15. [Estado Atual e Próximos Passos](#15-estado-atual-e-próximos-passos)
16. [Pontos em Aberto](#16-pontos-em-aberto)
17. [Glossário](#17-glossário)
18. [Histórico de Versões](#18-histórico-de-versões)

---

## 1. Visão Geral

### 1.1. Contexto

O **Escritório Virtual da Filtroamb** é um HUB de ferramentas digitais que tem como objetivo transformar a interação do colaborador com a empresa através da tecnologia.

Hoje cada colaborador utiliza ferramentas independentes e separadas, frequentemente externas ao ambiente da empresa. Isso gera dispersão de informação, retrabalho, ausência de rastreabilidade e uma curva de adoção alta a cada nova solução introduzida.

### 1.2. Proposta de Valor

Em vez de cada colaborador buscar soluções em locais externos, todas as ferramentas passarão a estar disponíveis **no mesmo ecossistema**, com identidade visual, autenticação, permissões e base de conhecimento unificadas.

| Situação Atual | Situação Alvo (EVF) |
| :--- | :--- |
| Ferramentas dispersas e externas | Ecossistema único e integrado |
| Conhecimento não centralizado | Base de conhecimento com busca inteligente (RAG) |
| Processos manuais e repetitivos | Automações orquestradas (n8n, agentes de IA) |
| Dados fragmentados entre sistemas | Integração com ERP e sistemas internos via MCP/API |
| Indicadores calculados manualmente | Painéis interativos com KPIs e métricas personalizadas |

### 1.3. Missão da Equipe de Tecnologia

Desenvolver um ambiente tecnológico poderoso seguindo as melhores metodologias e práticas de desenvolvimento, com foco em **Inteligência Artificial e Automação**.

---

## 2. Objetivos e Princípios

### 2.1. Objetivos

- **Centralizar** as ferramentas digitais do colaborador em um único ponto de acesso.
- **Automatizar** processos administrativos e operacionais repetitivos.
- **Democratizar o acesso à informação** através de busca inteligente sobre a base de conhecimento interna.
- **Substituir sistemas legados** (ver [EXP](#17-glossário)) por soluções modernas e mantidas internamente.
- **Instrumentar a operação** com KPIs, métricas e painéis visuais interativos.
- **Reduzir a dependência** de ferramentas externas não homologadas.

### 2.2. Princípios de Produto

| Princípio | Significado prático |
| :--- | :--- |
| **Colaborador no centro** | Cada funcionalidade nascerá de uma dor real levantada com o setor. |
| **Um ecossistema, não um portal de links** | Autenticação, dados e permissões serão compartilhados entre módulos. |
| **IA como camada transversal** | IA não será um módulo isolado — atravessará busca, automação e suporte. |
| **Mobile é cidadão de primeira classe** | O colaborador de campo (frota, portaria) acessará pelo celular. |
| **Documentar antes de codificar** | Requisitos e decisões registrados antes da implementação. |
| **Padrões de engenharia obrigatórios** | Ver `AGENTS.md` e `.agents/rules/`. |

---

## 3. Público-Alvo e Setores

O Escritório Virtual Filtroamb está sendo concebido para atender **todos os setores e todos os colaboradores da empresa**. Desde o início, o projeto é pensado de forma abrangente — cada área será contemplada com ferramentas e melhorias adequadas à sua operação.

Os setores da Filtroamb que serão contemplados pelo EVF são:

> Diretorias · OLUC · Comercial · TRR · Almoxarifado · Financeiro · Contas a Pagar · Contas a Receber · Fiscal · Compras · Portaria · Administrativo · RH · TI · Marketing · Ambiental · Qualidade · Segurança do Trabalho · Frota · Serviços · Tratamento de Efluentes · Logística de Resíduos

Além dos setores acima, o EVF também atenderá **motoristas e ajudantes** — profissionais de campo que interagirão com a plataforma principalmente pelo aplicativo mobile.

### 3.1. Foco da Primeira Etapa

Na primeira etapa do projeto, que compreende **planejamento, setup de infraestrutura e início do desenvolvimento**, o foco principal será o **setor de Frota**. Isso significa que os primeiros módulos funcionais entregues estarão diretamente ligados às necessidades desse setor — como checklist de veículos, controle de manutenção e integração com telemetria.

No entanto, isso não impede que **melhorias adjacentes de outros setores** sejam aplicadas ao longo dessa mesma etapa, sempre que houver sinergia ou oportunidade de entregar valor antecipado.

### 3.2. Compromisso com Todos os Setores

A equipe de tecnologia tem como objetivo desenvolver melhorias que impactarão positivamente o dia a dia de **todos os colaboradores**, independentemente do setor. O EVF não se limitará a resolver demandas pontuais — ele será a base para construir **tecnologia própria da Filtroamb**, incluindo:

- **Inteligência Artificial própria** — modelos treinados com dados internos para busca, suporte e análise.
- **Validações de segurança** — controles de acesso, auditoria e conformidade com LGPD.
- **Automações de tarefas** — fluxos automatizados que eliminam trabalho manual repetitivo.
- **Dashboards e métricas** — painéis interativos com KPIs por setor e por processo.
- **Treinamentos aos colaboradores** — trilhas de capacitação e POPs acessíveis pelo app.
- E **muitas outras melhorias** que serão identificadas e priorizadas em conjunto com cada setor.

> O detalhamento das necessidades setoriais está em fase de **levantamento de requisitos** e fica registrado em documentos dedicados (ex.: [frota.md](frota.md)).

---

## 4. Escopo do Produto

> [!IMPORTANT]
> O detalhamento completo de requisitos funcionais por épico, critérios de aceite em Gherkin, modelo de dados ERD, matriz RICE e contratos de integração está formalizado no **[PRD.md](PRD.md)**.

### 4.1. Módulos Previstos

Consolidado a partir do PRD oficial e das reuniões de descoberta setoriais.

#### Núcleo (plataforma)

| Módulo | Descrição |
| :--- | :--- |
| Autenticação e Perfis | Login único, perfis por setor e cargo |
| Área do Colaborador | Espaço pessoal com documentos, POPs e informações |
| Base de Conhecimento | Documentos internos com busca semântica (RAG) |
| Painéis e KPIs | Dashboards visuais interativos e métricas personalizadas |
| Formulários e Validações | Captura estruturada de dados com regras de negócio |
| Treinamentos | Trilhas de capacitação para colaboradores |
| POPs | Procedimentos Operacionais Padrão publicados no app |

#### Setoriais

| Módulo | Setor | Status do requisito | Backlog |
| :--- | :--- | :--- | :--- |
| Checklist de Veículos | Frota | Victor levantará os requisitos | REQ-01 |
| Controle de Manutenção | Frota | Victor levantará os requisitos | REQ-02 |
| Mapa de Oficinas | Frota | Incorporar a solução já desenvolvida por Victor | REQ-03 |
| Sistema da Portaria | Portaria | Manu levantará os requisitos | REQ-04 |
| Almoxarifado | Almoxarifado | Victor avaliará aplicativo existente | REQ-05 |
| Migração / Eliminação do EXP | Transversal | Diagnóstico pendente | REQ-06 |

> Todos os itens acima estão detalhados com critérios de aceite no [BACKLOG.md](BACKLOG.md) e espelhados no Jira.

### 4.2. Fora de Escopo (por ora)

- Substituição do ERP corporativo — o EVF **integra**, não substitui.
- Módulos financeiros e fiscais.
- Atendimento a públicos externos (clientes/fornecedores) — o foco inicial é interno.

> O escopo formal está em elaboração na tarefa **"Escopo Inicial do Projeto EVF"** (Jira).

---

## 5. Arquitetura

### 5.1. Decisões Arquiteturais

Decisões relevantes devem ser registradas como **ADRs** (Architecture Decision Records), conforme a skill
`architecture-decision-records`. Decisões já assumidas no PRD:

| # | Decisão | Racional |
| :-- | :--- | :--- |
| 1 | Supabase **self-hosted** em VPS própria | Soberania sobre os dados corporativos e custo previsível |
| 2 | RAG **híbrido** (vetores + grafo) | Busca semântica combinada com relações estruturadas entre entidades |
| 3 | **MCP** como protocolo de integração | Conexões seguras e padronizadas entre agentes de IA e sistemas internos |
| 4 | Web na **Vercel**, serviços na **VPS** | Entrega rápida do frontend sem abrir mão do controle do backend |
| 5 | **Modelos locais** para cargas sensíveis | Dados corporativos não trafegam para provedores externos |

---

## 6. Stack Tecnológica

### 6.1. Aplicação

| Camada | Tecnologia | Papel |
| :--- | :--- | :--- |
| Frontend Web | **Next.js 15** (App Router), **React 19** | Portal web e área administrativa |
| Estilo | **Tailwind CSS v4** | Design system e interface responsiva |
| Linguagem | **TypeScript** | Tipagem estática de ponta a ponta |
| Mobile | **React Native** *(em fase de estudos e planejamento — stack completa a definir)* | Aplicativo do colaborador (campo e escritório) |
| ORM | **Drizzle ORM** | Schemas tipados e migrações versionadas |

### 6.2. Dados e Backend

| Componente | Tecnologia | Papel |
| :--- | :--- | :--- |
| BaaS | **Supabase (self-hosted)** | Auth + Database + Storage + Realtime |
| Banco relacional | **PostgreSQL** | Persistência principal |
| Busca vetorial | **PGVector** | Embeddings para RAG |
| Grafo | **Neo4j** | Relações entre entidades do conhecimento corporativo |
| Cache e filas | **Redis** | Cache de sessão/consultas e processamento assíncrono |

### 6.3. Infraestrutura e Operação

| Componente | Tecnologia | Papel |
| :--- | :--- | :--- |
| Hospedagem web | **Vercel** | Deploy do Web Admin |
| Servidor | **VPS Oracle** | Hospedagem dos serviços autogeridos |
| Orquestração | **Portainer** | Gestão visual de containers Docker |
| Proxy reverso | **Traefik** | Roteamento, TLS e balanceamento |
| Automação | **n8n** | Workflows e integrações low-code |

### 6.4. Integrações Corporativas

| Sistema | Papel |
| :--- | :--- |
| **Vision (ERP)** | Sistema de gestão corporativo — fonte de dados mestres |
| **SASCAR** | Telemetria e rastreamento de frota |
| **Jira** | Gestão do projeto e backlog |
| **GitHub** | Versionamento de código e colaboração |

---

## 7. Infraestrutura e Ambientes

### 7.1. Domínios

| Domínio | Uso | Status |
| :--- | :--- | :--- |
| `evf.filtroamb.com.br` | Escritório Virtual Filtroamb | Registro CNAME já ajustado |

### 7.2. Topologia

- **Camada pública (Vercel):** aplicação web será entregue via CDN, com deploy contínuo a partir do GitHub.
- **Camada autogerida (VPS Oracle):** Traefik exporá apenas os serviços necessários; Portainer administrará os
  containers; Supabase, Neo4j, Redis e n8n executarão em rede interna.
- **Camada on-premise:** servidores locais executarão modelos de LLM e visão computacional para cargas que não
  devem sair da rede corporativa.

### 7.3. Ambientes Previstos

| Ambiente | Finalidade | Situação |
| :--- | :--- | :--- |
| Desenvolvimento | Trabalho local dos desenvolvedores | A definir |
| Homologação | Validação com usuários-chave de cada setor | A definir |
| Produção | Uso pelos colaboradores | A definir |

> A estratégia de ambientes, o versionamento de banco e o pipeline de CI/CD ainda **não foram definidos** e
> devem ser tratados antes do início da implementação.

---

## 8. Camada de Inteligência Artificial

A Inteligência Artificial será uma **camada transversal** do EVF, não um módulo isolado. A equipe de tecnologia da Filtroamb está comprometida em **desenvolver IA própria** — modelos treinados e ajustados com dados internos da empresa, executados em infraestrutura local para garantir total soberania sobre as informações corporativas.

### 8.1. Desenvolvimento de Modelo Local

A Filtroamb desenvolverá seus próprios modelos de IA, executados em **servidores on-premise** via **Ollama**. Isso garantirá que dados sensíveis da empresa e de clientes nunca trafeguem para provedores externos. Os modelos serão treinados e ajustados para atender às necessidades específicas da operação.

> **Status atual:** A equipe está desenvolvendo a arquitetura da camada de IA e realizando orçamento de upgrades de hardware no servidor local que será utilizado para executar os modelos desenvolvidos pela equipe de tecnologia.

### 8.2. Aplicações da IA nas Tarefas Diárias

O objetivo é que a IA esteja presente no dia a dia de todos os colaboradores, com aplicações como:

- **Automação e validação de informações** — verificação automática de dados inseridos em formulários, verificação de fotos de veículos, checklists e processos, reduzindo erros e retrabalho.
- **Análise de dados** — geração de insights a partir dos dados operacionais, financeiros e ambientais da empresa, com dashboards inteligentes.
- **Atendimento ao cliente** — assistentes inteligentes capazes de responder dúvidas e encaminhar demandas de forma automatizada.
- **Busca inteligente (RAG)** — recuperação de documentos, POPs, treinamentos e base de conhecimento através de busca semântica combinada com grafo de relações.

### 8.3. Segurança de Dados Sensíveis

A estratégia de IA da Filtroamb priorizará a **segurança e a privacidade**:

- Dados corporativos e de clientes serão processados **exclusivamente em servidores locais**.
- Nenhum dado sensível trafegará para provedores externos de IA.
- Políticas de acesso e auditoria garantirão rastreabilidade de todas as interações com os modelos.

### 8.4. RAG Híbrido

O projeto prevê **RAG (Retrieval-Augmented Generation)** combinando duas estratégias de recuperação:

- **Busca vetorial (PGVector):** similaridade semântica sobre documentos, POPs, treinamentos e base de conhecimento.
- **Busca em grafo (Neo4j):** relações explícitas entre entidades corporativas (colaborador → setor → processo → documento → veículo, etc.).

A combinação permitirá responder tanto perguntas abertas ("como faço a abertura de uma OS?") quanto perguntas relacionais ("quais POPs se aplicam ao setor de frota?").

### 8.5. Agentes e MCP

**MCP (Model Context Protocol):** protocolo padrão para expor sistemas internos (ERP, bancos, APIs) a agentes de
IA de forma segura e auditável.

> [!IMPORTANT]
> Cada harness de IA lê sua **própria** configuração de MCP. Um servidor configurado no Gemini CLI **não** fica
> disponível no Claude Code, e vice-versa. Ao registrar um MCP, declarar em qual harness ele foi habilitado.
> Para servidores de uso comum a todo o time, a configuração fica versionada em `.mcp.json` na raiz do repositório.

| Servidor | Situação | Backlog |
| :--- | :--- | :--- |
| **MCP Jira** | ✅ Configurado — agentes consultam e atualizam o backlog do projeto | — |
| **MCP Localhost Sequential Thinking** | ⚠️ Configurado no **Gemini CLI**; registrado no `.mcp.json` para o Claude Code, pendente de aprovação na próxima sessão | — |
| **MCP ERP (Vision)** | 🟡 **Existe e será usado** — construído pelo Jairo, hoje configurado apenas no Gemini CLI. Requer auditoria, documentação e versão para o Claude Code | [INT-03](BACKLOG.md) |
| **MCP Supabase** | 🔴 Falta implementar | [INT-01](BACKLOG.md) |
| **MCP n8n** | 🔴 Falta implementar | [INT-02](BACKLOG.md) |

> [!CAUTION]
> **Segredos jamais em texto puro nos arquivos de configuração de MCP.** Auditoria de 26/08/2026 encontrou
> credenciais de sistemas internos expostas dessa forma. Toda credencial deve vir de variável de ambiente ou
> cofre de segredos — ver [GOV-03](BACKLOG.md) e [AGENTS.md](AGENTS.md).


### 8.6. Automação

O **n8n** orquestrará as automações entre EVF, ERP, telemetria e ferramentas de gestão — desde sincronizações periódicas até fluxos disparados por eventos da aplicação.

---

## 9. Integrações

| Integração | Direção | Situação | Backlog |
| :--- | :--- | :--- | :--- |
| **ERP Vision** | Leitura do banco de dados do ERP | MCP existente, a auditar e portar | INT-03 |
| **SASCAR** | Leitura de dados de frota | Aguardando API atualizada | INT-04 |
| **Jira** (MCP) | Leitura e escrita de tarefas | Concluída | — |
| **EXP** (legado) | Migração / descomissionamento | Diagnóstico pendente | REQ-06 |
| **Ollama** | Inferência de modelos locais | Em análise | IA-04 |
| **VPS Oracle** | Hospedagem de serviços | Concluído |
| **Vercel** | Deploy do frontend web | Concluído |
| **Docker** | Containerização de serviços | Concluído |
| **Supabase** | BaaS (Auth + DB + Storage) | Concluído |
| **GitHub** | Código e colaboração | Concluído |

> Integrações com sistemas externos deverão ser especificadas via **OpenAPI** e implementadas com os padrões de
> autenticação descritos em [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md).

---

## 10. Segurança, Acessos e LGPD

| Tema | Diretriz |
| :--- | :--- |
| **Autenticação** | Supabase Auth como provedor único de identidade |
| **Autorização** | **Row-Level Security (RLS)** estrito no PostgreSQL — regra no banco, não apenas na aplicação |
| **Segregação por setor** | Colaborador acessará apenas os dados do seu escopo funcional |
| **Dados sensíveis** | Processamento por modelos locais quando houver dado pessoal ou estratégico |
| **Transporte** | TLS obrigatório, terminado no Traefik |
| **LGPD** | Requer política formal de tratamento, retenção e titularidade dos dados |
| **Auditoria** | Rastreabilidade de acessos e alterações a definir |

> **Atenção:** LGPD e Scrum não possuem skill correspondente no catálogo. Devem ser tratados via
> `deep-research` + `architecture-decision-records`, conforme registrado em
> [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md).

---

## 11. Metodologia e Equipe

### 11.1. Metodologia

**Scrum**, com gestão de backlog e sprints no **Jira**.

### 11.2. Equipe e Papéis

| Nome | Papel |
| :--- | :--- |
| Nilson Gama | Analista de Dados |
| Rodrigo Meurer | Designer |
| Jairo | Analista de TI |
| Alex | Analista de Dados |
| Victor | Analista de Dados |
| Manu | Coordenadora da Frota |

### 11.3. Ferramentas de Gestão

| Ferramenta | Uso | Status |
| :--- | :--- | :--- |
| **Jira** | Backlog, sprints, tarefas | Projeto criado |
| **GitHub** | Código, revisões, versionamento | Concluído |
| **Obsidian** | Documentação viva do projeto | Em uso (este repositório) |

---

## 12. Estrutura do Repositório

Este repositório é o **vault de documentação** do projeto. Ainda **não contém código-fonte** — a base de
código será criada no GitHub, em repositório próprio.

```
Escritório Virtual - Filtroamb/
├── README.md                    # Este documento — visão geral e índice mestre
├── PRD.md                       # Documento Oficial de Requisitos do Produto (PRD)
├── BACKLOG.md                   # Backlog de pendências e pontos em aberto
├── AGENTS.md                    # Diretrizes para agentes de IA neste repositório
├── frota.md                     # Notas da 1ª reunião com o setor de Frota
├── .mcp.json                    # Servidores MCP do projeto (sem credenciais)
└── .agents/
    ├── rules/
    │   └── skill-routing-protocol.md   # Matriz de roteamento skill ↔ domínio
    └── skills/                  # Catálogo local com 100 skills instaladas
        ├── c4-architecture-c4-architecture/
        ├── rag-engineer/
        ├── postgres-best-practices/
        └── ...
```

### 12.1. Documentos

| Documento | Conteúdo |
| :--- | :--- |
| [README.md](README.md) | Visão geral, arquitetura, stack, roadmap — ponto de entrada do projeto |
| [PRD.md](PRD.md) | Documento Oficial de Requisitos do Produto (Épicos, Gherkin, ERD, RICE, Riscos) |
| [BACKLOG.md](BACKLOG.md) | Backlog operacional — todas as pendências e pontos em aberto detalhados como tarefas |
| [AGENTS.md](AGENTS.md) | Padrões de engenharia e protocolo de uso de skills por agentes de IA |
| [frota.md](frota.md) | Ata da primeira reunião com o setor de Frota e lista de tarefas |

### 12.2. Catálogo de Skills

O diretório `.agents/skills/` contém **100 skills** especializadas que os agentes de IA devem consultar antes
de executar tarefas. A matriz que mapeia domínio técnico → skills aplicáveis está em
[.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md).

Skills candidatas ainda **não instaladas** (importar sob demanda): `nextjs-app-router-patterns`,
`nextjs-best-practices`, `nextjs-supabase-auth`, `privacy-by-design`, `e2e-testing-patterns`,
`observability-engineer`, `monorepo-architect`, `i18n-localization`,
`accessibility-compliance-accessibility-audit`, `whatsapp-cloud-api`.

---

## 13. Convenções de Documentação

### 13.1. Frontmatter

Todo documento do vault iniciará com frontmatter YAML:

```yaml
---
project: Escritório Virtual Filtroamb
task: <nome da tarefa ou reunião>
version: <semver, apenas em documentos versionados>
developer: <responsável técnico>
requester: <quem solicitou>
sector: <setor envolvido>
collaborators: <lista separada por vírgula>
date: DD/MM/AAAA
---
```

### 13.2. Padrões

- **Idioma:** Português (pt-BR).
- **Datas:** formato `DD/MM/AAAA`.
- **Atas de reunião:** um arquivo por setor/tema (ex.: `frota.md`), com seção `# Context` e `## Lista de tarefas`.
- **Diagramas:** Mermaid, renderizado nativamente pelo Obsidian.
- **Decisões arquiteturais:** registrar como ADR antes da implementação.
- **Versionamento do README:** incrementar `version` no frontmatter e registrar em
  [Histórico de Versões](#18-histórico-de-versões).

### 13.3. Rastreabilidade de Tarefas

Toda pendência do projeto segue um caminho único, do documento à execução:

```
README.md (origem)  →  BACKLOG.md (ID + detalhe)  →  Jira (execução)
```

1. **Toda pendência recebe um ID** no [BACKLOG.md](BACKLOG.md), com prefixo por bloco:
   `GP-` governança · `INF-` infraestrutura · `IA-` inteligência artificial · `INT-` integrações ·
   `GOV-` segurança e LGPD · `REQ-` requisitos setoriais.
2. **O ID viaja para o Jira** como *label* e como prefixo do título — `[REQ-01] Checklist dos veículos`.
   Isso permite localizar qualquer item por `labels = "REQ-01"` no JQL.
3. **Toda tarefa cita a seção de origem** deste README, para que nenhuma pendência perca o contexto que a gerou.
4. **Os épicos EP01–EP08** do [PRD.md](PRD.md) §3 existem no Jira e agrupam as tarefas de produto.
5. **Ao concluir uma tarefa,** atualizar os três lugares: o status no Jira, o checkbox no `BACKLOG.md` e a
   seção correspondente deste README.

---

## 14. Roadmap por Fases

### Fase 0 — Descoberta e Fundação *(fase atual)*

- Levantamento de requisitos por setor
- Definição do escopo inicial (Jira)
- Estruturação da documentação e do catálogo de skills
- Configuração das ferramentas de gestão (Jira, GitHub, MCP)

### Fase 1 — Plataforma Base

- Setup da infraestrutura (VPS Oracle, Portainer, Traefik, Supabase)
- Autenticação, perfis e RLS
- Design system e shell da aplicação web
- Estrutura base do app mobile

### Fase 2 — Primeiros Módulos de Valor

- Área do Colaborador (documentos e POPs)
- Módulo de Frota — checklist de veículos
- Base de conhecimento com busca

### Fase 3 — Inteligência e Automação

- Ingestão de documentos e pipeline de embeddings (PGVector)
- Grafo de conhecimento (Neo4j) e RAG híbrido
- Automações n8n e integração com ERP/SASCAR via MCP

### Fase 4 — Expansão e Descomissionamento

- Módulos de Portaria, Almoxarifado, Manutenção e Mapa de Oficinas
- Treinamentos e trilhas de capacitação
- Painéis de KPIs e métricas personalizadas
- Migração e eliminação do EXP

> As fases acima são uma **proposta de sequenciamento**, ainda não validada com os solicitantes. Prazos e
> conteúdo de cada fase dependem do escopo inicial em elaboração no Jira.

---

## 15. Estado Atual e Próximos Passos

**Fase:** Descoberta / Levantamento de Requisitos. Nenhuma linha de código escrita até o momento.

### 15.1. Concluído

- [x] Criar projeto no Jira
- [x] Criar tarefa "Escopo Inicial do Projeto EVF"
- [x] Trocar registro CNAME da rota `evf.filtroamb.com.br`
- [x] Configurar MCP Jira
- [x] Estruturar catálogo local de skills (100 skills)
- [x] Elaborar Documento Oficial de Requisitos do Produto ([PRD.md](PRD.md))
- [x] Estruturar documentação arquitetural e de governança do projeto

### 15.2. Em Andamento / Pendente

O backlog completo — **38 tarefas** em 6 blocos, com contexto, prioridade MoSCoW, esforço, dependências e
critérios de aceite — está no [BACKLOG.md](BACKLOG.md) e espelhado no Jira (projeto `SCRUM`).

**Prioridade máxima da Fase 0** — destravam todo o resto:

| ID | Tarefa | Responsável | Jira |
| :-- | :--- | :--- | :-- |
| GP-01 | Criar contas no Jira (todos devem informar seus e-mails) | Equipe | SCRUM-5 |
| GP-02 | Criar repositórios no GitHub (web e mobile) | Equipe TI | SCRUM-7 |
| GP-03 | Vincular contas ao projeto no GitHub | Equipe TI | SCRUM-6 |
| GP-06 | Concluir o Escopo Inicial do Projeto EVF | Rodrigo | SCRUM-2 |
| GP-07 | Validar PRD com Victor e Manu | Rodrigo / Victor / Manu | SCRUM-27 |
| GP-09 | Atribuir responsáveis às tarefas sem dono | Coordenação TI | SCRUM-29 |
| GOV-03 | Sanear credenciais em texto puro nas configurações de MCP | Jairo | SCRUM-25 |

**Bloqueadores da implementação** — a §7.3 determina que sejam resolvidos antes de escrever código:

| ID | Tarefa | Responsável | Jira |
| :-- | :--- | :--- | :-- |
| INF-01 | Definir estratégia de ambientes (dev / homologação / produção) | Jairo | SCRUM-33 |
| INF-02 | Definir versionamento e migrações de banco de dados | Jairo / Alex | SCRUM-34 |
| INF-03 | Definir o pipeline de CI/CD | Jairo | SCRUM-35 |
| INF-04 | Fechar a stack completa do app mobile | Equipe TI | SCRUM-36 |

**Levantamento de requisitos setoriais** — REQ-01 a REQ-08, ver §4.1.

**Demais blocos** — governança (GP-04, GP-05, GP-08, GP-10 a GP-13), IA (IA-01 a IA-04), integrações
(INT-01 a INT-05) e segurança (GOV-01, GOV-02). Todos detalhados no [BACKLOG.md](BACKLOG.md).

> Fontes: [frota.md](frota.md) e a varredura completa deste README. Manter as três listas — README, BACKLOG e
> Jira — sincronizadas conforme as tarefas avançam, conforme a convenção de §13.3.

---

## 16. Pontos em Aberto

Questões que precisam de decisão ou acompanhamento:

> [!NOTE]
> A varredura completa deste documento — pontos em aberto, itens em análise, em planejamento e em orçamento —
> está consolidada como **38 tarefas acionáveis** no [BACKLOG.md](BACKLOG.md).

| # | Questão | Status / Decisão |
| :-- | :--- | :--- |
| 1 | **ERP é o Vision; VPS é a Oracle.** Esclarecida a diferença entre o ERP corporativo (Vision) e a infraestrutura de hospedagem (VPS Oracle). | ✅ Resolvido |
| 2 | **Repositórios separados** para web e mobile. | ✅ Resolvido |
| 3 | **Política formal de LGPD** (tratamento, retenção, titularidade). | Será desenvolvida futuramente |
| 4 | **Modelos de LLM** ainda não foram definidos. Um dos servidores locais que será utilizado para executar os modelos desenvolvidos pela equipe de tecnologia está em fase de orçamento de upgrade de hardware. | Em análise |
| 5 | **Critérios de sucesso e KPIs** do projeto EVF serão planejados à medida que as melhorias forem implantadas — com mais informações reais, melhores serão os critérios definidos. | Progressivo |
| 6 | **Cadência e cerimônias:** reunião semanal de alinhamento; sprints de 15 dias; demandas levantadas pelo time em conjunto com os setores. | ✅ Definido — configurar no Jira ([GP-04](BACKLOG.md)) |
| 7 | **Credenciais em texto puro** nas configurações de MCP dos harnesses de IA. Auditoria de 26/08/2026 encontrou segredos de sistemas internos armazenados sem proteção no perfil do usuário. | 🔴 Ação imediata — [GOV-03](BACKLOG.md) |
| 8 | **Papéis de Product Owner e Scrum Master** não estão nomeados, embora a metodologia adotada seja Scrum (§11). Sem PO, a priorização do backlog e o aceite das entregas ficam sem dono formal. | Em definição — [GP-05](BACKLOG.md) |
| 9 | **MCP do ERP Vision já existe** e será o utilizado, mas está configurado apenas no Gemini CLI. Precisa de auditoria de segurança, documentação e versão para o Claude Code antes de ser acoplado ao EVF. | Em análise — [INT-03](BACKLOG.md) |

---

## 17. Glossário

| Termo | Significado |
| :--- | :--- |
| **EVF** | Escritório Virtual Filtroamb |
| **HUB** | Ponto único de acesso que agrega ferramentas e informações |
| **RAG** | *Retrieval-Augmented Generation* — geração de respostas apoiada em recuperação de documentos |
| **MCP** | *Model Context Protocol* — protocolo de conexão segura entre agentes de IA e sistemas |
| **RLS** | *Row-Level Security* — controle de acesso por linha no PostgreSQL |
| **PGVector** | Extensão do PostgreSQL para armazenamento e busca de embeddings |
| **ADR** | *Architecture Decision Record* — registro formal de decisão arquitetural |
| **POP** | Procedimento Operacional Padrão |
| **EXP** | Sistema legado em uso na Filtroamb, previsto para descomissionamento |
| **SASCAR** | Fornecedor de telemetria e rastreamento veicular |
| **Harness** | Interface/ambiente de execução de agentes de IA, a ser customizado com a identidade Filtroamb |
| **Skill** | Pacote de instruções especializadas consultado por agentes de IA antes de executar tarefas |

---

## 18. Histórico de Versões

| Versão | Data | Autor | Alterações |
| :--- | :--- | :--- | :--- |
| 1.1.0 | 25/08/2026 | Equipe de Tecnologia | Estruturação e consolidação oficial do projeto Escritório Virtual Filtroamb (EVF), incluindo PRD, escopo por setores, arquitetura, stack tecnológica, camada de IA local e governança |
| 1.2.0 | 26/08/2026 | Equipe de Tecnologia | Criação do [BACKLOG.md](BACKLOG.md) a partir da varredura de pendências e pontos em aberto do README, com vínculos nas seções 12, 15.2 e 16 |
| 1.3.0 | 26/08/2026 | Equipe de Tecnologia | Alinhamento geral do vault: §8.5 reescrita (MCP por harness, situação real de cada servidor, alerta de credenciais), §4.1 e §9 com IDs do backlog, §13.3 nova (rastreabilidade README → BACKLOG → Jira), §15.2 reorganizada por prioridade com chaves do Jira, §16 com quatro pontos em aberto novos, `.mcp.json` na estrutura do repositório |

---

## Documentos Relacionados

- [PRD.md](PRD.md) — Documento Oficial de Requisitos do Produto (PRD)
- [BACKLOG.md](BACKLOG.md) — Backlog de pendências e pontos em aberto detalhados como tarefas
- [AGENTS.md](AGENTS.md) — Diretrizes de engenharia para agentes de IA
- [frota.md](frota.md) — Notas da primeira reunião com o setor de Frota
- [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md) — Matriz de roteamento de skills
