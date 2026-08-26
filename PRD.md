---
project: Escritório Virtual Filtroamb
task: Documento de Requisitos do Produto (PRD)
version: 1.2.0
author: Rodrigo Machado Meurer
requester: Denilson de Souza e Graziela de Souza
sector: Administrativo / Frota / Tecnologia
collaborators: Nilson Gama, Jairo, Alex, Victor
date: 25/08/2026
status: Aprovado para Planejamento
---

# Documento de Requisitos do Produto (PRD)
## Escritório Virtual Filtroamb (EVF)

> **Versão:** 1.2.0 | **Data:** 26/08/2026 | **Status:** Especificação Oficial de Produto  
> **Líder Técnico:** Nilson Gama | **Patrocinadores:** Denilson de Souza e Graziela de Souza

---

## Sumário Executivo

O **Escritório Virtual Filtroamb (EVF)** será uma plataforma unificada (Web Admin + App Mobile) que consolidará as ferramentas operacionais, administrativas e de suporte da Filtroamb em um ecossistema inteligente e centralizado. 

O EVF eliminará a fragmentação de ferramentas externas e formulários manuais, posicionando o colaborador no centro da experiência digital através de automações de processos (**n8n**), integração com sistemas legados e corporativos via **Model Context Protocol (MCP)** e uma camada transversal de Inteligência Artificial orientada a **GraphRAG (PGVector + Neo4j)** e modelos locais.

```mermaid
graph LR
    subgraph Usuarios ["Atores"]
        Op[Operacional / Frota / Portaria]
        Gest[Gestão & Diretoria]
    end

    subgraph EVF_Platform ["Plataforma EVF"]
        Mobile[📱 App Mobile React Native (em estudos)]
        Web[💻 Web Admin Next.js 15]
        AI[🤖 Filtroamb Copilot GraphRAG]
    end

    subgraph Data_Core ["Camada de Dados & Serviços"]
        Supa[(Supabase PG + RLS + Storage)]
        Neo[(Neo4j Knowledge Graph)]
        N8N[⚡ n8n Workflows]
        Redis[(Redis Queue/Cache)]
    end

    subgraph Enterprise ["Sistemas Corporativos"]
        Vision[ERP Vision]
        Sascar[SASCAR Telemetria]
        Jira[Jira Cloud]
    end

    Op --> Mobile
    Gest --> Web
    Mobile & Web --> Supa
    Mobile & Web --> AI
    AI --> Supa & Neo
    Supa --> N8N
    N8N --> Redis
    N8N --> Vision & Sascar & Jira
```

---

## 1. Objetivos Estratégicos & Métricas de Sucesso

### 1.1. North Star Metric (NSM)
> **Taxa de Resolução Operacional no EVF (% de processos diários de campo e administrativos executados de ponta a ponta na plataforma sem intervenção de sistemas externos ou papel).**

### 1.2. Objetivos e Resultados-Chave (OKRs)

| Objetivo Estratégico | Key Result (KR) | Meta |
| :--- | :--- | :--- |
| **Descomissionamento de Legados** | Migração e desligamento definitivo do sistema EXP no setor de Frota | 100% de adesão até o final da Fase 2 |
| **Eficiência Operacional em Campo** | Redução do tempo médio de preenchimento e validação de checklist veicular | De ~15 min (papel/disperso) para < 3 min no App |
| **Democratização do Conhecimento** | Taxa de assertividade do Filtroamb Copilot ao responder dúvidas sobre POPs e normas | > 92% de precisão sem alucinações |
| **Prevenção e Custos de Frota** | Redução de custos com manutenção corretiva por alertas preventivos de quilometragem Sascar | Redução de 18% em 6 meses |
| **Adoção e Engajamento** | Usuários Ativos Diários (DAU) sobre a base total de colaboradores operacionais | > 85% em 90 dias após rollout |

---

## 2. Personas & Mapeamento de Jobs-To-Be-Done (JTBD)

