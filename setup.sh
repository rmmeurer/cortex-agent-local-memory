#!/usr/bin/env bash
# =============================================================================
# setup.sh — Script de Bootstrapping & Setup do Repositório Template
# Configura o Servidor MCP, verifica o Ecossistema de Skills e prepara o projeto.
#
# Uso:  bash setup.sh
# =============================================================================

set -e

# ── Cores ────────────────────────────────────────────────────────────────────
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

ok()   { echo -e "${GREEN}✅ $1${NC}"; }
info() { echo -e "${CYAN}ℹ️  $1${NC}"; }
warn() { echo -e "${YELLOW}⚠️  $1${NC}"; }
err()  { echo -e "${RED}❌ $1${NC}"; exit 1; }

echo ""
echo "🚀  Repositório Template Agente com MCP — Setup & Onboarding"
echo "=========================================================="
echo ""

# ── 1. Verificar Pré-requisito: Node.js ≥ 18 ────────────────────────────────
if ! command -v node &>/dev/null; then
  err "Node.js não encontrado. Instale Node.js v18 ou superior: https://nodejs.org"
fi

NODE_VERSION=$(node -e "process.stdout.write(process.versions.node)")
NODE_MAJOR=$(echo "$NODE_VERSION" | cut -d. -f1)
if [ "$NODE_MAJOR" -lt 18 ]; then
  err "Node.js v${NODE_VERSION} detectado. Versão mínima: v18. Atualize em https://nodejs.org"
fi
ok "Node.js v${NODE_VERSION} detectado."

# ── 2. Build do Servidor MCP (localhost-sequential-thinking) ───────────────
info "Configurando Servidor MCP Local (mcp-sequential-thinking)..."
if [ -d "mcp-sequential-thinking" ]; then
  cd mcp-sequential-thinking
  if [ -f "package.json" ]; then
    npm install --silent
    npm run build --silent
    ok "Servidor MCP compilado com sucesso (dist/index.js)."
  fi
  cd ..
else
  warn "Diretório mcp-sequential-thinking não encontrado."
fi

# ── 3. Verificar Ecossistema de Skills (.agents/skills) ────────────────────
info "Verificando ecossistema de inteligência do agente (.agents/)..."

if [ -d ".agents/skills" ]; then
  SKILL_COUNT=$(find .agents/skills -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
  ok "Total de ${SKILL_COUNT} habilidades (skills) ativas encontradas em .agents/skills."
else
  warn "Diretório .agents/skills não encontrado."
fi

if [ -f ".agents/SKILLS_SUMMARY.md" ]; then
  ok "Índice de metadados .agents/SKILLS_SUMMARY.md detectado e pronto para consumo de baixo token."
else
  warn "Arquivo .agents/SKILLS_SUMMARY.md não encontrado."
fi

if [ -d "docs/adrs" ]; then
  ADR_COUNT=$(find docs/adrs -type f -name "*.md" | wc -l | tr -d ' ')
  ok "Total de ${ADR_COUNT} Registros de Decisão Arquitetural (ADRs) em docs/adrs/."
fi

if [ -f ".tasks/TASKS_SUMMARY.md" ]; then
  TASK_COUNT=$(find .tasks/records -type f -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
  ok "Subsistema .tasks/ detectado: ${TASK_COUNT} tarefas e auditorias registradas no índice."
fi

# ── 4. Resumo Final ─────────────────────────────────────────────────────────
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
ok "Setup concluído! O projeto template está 100% pronto para uso."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo " 🤖 Recursos ativos para o Agente de IA neste projeto:"
echo "    • MCP Local: localhost-sequential-thinking (.mcp.json)"
echo "    • Governança & Regras: .agents/AGENTS.md"
echo "    • Índice de Skills: .agents/SKILLS_SUMMARY.md"
echo "    • Decisões de Arquitetura: docs/adrs/"
echo "    • Histórico de Tarefas (On-Demand): .tasks/TASKS_SUMMARY.md"
echo ""
echo " 💡 Como usar:"
echo "    Basta iniciar seu harness de IA (Claude Code, Antigravity, Cursor, etc.)."
echo "    O agente detectará automaticamente os MCPs e regras do repositório."
echo ""
