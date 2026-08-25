---
project: Escritório Virtual Filtroamb
task: Estrutura do Projeto
version: 1.2.0
developer: Rodrigo Machado Meurer
requester: Denilson de Souza e Graziela de Souza
sector: Administrativo
collaborators: Nilson Gama, Jairo, Alex, Vitor
date: 25/08/2026
status: Descoberta / PRD Elaborado
---

# Escritório Virtual Filtroamb (EVF)

> HUB de ferramentas digitais inteligentes que coloca o colaborador da Filtroamb no centro do ecossistema tecnológico da empresa.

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

O **Escritório Virtual da Filtroamb** é um HUB de ferramentas digitais que tem como objetivo transformar a
interação do colaborador com a empresa através da tecnologia.

Hoje cada colaborador utiliza ferramentas independentes e separadas, frequentemente externas ao ambiente da
empresa. Isso gera dispersão de informação, retrabalho, ausência de rastreabilidade e uma curva de adoção
alta a cada nova solução introduzida.

### 1.2. Proposta de Valor

Em vez de cada colaborador buscar soluções em locais externos, todas as ferramentas passam a estar
disponíveis **no mesmo ecossistema**, com identidade visual, autenticação, permissões e base de conhecimento
unificadas.

| Situação Atual | Situação Alvo (EVF) |
| :--- | :--- |
| Ferramentas dispersas e externas | Ecossistema único e integrado |
| Conhecimento não centralizado | Base de conhecimento com busca inteligente (RAG) |
| Processos manuais e repetitivos | Automações orquestradas (n8n, agentes de IA) |
| Dados fragmentados entre sistemas | Integração com ERP e sistemas internos via MCP/API |
| Indicadores calculados manualmente | Painéis interativos com KPIs e métricas personalizadas |

### 1.3. Missão da Equipe de Tecnologia

Desenvolver um ambiente tecnológico poderoso seguindo as melhores metodologias e práticas de desenvolvimento,
com foco em **Inteligência Artificial e Automação**.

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
| **Colaborador no centro** | Cada funcionalidade nasce de uma dor real levantada com o setor. |
| **Um ecossistema, não um portal de links** | Autenticação, dados e permissões compartilhados entre módulos. |
| **IA como camada transversal** | IA não é um módulo isolado — atravessa busca, automação e suporte. |
| **Mobile é cidadão de primeira classe** | O colaborador de campo (frota, portaria) acessa pelo celular. |
| **Documentar antes de codificar** | Requisitos e decisões registrados antes da implementação. |
| **Padrões de engenharia obrigatórios** | Ver `AGENTS.md` e `.agents/rules/`. |

---

## 3. Público-Alvo e Setores

O EVF atende **todos os colaboradores da Filtroamb**, com módulos específicos por setor.

| Setor | Envolvidos identificados | Necessidades mapeadas |
| :--- | :--- | :--- |
| **Administrativo** | Denilson de Souza, Graziela de Souza | Solicitantes do projeto; processos administrativos, documentos |
| **Frota** | Manu, Victor | Checklist de veículos, controle de manutenção, mapa de oficinas, telemetria |
| **Almoxarifado** | Victor | Aplicativo de controle de estoque (a avaliar) |
| **Portaria** | Manu | Sistema de controle de portaria |
| **Tecnologia** | Rodrigo Machado Meurer, Nilson Gama, Jairo, Alex, Vitor | Desenvolvimento, infraestrutura, integrações |
| **Treinamento / RH** | Tony (ideia original) | Treinamentos, POPs, onboarding |

> As necessidades acima estão em fase de **levantamento de requisitos**. O detalhamento das conversas por
> setor fica em documentos dedicados (ex.: [frota.md](frota.md)).

---

## 4. Escopo do Produto

> [!IMPORTANT]
> O detalhamento completo de requisitos funcionais por épico, critérios de aceite em Gherkin, modelo de dados ERD, matriz RICE e contratos de integração está formalizado no **[PRD.md](PRD.md)**.

### 4.1. Módulos Previstos

Consolidado a partir do PRD oficial e das reuniões de descoberta setoriais.

#### Núcleo (plataforma)

