# 0001 — Arquitetura de Servidor MCP Local com Memória Vetorial Offline

* **Data:** 2026-08-26
* **Status:** Aceito
* **Decisores:** Time de Arquitetura de IA / Antigravity

---

## Contexto e Problema
Agentes de IA que operam em projetos complexos necessitam de persistência de contexto, planos de múltiplos passos e capacidade de recuperar análises passadas entre diferentes conversas e sessões de trabalho.

Depender de APIs externas para embeddings ou bancos vetoriais em nuvem introduz custos adicionais, latência de rede e riscos de vazamento de dados sensíveis do código.

## Alternativas Consideradas
* **Opção 1 (APIs de Nuvem):** OpenAI Embeddings + Pinecone / Weaviate Cloud.
* **Opção 2 (Memória Apenas em Memória RAM):** Servidores MCP sem persistência em disco.
* **Opção 3 (Servidor MCP Local com LanceDB Offline):** Armazenamento em disco via LanceDB e embeddings locais com `@huggingface/transformers` (`all-MiniLM-L6-v2`).

## Decisão Escolhida
Adotou-se a **Opção 3**. O servidor MCP `localhost-sequential-thinking` roda localmente no ecossistema Node.js da aplicação, utiliza o LanceDB embarcado para armazenamento vetorial e executa embeddings 100% offline.

## Consequências
### Positivas
* **Privacidade Total:** Nenhum dado de raciocínio, plano ou código sai da máquina do desenvolvedor.
* **Custo Zero de API:** Não depende de tokens de embedding pagos.
* **Persistência Trans-Sessão:** Permite resgatar raciocínios e tarefas via `memory_search` em novas sessões.

### Riscos ou Trade-offs
* Download inicial único de ~22MB do modelo HuggingFace na primeira chamada ao MCP.
* O diretório `data/` do LanceDB deve ser mantido no `.gitignore` para evitar comitar dados locais dos desenvolvedores.