### 2.1. Persona 1: Motorista / Operador de Campo (ex: "Carlos")
- **Contexto:** Atua fora do escritório, dirige veículos da empresa em rotas de coleta/transporte ambiental.
- **Dores:** Dificuldade em reportar defeitos rápidos, preenchimento burocrático de papel, desconhecimento da oficina credenciada mais próxima em pane na estrada.
- **JTBD:** *"Quando eu assumo um veículo no início do turno, quero fazer o checklist digital em menos de 3 minutos tirando fotos rápidas, para que eu possa iniciar minha rota com segurança e conformidade legal."*

### 2.2. Persona 2: Gestora de Frota & Portaria (ex: "Manu")
- **Contexto:** Responsável pelo controle de entrada/saída, documentação, manutenções e disponibilidade dos veículos.
- **Dores:** Perda de histórico de manutenções no EXP, falta de visão em tempo real de quem está com qual veículo, dificuldade em auditar manutenções preventivas.
- **JTBD:** *"Quando um veículo atinge a quilometragem de revisão, quero ser notificada automaticamente com a relação de oficinas credenciadas e peças necessárias, para evitar que o carro quebre na rua e gere prejuízo."*

### 2.3. Persona 3: Almoxarife & Controle de EPIs (ex: "Victor")
- **Contexto:** Gerencia o estoque de insumos, ferramentas e entrega de EPIs para os colaboradores.
- **Dores:** Assinaturas físicas de fichas de EPI que se perdem, demora na baixa de itens no ERP.
- **JTBD:** *"Quando um colaborador solicita um novo EPI, quero bipar o QR Code do item e colher a assinatura na tela do celular, para comprovar a entrega juridicamente e atualizar o estoque no ERP automaticamente."*

### 2.4. Persona 4: Diretor / Solicitante Administrativo (ex: "Denilson / Graziela")
- **Contexto:** Gestão estratégica da Filtroamb, foco em governança, redução de custos e compliance.
- **Dores:** Falta de painéis em tempo real consolidados, múltiplos sistemas isolados sem rastreabilidade.
- **JTBD:** *"Quando consulto o painel executivo, quero ver o status de conformidade da frota, custos operacionais e aderência aos treinamentos em uma tela consolidada, para tomar decisões estratégicas com confiança."*

---

## 3. Requisitos Funcionais por Épico

```mermaid
mindmap
  root((Escritório Virtual Filtroamb))
    EP01_Nucleo[Épico 1: Núcleo & Segurança]
      Auth_RLS[Supabase Auth + RLS]
      Perfis_Papeis[Perfis RBAC por Setor]
      Auditoria[Logs de Auditoria Estritos]
    EP02_Colaborador[Épico 2: Hub do Colaborador]
      Area_Pessoal[Área do Colaborador]
      POPs_Vivos[POPs Interativos]
      Treinamentos[Trilhas de Capacitação]
    EP03_Frota[Épico 3: Módulo Frota]
      Checklist_Digital[Checklist Pré/Pós Viagem]
      Manutencao[Ordens de Serviço & Manutenção]
      Oficinas_Map[Mapa de Oficinas Credenciadas]
    EP04_Telemetria[Épico 4: Telemetria Sascar]
      Ingestao_Km[Sincronização de Odômetro]
      Rastreamento[Alertas & Geofencing]
    EP05_Portaria[Épico 5: Portaria & Acessos]
      Checkin_Veiculos[Entrada/Saída por Placa/QR]
      Visitantes[Registro de Visitantes]
    EP06_Almoxarifado[Épico 6: Almoxarifado & EPIs]
      Bipagem_QR[Requisição por Código de Barras]
      Ficha_EPI[Ficha de EPI com Assinatura Digital]
    EP07_IA_GraphRAG[Épico 7: IA & Copilot]
      Busca_Vetorial[PGVector Embeddings]
      Copilot_UI[Filtroamb Copilot]
    EP08_Cockpit[Épico 8: Dashboards & KPIs]
      Painel_Frota[Cockpit de Frota e Custos]
      Relatorios[Exportação PDF/Excel]
```

---

### ÉPICO 01: Plataforma Núcleo, Autenticação e Perfis (RBAC & RLS)