| Módulo | Descrição | Origem |
| :--- | :--- | :--- |
| Autenticação e Perfis | Login único, perfis por setor e cargo | PRD |
| Área do Colaborador | Espaço pessoal com documentos, POPs e informações | Reunião Frota |
| Base de Conhecimento | Documentos internos com busca semântica (RAG) | PRD |
| Painéis e KPIs | Dashboards visuais interativos e métricas personalizadas | PRD |
| Formulários e Validações | Captura estruturada de dados com regras de negócio | PRD |
| Treinamentos | Trilhas de capacitação para colaboradores | Tony / Reunião Frota |
| POPs | Procedimentos Operacionais Padrão publicados no app | Reunião Frota |

#### Setoriais

| Módulo | Setor | Status do requisito |
| :--- | :--- | :--- |
| Checklist de Veículos | Frota | Victor levantará os requisitos |
| Controle de Manutenção | Frota | Victor levantará os requisitos |
| Mapa de Oficinas | Frota | A detalhar |
| Sistema da Portaria | Portaria | Manu levantará os requisitos |
| Almoxarifado | Almoxarifado | Victor avaliará aplicativo existente |
| Migração / Eliminação do EXP | Transversal | Diagnóstico pendente |

### 4.2. Fora de Escopo (por ora)

- Substituição do ERP corporativo — o EVF **integra**, não substitui.
- Módulos financeiros e fiscais.
- Atendimento a públicos externos (clientes/fornecedores) — o foco inicial é interno.

> O escopo formal está em elaboração na tarefa **"Escopo Inicial do Projeto EVF"** (Jira).

---

## 5. Arquitetura

### 5.1. Visão de Contexto

```mermaid
graph TB
    subgraph Usuarios["Colaboradores Filtroamb"]
        ADM["Administrativo"]
        FRO["Frota / Campo"]
        POR["Portaria"]
    end

    subgraph EVF["Escritório Virtual Filtroamb"]
        WEB["Web App<br/>Next.js"]
        APP["App Mobile<br/>React Native"]
        API["Backend / API<br/>Supabase"]
        IA["Camada de IA<br/>RAG + Agentes"]
        AUT["Automações<br/>n8n"]
    end

    subgraph Externos["Sistemas Externos"]
        ERP["ERP Vision"]
        SAS["SASCAR<br/>Telemetria"]
        JIRA["Jira"]
    end

    ADM --> WEB
    FRO --> APP
    POR --> APP
    WEB --> API
    APP --> API
    API --> IA
    API --> AUT
    AUT --> ERP
    AUT --> SAS
    AUT --> JIRA
    IA --> API
```

### 5.2. Visão de Containers

```mermaid
graph LR
    subgraph Cloud["Nuvem"]
        VER["Vercel<br/>Web Admin"]
    end

    subgraph VPS["VPS Oracle"]
        TRA["Traefik<br/>Proxy reverso + TLS"]
        PTN["Portainer<br/>Gestão de containers"]
        SUP["Supabase self-hosted<br/>Auth + DB + Storage + Realtime"]
        PGV["PostgreSQL + PGVector<br/>Dados + Embeddings"]
        NEO["Neo4j<br/>Grafo de conhecimento"]
        RED["Redis<br/>Cache + Filas"]
        N8N["n8n<br/>Automações"]
    end

    subgraph Local["Servidores On-Premise"]
        LLM["Modelos locais<br/>LLM / Visão"]
    end

    VER --> TRA
    TRA --> SUP
    TRA --> N8N
    SUP --> PGV
    SUP --> RED
    SUP --> NEO
    N8N --> NEO
    N8N --> LLM
```

### 5.3. Decisões Arquiteturais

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
| Mobile | **React Native** | Aplicativo do colaborador (campo e escritório) |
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
| `dashboard.filtroamb.com.br` | Painel / Web Admin | Registro CNAME já ajustado |

### 7.2. Topologia

- **Camada pública (Vercel):** aplicação web entregue via CDN, com deploy contínuo a partir do GitHub.
- **Camada autogerida (VPS Oracle):** Traefik expõe apenas os serviços necessários; Portainer administra os
  containers; Supabase, Neo4j, Redis e n8n executam em rede interna.
