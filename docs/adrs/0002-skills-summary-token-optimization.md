# 0002 — Otimização de Tokens via Índice de Metadados e Caminhos Relativos

* **Data:** 2026-08-26
* **Status:** Aceito
* **Decisores:** Time de Arquitetura de IA / Antigravity

---

## Contexto e Problema
O repositório template oferece mais de 46 habilidades (*skills*) pré-instaladas. Se o agente lesse todos os arquivos `SKILL.md` completos na inicialização da conversa, milhares de tokens seriam consumidos inutilmente a cada requisição.

Além disso, caminhos absolutos locais (`file:///Users/...`) quebrariam a portabilidade quando o repositório fosse clonado por outros desenvolvedores.

## Alternativas Consideradas
* **Opção 1 (Leitura Completa):** Carregar todas as skills em cada prompt.
* **Opção 2 (Busca cega sem índice):** O agente tenta adivinhar o nome da skill sem ter um catálogo.
* **Opção 3 (Índice de Metadados `.agents/SKILLS_SUMMARY.md` com Caminhos Relativos):** O agente lê apenas a tabela concisa de metadados e abre o `SKILL.md` completo apenas quando a skill for acionada.

## Decisão Escolhida
Adotou-se a **Opção 3**. O índice `.agents/SKILLS_SUMMARY.md` é mantido atualizado com caminhos relativos portáteis (`skills/<nome-da-skill>/SKILL.md`).

## Consequências
### Positivas
* **Economia Extrema de Tokens:** Redução de até 90% no consumo de tokens de entrada na inicialização.
* **Portabilidade:** Funciona de forma transparente em qualquer máquina, SO ou novo projeto clonado a partir do template.
* **Descoberta Rápida:** O agente sabe exatamente qual skill acionar para o contexto do usuário.

### Riscos ou Trade-offs
* O desenvolvedor ou agente deve re-executar a sincronização do `SKILLS_SUMMARY.md` sempre que uma nova skill for instalada via CLI.
