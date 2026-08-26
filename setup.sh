#!/usr/bin/env bash
# =============================================================================
# setup.sh — Escritório Virtual Filtroamb
# Configura o servidor MCP localhost-sequential-thinking para uso local.
# Compatível com Claude Code, Antigravity e qualquer harness MCP.
#
# Uso:  bash setup.sh
# =============================================================================

set -e

# ── Cores ────────────────────────────────────────────────────────────────────
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

ok()   { echo -e "${GREEN}✅ $1${NC}"; }
info() { echo -e "${YELLOW}ℹ️  $1${NC}"; }
err()  { echo -e "${RED}❌ $1${NC}"; exit 1; }

echo ""
echo "🧠  Escritório Virtual Filtroamb — Setup do MCP"
echo "================================================"
echo ""

# ── Pré-requisito: Node.js ≥ 18 ─────────────────────────────────────────────
if ! command -v node &>/dev/null; then
  err "Node.js não encontrado. Instale Node.js v18 ou superior: https://nodejs.org"
fi

NODE_VERSION=$(node -e "process.stdout.write(process.versions.node)")
NODE_MAJOR=$(echo "$NODE_VERSION" | cut -d. -f1)
if [ "$NODE_MAJOR" -lt 18 ]; then
  err "Node.js v${NODE_VERSION} detectado. Versão mínima: v18. Atualize em https://nodejs.org"
fi
ok "Node.js v${NODE_VERSION} detectado."

# ── Instalar dependências ─────────────────────────────────────────────────────
info "Instalando dependências do servidor MCP..."
cd localhost-sequential-thinking
npm install --silent
ok "Dependências instaladas."

# ── Build TypeScript ──────────────────────────────────────────────────────────
info "Compilando TypeScript (dist/)..."
npm run build --silent
ok "Build concluído em localhost-sequential-thinking/dist/"

cd ..

# ── Aviso sobre modelo HuggingFace ───────────────────────────────────────────
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
info "Primeiro uso: o modelo de embedding 'all-MiniLM-L6-v2' (~22 MB)"
info "será baixado automaticamente do HuggingFace na primeira chamada."
info "Isso ocorre UMA VEZ e fica em cache local (sem internet necessária depois)."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# ── Verificar .mcp.json ───────────────────────────────────────────────────────
if [ -f ".mcp.json" ]; then
  ok ".mcp.json encontrado — Claude Code e harnesses compatíveis usarão o servidor local automaticamente."
else
  err ".mcp.json não encontrado na raiz. Verifique o repositório."
fi

# ── Resumo ────────────────────────────────────────────────────────────────────
echo ""
ok "Setup completo! O MCP localhost-sequential-thinking está pronto."
echo ""
echo "  Antigravity (Gemini CLI): servidor já configurado em ~/.gemini/"
echo "  Claude Code: lê .mcp.json automaticamente ao abrir o projeto"
echo "  Outros harnesses: configure manualmente apontando para:"
echo "    node ./localhost-sequential-thinking/dist/index.js"
echo ""