- **Camada on-premise:** servidores locais executam modelos de LLM e visão computacional para cargas que não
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

A IA é uma **camada transversal** do EVF, não um módulo isolado.

### 8.1. RAG Híbrido

O projeto prevê **RAG (Retrieval-Augmented Generation)** combinando duas estratégias de recuperação:

- **Busca vetorial (PGVector):** similaridade semântica sobre documentos, POPs, treinamentos e base de
  conhecimento.
- **Busca em grafo (Neo4j):** relações explícitas entre entidades corporativas (colaborador → setor →
  processo → documento → veículo, etc.).

A combinação permite responder tanto perguntas abertas ("como faço a abertura de uma OS?") quanto perguntas
relacionais ("quais POPs se aplicam ao setor de frota?").

### 8.2. Agentes e MCP

- **MCP (Model Context Protocol):** protocolo padrão para expor sistemas internos (ERP, bancos, APIs) a
  agentes de IA de forma segura e auditável.
- **MCP Jira:** já configurado, permitindo que agentes consultem e atualizem o backlog do projeto.
- **Harness customizado:** interface de IA a ser personalizada com as informações e a identidade visual da
  Filtroamb.

### 8.3. Modelos Locais

Modelos de linguagem e de visão computacional executados em servidores on-premise, para os casos em que os
dados não devem trafegar para provedores externos.

### 8.4. Automação

O **n8n** orquestra as automações entre EVF, ERP, telemetria e ferramentas de gestão — desde sincronizações
periódicas até fluxos disparados por eventos da aplicação.

---

## 9. Integrações

| Integração | Direção | Situação | Responsável |
| :--- | :--- | :--- | :--- |
| **ERP Vision** | Leitura de dados mestres | A especificar | Equipe TI |
| **SASCAR** (telemetria) | Leitura de dados de frota | Aguardando API atualizada | Victor solicita ao Tony |
| **Jira** (MCP) | Leitura e escrita de tarefas | Concluída | Rodrigo |
| **GitHub** | Código e colaboração | Projeto a criar | Equipe TI |
| **EXP** (legado) | Migração / descomissionamento | Diagnóstico pendente | A definir |

> Integrações com sistemas externos devem ser especificadas via **OpenAPI** e implementadas com os padrões de
> autenticação descritos em [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md).

---

## 10. Segurança, Acessos e LGPD

| Tema | Diretriz |
| :--- | :--- |
| **Autenticação** | Supabase Auth como provedor único de identidade |
| **Autorização** | **Row-Level Security (RLS)** estrito no PostgreSQL — regra no banco, não apenas na aplicação |
| **Segregação por setor** | Colaborador acessa apenas os dados do seu escopo funcional |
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

| Nome | Papel | Setor |
| :--- | :--- | :--- |
| Rodrigo Machado Meurer | Desenvolvedor / Responsável técnico | Tecnologia |
| Denilson de Souza | Solicitante | Administrativo |
| Graziela de Souza | Solicitante | Administrativo |
| Nilson Gama | Colaborador | Tecnologia |
| Jairo | Colaborador | Tecnologia |
| Alex | Colaborador | Tecnologia |
| Vitor | Colaborador | Tecnologia |
| Manu | Interlocutora de requisitos | Frota / Portaria |
| Victor | Levantamento de requisitos | Frota / Almoxarifado |
| Tony | Origem de demandas (treinamentos, SASCAR) | A confirmar |

### 11.3. Ferramentas de Gestão

| Ferramenta | Uso | Status |
| :--- | :--- | :--- |
| **Jira** | Backlog, sprints, tarefas | Projeto criado |
| **GitHub** | Código, revisões, versionamento | Projeto a criar |
| **Obsidian** | Documentação viva do projeto | Em uso (este repositório) |

---

## 12. Estrutura do Repositório

Este repositório é o **vault de documentação** do projeto. Ainda **não contém código-fonte** — a base de
código será criada no GitHub, em repositório próprio.