#### RF-01.1 — Autenticação Unificada
- **Descrição:** O sistema fornecerá login único via e-mail corporativo ou matrícula/CPF com senha criptografada e suporte a 2FA (TOTP).
- **Critérios de Aceite (Gherkin):**
  ```gherkin
  Cenário: Login com credenciais válidas
    Dado que o colaborador está na tela de autenticação
    Quando preenche seu e-mail corporativo e senha corretos
    Então o sistema autentica a sessão via Supabase Auth
    E redireciona para a interface correspondente ao seu perfil (Web Admin ou App Mobile)
  ```

#### RF-01.2 — Controle de Acesso Baseado em Papéis (RBAC) com PostgreSQL RLS
- **Papéis:** `DIRETORIA`, `GESTOR_FROTA`, `PORTARIA`, `ALMOXARIFADO`, `COLABORADOR_CAMPO`, `ADMIN_TI`.
- **Regra RLS:** Nenhuma linha de tabela poderá ser consultada ou editada sem correspondência estrita com a política RLS vinculada ao `auth.uid()` e `role`.

---

### ÉPICO 02: Hub do Colaborador, POPs e Trilhas de Treinamento

#### RF-02.1 — Visualizador de POPs (Procedimentos Operacionais Padrão)
- **Descrição:** O colaborador visualizará todos os POPs homologados da empresa com busca rápida por palavras-chave ou navegação por setor.
- **Funcionalidades:**
  - Versão mobile otimizada para leitura offline.
  - Botão de "Declaro que li e compreendi este procedimento" com registro de data/hora e IP.

#### RF-02.2 — Trilhas de Treinamento e Microlearning
- **Descrição:** Módulo de capacitação conterá vídeos curtos (hospedados no Supabase Storage), questionários de fixação e emissão de certificado digital interno.

---

### ÉPICO 03: Gestão de Frota & Logística (Substituição EXP)

#### RF-03.1 — Checklist Digital Veicular
- **Descrição:** Realização de inspeção estruturada pré-viagem e pós-viagem no App Mobile.
- **Itens do Checklist:** Nível de combustível, quilometragem inicial/final, calibração/estado dos pneus, nível de óleo/arrefecimento, documentação do veículo (CRLV), luzes/setas, estepe/ferramentas e fotos obrigatórias dos 4 ângulos do veículo.
- **Critérios de Aceite:**
  ```gherkin
  Cenário: Envio de checklist com não conformidade grave
    Dado que o motorista identificou "Pneu furado/careca" no checklist
    Quando submete o checklist com a foto obrigatória
    Então o status do veículo no sistema muda imediatamente para "INDISPONÍVEL / EM MANUTENÇÃO"
    E uma notificação de alta prioridade é enviada para a equipe de Frota no Web Admin e WhatsApp
  ```

#### RF-03.2 — Mapa Interativo de Oficinas Credenciadas
- **Descrição:** Mapa integrado com suporte a GPS apresentará oficinas mecânicas, autoelétricas, postos credenciados e guinchos parceiros em um raio de proximidade do condutor.

#### RF-03.3 — Gestão de Ordens de Serviço (OS) de Manutenção
- **Descrição:** Fluxo de abertura, cotação, aprovação e fechamento de manutenções preventivas e corretivas com upload de notas fiscais e relatórios técnicos.

---

### ÉPICO 04: Telemetria & Integração SASCAR

#### RF-04.1 — Ingestão Contínua de Odômetro e Localização
- **Descrição:** O motor de automação (n8n) consumirá a API da SASCAR a cada 15 minutos (ou via Webhook de ignição) para atualizar a quilometragem acumulada de cada veículo na tabela `veiculos`.

#### RF-04.2 — Disparo de Manutenção Preditiva por KM
- **Regra de Negócio:** Quando `km_atual >= km_ultima_revisao + km_intervalo_revisao - 500km`, o sistema agendará automaticamente uma OS preventiva e alertará o gestor de frota.

---

### ÉPICO 05: Sistema de Portaria & Controle de Acessos

#### RF-05.1 — Registro Rápido de Entrada/Saída de Veículos
- **Descrição:** Interface simplificada para tablet/smartphone na guarita permitirá registrar entrada e saída de veículos da frota por leitura de placa (OCR) ou seleção rápida da frota ativa.
- **Validação:** Não permitirá saída de veículo sem checklist válido nas últimas 12 horas.

