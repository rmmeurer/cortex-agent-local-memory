#!/usr/bin/env bash
# =============================================================================
# setup.sh — localhost-sequential-thinking MCP Server
# Configura o servidor MCP para uso local em um único comando.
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
echo "🧠  localhost-sequential-thinking — Setup"
echo "========================================="
echo ""

# Se executado a partir do repositório pai, entra na pasta da aplicação
if [ -f "mcp-sequential-thinking/package.json" ]; then
  cd mcp-sequential-thinking
fi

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
info "Instalando dependências..."
npm install --silent
ok "Dependências instaladas."

# ── Build TypeScript ──────────────────────────────────────────────────────────
info "Compilando TypeScript (dist/)..."
npm run build --silent
ok "Build concluído em dist/"

# ── Aviso sobre modelo HuggingFace ───────────────────────────────────────────
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
info "Primeiro uso: o modelo de embedding 'all-MiniLM-L6-v2' (~22 MB)"
info "será baixado automaticamente do HuggingFace na primeira chamada."
info "Isso ocorre UMA VEZ e fica em cache local (sem internet necessária depois)."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# ── Resumo ────────────────────────────────────────────────────────────────────
ok "Setup completo! O servidor MCP está pronto."
echo ""
echo "  Configure seu harness apontando para:"
echo "    node /caminho/absoluto/para/dist/index.js"
echo ""
echo "  Ou use o .mcp.json incluído no repositório (Claude Code lê automaticamente)."
echo ""