```
Escritório Virtual - Filtroamb/
├── README.md                    # Este documento — visão geral e índice mestre
├── PRD.md                       # Documento Oficial de Requisitos do Produto (PRD)
├── AGENTS.md                    # Diretrizes para agentes de IA neste repositório
├── frota.md                     # Notas da 1ª reunião com o setor de Frota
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

Todo documento do vault inicia com frontmatter YAML:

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
- [x] Trocar registro CNAME da rota `dashboard.filtroamb.com.br`
- [x] Configurar MCP Jira
- [x] Estruturar catálogo local de skills (100 skills)
- [x] Elaborar Documento Oficial de Requisitos do Produto ([PRD.md](PRD.md))
- [x] Estruturar documentação arquitetural e de governança do projeto

### 15.2. Em Andamento / Pendente

| Tarefa | Responsável |
| :--- | :--- |
| Criar contas no Jira (todos devem informar seus e-mails) | Equipe |
| Criar projeto no GitHub | Equipe TI |
| Vincular contas ao projeto no GitHub | Equipe TI |
| Customizar o Harness com informações e identidade visual da Filtroamb | Rodrigo |
| Validar PRD com Victor e Manu (Checklist, Manutenção, Portaria) | Rodrigo / Victor / Manu |
| Avaliar aplicativo existente de Almoxarifado | Victor |
| Diagnosticar cenário atual do EXP (setores usuários, requisitos, plano de migração) | A definir |
| Solicitar API atualizada do SASCAR | Victor → Tony |
| Detalhar mapa com oficinas credenciadas | A definir |
| Estruturar módulo de treinamentos | A definir (origem: Tony) |
| Definir POPs a publicar na área do colaborador | A definir |

> Fonte: [frota.md](frota.md). Manter as duas listas sincronizadas conforme as tarefas avançam.

---

## 16. Pontos em Aberto

Questões que precisam de decisão antes do início da implementação:

| # | Questão | Impacto |
| :-- | :--- | :--- |
| 1 | **ERP: "Vision" ou "Oracle"?** O PRD cita `Vision "ERP"`, enquanto `AGENTS.md` e o protocolo de skills mencionam "Oracle ERP". "VPS Oracle" refere-se à infraestrutura, não ao ERP. | Define a estratégia de integração |
| 2 | Estratégia de ambientes (dev/homolog/prod) e pipeline de CI/CD | Bloqueia o início do desenvolvimento |
| 3 | Monorepo (web + mobile) ou repositórios separados | Estrutura do projeto no GitHub |
| 4 | Política formal de LGPD (tratamento, retenção, titularidade) | Requisito legal |
| 5 | Quais modelos de LLM serão executados on-premise e em qual hardware | Dimensionamento de infraestrutura |
| 6 | Critérios de sucesso e KPIs do próprio projeto EVF | Medição do valor entregue |
| 7 | Cadência de sprints, papéis Scrum e definição de "pronto" | Organização do time |
| 8 | Grafia do colaborador: "Vitor" (frontmatter) ou "Victor" ([frota.md](frota.md)) — mesma pessoa? | Consistência da documentação |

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
| 1.2.0 | 25/08/2026 | Rodrigo Machado Meurer | Elaboração do PRD oficial ([PRD.md](PRD.md)), detalhamento dos 8 épicos funcionais, modelo de dados ERD, RAG híbrido (PGVector + Neo4j), telemetria SASCAR, matriz RICE/MoSCoW e atualização das tarefas |
| 1.1.0 | 25/08/2026 | Rodrigo Machado Meurer | Expansão do README: sumário, arquitetura com diagramas, stack detalhada, integrações, segurança/LGPD, estrutura do repositório, convenções, roadmap, estado atual, pontos em aberto e glossário |
| 1.0.1 | 25/08/2026 | Rodrigo Machado Meurer | Contexto do projeto e PRD inicial |

---

## Documentos Relacionados

- [PRD.md](PRD.md) — Documento Oficial de Requisitos do Produto (PRD)
- [AGENTS.md](AGENTS.md) — Diretrizes de engenharia para agentes de IA
- [frota.md](frota.md) — Notas da primeira reunião com o setor de Frota
- [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md) — Matriz de roteamento de skills