#### RF-05.2 — Controle de Visitantes e Prestadores
- **Descrição:** Cadastro de visitantes com captura de foto do documento, indicação do setor de destino e registro de crachá provisório.

---

### ÉPICO 06: Almoxarifado Digital & Gestão de EPIs

#### RF-06.1 — Ficha de EPI Digital com Assinatura na Tela
- **Descrição:** O almoxarife registrará a entrega de botina, luva, óculos ou máscara com leitura do código de barras do CA (Certificado de Aprovação), e o colaborador assinará digitalmente com o dedo na tela do dispositivo.
- **Validade Jurídica:** Geração de PDF assinado com hash criptográfico SHA-256 e arquivamento no Supabase Storage.

#### RF-06.2 — Integração de Baixa com ERP Vision via MCP
- **Descrição:** Toda saída confirmada disparará um comando via conector MCP para atualizar o saldo de estoque no ERP Vision.

---

### ÉPICO 07: Camada de Inteligência Transversal (GraphRAG, Modelos Locais & Copilot)

#### RF-07.1 — Modelos Locais & Privacidade de Dados
- **Infraestrutura On-Premise:** A Filtroamb desenvolverá seus próprios modelos de IA executados em servidores locais via **Ollama**.
- **Segurança de Dados Sensíveis:** Todos os dados corporativos, financeiros, operacionais e de clientes serão processados exclusivamente em ambiente local, sem trafegar para APIs externas de IA.
- **Status da Arquitetura & Hardware:** A equipe de tecnologia está desenvolvendo a arquitetura da camada de IA e realizando orçamento de upgrade de hardware no servidor local dedicado à execução dos modelos.
- **Aplicações no Dia a Dia:**
  - **Automação e Validação de Informações:** Verificação inteligente de formulários, checklists e processos operacionais.
  - **Análise de Dados:** Geração de insights operacionais e financeiros com dashboards inteligentes.
  - **Atendimento ao Cliente:** Assistentes inteligentes para direcionamento e resolução automatizada de demandas.

#### RF-07.2 — Indexação Vetorial e Grafo de Conhecimento (GraphRAG)
- **PGVector:** Armazenará embeddings textuais de POPs, manuais e políticas corporativas.
- **Neo4j:** Mapeará relacionamentos complexos: `(:Colaborador)-[:PERTENCE_AO]->(:Setor)-[:EXECUTA]->(:Processo)-[:REGULADO_POR]->(:POP)`.

#### RF-07.3 — Filtroamb Copilot & Protocolo MCP
- **Interface Conversacional:** Assistente inteligente acessível no App e Web Admin onde o colaborador perguntará dúvidas e receberá respostas precisas citando a fonte oficial do documento.
- **Conectores MCP (Model Context Protocol):**
  - `MCP Jira`: Leitura e escrita de tarefas e backlog (Configurado).
  - `MCP Localhost Sequential Thinking`: Capacidades cognitivas de reflexão encadeada e busca semântica vetorial locais (Configurado no Gemini CLI; registrado em `.mcp.json` para o Claude Code).
  - `MCP ERP (Vision)`: Integração com ERP corporativo — **já construído pelo Jairo e confirmado como o conector oficial**. Configurado hoje apenas no Gemini CLI; requer auditoria de segurança, documentação e versão para o Claude Code antes do acoplamento (BACKLOG INT-03).
  - `MCP Supabase` & `MCP n8n`: Conectores de banco e automações (A implementar — BACKLOG INT-01 e INT-02).

> **Governança de credenciais:** nenhum conector MCP deve armazenar segredos em texto puro em arquivo de
> configuração. Ver `AGENTS.md` e a tarefa GOV-03 do `BACKLOG.md`.

---

### ÉPICO 08: Cockpit Executivo, Métricas e KPIs (Web Admin)

#### RF-08.1 — Dashboard Operacional de Frota
- **KPIs:** % de Disponibilidade da Frota, Custo Médio por KM Rodado, Tempo Médio de Resolução de OS (MTTR), Índice de Conformidade de Checklists.

#### RF-08.2 — Relatórios e Exportação
- **Descrição:** Exportação parametrizada de relatórios em PDF com layout corporativo e planilhas XLSX para auditoria ambiental e financeira.

---

## 4. Requisitos Não-Funcionais (RNF)

```mermaid
graph TD
    subgraph RNF ["Requisitos Não-Funcionais"]
        P[⚡ Performance: Resposta Web < 300ms / App < 200ms]
        S[🔒 Segurança: TLS 1.3 + RLS Estrito + Criptografia AES-256]
        O[📶 Offline-First: SQLite Local + Sync Fila no App]
        L[⚖️ LGPD: Anonimização + Retenção de Logs 5 anos]
        A[🚀 Disponibilidade: 99.8% SLA em VPS Oracle + Vercel]
    end
```

| Categoria | ID | Especificação Técnica |
| :--- | :--- | :--- |
| **Performance** | RNF-01 | Tempo de carregamento inicial do Web Admin (FCP) < 1.2s; chamadas de API < 300ms (P95). |
| **Mobile & Offline** | RNF-02 | O App Mobile deve permitir preenchimento de checklist e consulta básica de POPs em modo 100% offline, enfileirando dados no SQLite local com sincronização automática ao restabelecer rede. |
| **Segurança & RLS** | RNF-03 | Todas as tabelas no PostgreSQL devem possuir `ENABLE ROW LEVEL SECURITY`. Autenticação via JWT com rotação de chaves. |
| **Conformidade LGPD**| RNF-04 | Dados pessoais de colaboradores e visitantes protegidos com pseudonimização. Logs de auditoria imutáveis com retenção mínima de 5 anos. |
| **Escalabilidade** | RNF-05 | Arquitetura preparada para suportar até 500 usuários concorrentes simultâneos sem degradação de throughput. |
| **Compatibilidade** | RNF-06 | Web compatível com Chrome 110+, Edge, Safari e Firefox modernos; App compatível com Android 10+ e iOS 16+. |

---

## 5. Modelo de Dados Relacional & Grafo (ERD)

```mermaid
erDiagram
    USUARIOS ||--o{ PERFIS : possui
    USUARIOS ||--o{ CHECKLISTS : executa
    USUARIOS ||--o{ ENTREGAS_EPI : recebe
    
    VEICULOS ||--o{ CHECKLISTS : inspecionado_em
    VEICULOS ||--o{ ORDENS_SERVICO : mantido_em
    VEICULOS ||--o{ REGISTROS_PORTARIA : transita_em
    
    OFICINAS ||--o{ ORDENS_SERVICO : executa_manutencao
    
    POPS ||--o{ TREINAMENTOS : vincula_a
    USUARIOS ||--o{ TREINAMENTOS_HISTORICO : realiza
    
    USUARIOS {
        uuid id PK
        string email UK
        string nome_completo
        string cpf UK
        string setor
        string cargo
        string role
        boolean ativo
        timestamp created_at
    }

    VEICULOS {
        uuid id PK
        string placa UK
        string modelo
        string marca
        int ano
        string status "DISPONIVEL | MANUTENCAO | EM_ROTA"
        int km_atual
        int km_proxima_revisao
        timestamp last_telemetry_at
    }

    CHECKLISTS {
        uuid id PK
        uuid veiculo_id FK
        uuid condutor_id FK
        string tipo "PRE_VIAGEM | POS_VIAGEM"
        jsonb itens_inspecao
        text[] fotos_urls
        boolean status_aprovado
        text observacoes
        timestamp data_execucao
    }

    ORDENS_SERVICO {
        uuid id PK
        uuid veiculo_id FK
        uuid oficina_id FK
        string tipo "PREVENTIVA | CORRETIVA"
        string status "ABERTA | APROVADA | CONCLUIDA"
        decimal valor_estimado
        decimal valor_final
        timestamp data_abertura
        timestamp data_conclusao
    }

    ENTREGAS_EPI {
        uuid id PK
        uuid colaborador_id FK
        uuid almoxarife_id FK
        string item_nome
        string ca_numero
        int quantidade
        text assinatura_base64
        string hash_comprovante
        timestamp data_entrega
    }
```

---

## 6. Arquitetura de Integrações & Protocolo MCP

```mermaid
sequenceDiagram
    autonumber
    participant App as 📱 App / Web Admin
    participant Supa as 🗄️ Supabase Backend
    participant N8N as ⚡ n8n Orchestrator
    participant MCP as 🔌 Servidor MCP
    participant ERP as 🏢 ERP Vision
    participant Sascar as 📡 SASCAR API

    Note over App,Sascar: Fluxo 1: Telemetria Sascar -> EVF
    N8N->>Sascar: GET /api/v2/telemetria/odometro (Cron 15 min)
    Sascar-->>N8N: Dados de telemetria + KM atual
    N8N->>Supa: UPDATE veiculos SET km_atual = :km
    
    Note over App,ERP: Fluxo 2: Baixa de EPI no ERP Vision
    App->>Supa: POST /entregas_epi (com assinatura digital)
    Supa-->>N8N: Webhook (Novo Registro de EPI)
    N8N->>MCP: CallTool("erp_dar_baixa_insumo", { item, qty, colaborador })
    MCP->>ERP: Transação SQL / API ERP Vision
    ERP-->>MCP: Sucesso (Status 200 OK)
    MCP-->>N8N: Confirmação de baixa
    N8N->>Supa: UPDATE entregas_epi SET status_erp = 'SINCRONIZADO'
```

---

## 7. Matriz de Priorização (MoSCoW & RICE Score)

| Funcionalidade / Item de Escopo | Épico | Reach | Impact | Confidence | Effort | RICE Score | Classificação MoSCoW |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Auth + RLS + Perfis RBAC** | Épico 01 | 100 | 3.0 (Massive) | 100% | 1.0 (XS) | **300.0** | 🔴 **Must Have** |
| **Checklist Veicular Digital com Fotos** | Épico 03 | 80 | 3.0 (Massive) | 90% | 1.5 (S) | **144.0** | 🔴 **Must Have** |
| **Portaria: Entrada/Saída de Veículos** | Épico 05 | 70 | 2.0 (High) | 90% | 1.0 (XS) | **126.0** | 🔴 **Must Have** |
| **Visualizador de POPs & Confirmação de Leitura** | Épico 02 | 90 | 2.0 (High) | 90% | 1.5 (S) | **108.0** | 🔴 **Must Have** |
| **Ingestão Telemetria SASCAR (Odômetro)** | Épico 04 | 60 | 2.0 (High) | 80% | 1.0 (XS) | **96.0** | 🟡 **Should Have** |
| **Mapa Interativo de Oficinas Credenciadas**| Épico 03 | 50 | 2.0 (High) | 90% | 1.0 (XS) | **90.0** | 🟡 **Should Have** |
| **Ficha de EPI Digital com Assinatura** | Épico 06 | 60 | 2.0 (High) | 80% | 1.5 (S) | **64.0** | 🟡 **Should Have** |
| **Filtroamb Copilot (GraphRAG Neo4j + PGVector)** | Épico 07 | 80 | 3.0 (Massive) | 70% | 3.0 (M) | **56.0** | 🟢 **Could Have** |
| **Conector Bidirecional ERP Vision via MCP** | Épico 06 | 50 | 2.0 (High) | 70% | 2.5 (M) | **28.0** | 🟢 **Could Have** |
| **Treinamentos em Vídeo Gamificados** | Épico 02 | 40 | 1.0 (Medium) | 80% | 2.0 (M) | **16.0** | ⚪ **Won't Have (Fase 4)** |

---

## 8. Matriz de Riscos & Planos de Mitigação

| # | Risco Identificado | Severidade | Probabilidade | Estratégia de Mitigação |
| :- | :--- | :--- | :--- | :--- |
| **R1** | Falha de sinal de internet em rotas rurais durante checklist | **Alta** | **Alta** | Arquitetura **Offline-First**: dados salvos no SQLite local com retry automático em background. |
| **R2** | Resistência dos motoristas na transição do papel/EXP para o App | **Alta** | **Média** | Interface ultra simplificada (menos de 5 cliques), gamificação positiva e workshops práticos de onboarding. |
| **R3** | Atraso no fornecimento das credenciais da API atualizada SASCAR | **Média** | **Média** | Criação de camada de *Mock Adapter* na Fase 1 permitindo input manual do odômetro até liberação da API. |
| **R4** | Alucinação da IA ao responder sobre procedimentos operacionais | **Alta** | **Baixa** | Uso de **GraphRAG estrito com fallback**: se a similaridade for < 82%, a IA declara que não localizou no POP oficial. |
| **R5** | Conflito na sincronização com ERP Vision | **Média** | **Média** | Padrão **Idempotency Keys** em todas as transações orquestradas pelo n8n com fila de reprocessamento no Redis. |

---

## 9. Plano de Rollout & Dependências

```mermaid
gantt
    title Cronograma de Rollout - EVF
    dateFormat  YYYY-MM-DD
    section Sprint 1-2: Fundação & Frota MVP
    Supabase Schema + Auth RLS           :sp1, 2026-09-01, 10d
    App Mobile: Checklist & Portaria     :sp2, 2026-09-11, 15d
    Web Admin: Painel Frota & Oficinas   :sp3, 2026-09-11, 15d
    POPs & Documentos                    :sp4, 2026-09-26, 10d
    section Sprint 3-4: Conectividade & Estoque
    Conector Sascar Telemetria           :sp5, 2026-10-06, 12d
    Descomissionamento EXP Frota         :sp6, 2026-10-18, 14d
    Almoxarifado & Assinatura EPI        :sp7, 2026-10-18, 14d
    MCP Conector ERP Vision              :sp8, 2026-11-01, 15d
    section Sprint 5-6: IA & Expansão
    GraphRAG (PGVector + Neo4j)          :sp9, 2026-11-16, 20d
    Filtroamb Copilot Assistant          :sp10, 2026-12-06, 15d
    Cockpit Executivo & Analytics BI     :sp11, 2026-12-06, 15d
```

---

> [!WARNING]
> **Este cronograma ainda não está validado e depende de três pré-condições.**
>
> 1. **Validação com os solicitantes** — o sequenciamento das fases não foi aprovado por Denilson e Graziela
>    (BACKLOG GP-08), e depende do fechamento do Escopo Inicial (GP-06).
> 2. **Bloqueadores de implementação** — o README §7.3 determina que a estratégia de ambientes, o versionamento
>    de banco e o pipeline de CI/CD sejam definidos **antes** do início da implementação (BACKLOG INF-01,
>    INF-02, INF-03). A Sprint 1 não deve começar antes disso.
> 3. **Descomissionamento do EXP** — a barra `sp6` parte de 18/10/2026, mas o diagnóstico que sustentaria esse
>    prazo ainda não foi feito (BACKLOG REQ-06). É a maior fonte de escopo desconhecido do projeto: ou o
>    diagnóstico é priorizado, ou a data sai do cronograma até que exista.
>
> Nenhuma linha de código foi escrita até o momento (README §15).

---

## 10. Documentos e Referências de Engenharia

- [README.md](README.md) — Visão Geral do Repositório e Índice Mestre
- [BACKLOG.md](BACKLOG.md) — Backlog de pendências, com IDs rastreáveis ao Jira e critérios de aceite
- [AGENTS.md](AGENTS.md) — Diretrizes de Engenharia e Protocolo de Agentes
- [frota.md](frota.md) — Ata da Reunião Inicial com o Setor de Frota
- [.agents/rules/skill-routing-protocol.md](.agents/rules/skill-routing-protocol.md) — Matriz Técnica de Skills e Protocolos

---

## 11. Histórico de Versões

| Versão | Data | Autor | Alterações |
| :--- | :--- | :--- | :--- |
| 1.1.0 | 25/08/2026 | Rodrigo Machado Meurer | Elaboração do PRD oficial: épicos, critérios em Gherkin, ERD, matriz RICE, riscos e plano de rollout |
| 1.2.0 | 26/08/2026 | Equipe de Tecnologia | RF-07.3 atualizado com a situação real dos conectores MCP por harness e a governança de credenciais; ressalva de validação e bloqueadores adicionada ao §9; marcadores de progresso removidos do Gantt (nenhuma linha de código escrita); [BACKLOG.md](BACKLOG.md) incluído nas referências |
