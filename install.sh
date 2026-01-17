#!/bin/bash

# ============================================================
# KeyWin2Mac - Installation Script
# Installs keyboard remapping for Windows keyboards on macOS
# ============================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="$HOME/.keywin2mac"
LAUNCH_AGENTS_DIR="$HOME/Library/LaunchAgents"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║           KeyWin2Mac - Instalador                        ║"
echo "║     Teclado Windows → macOS Shortcuts                    ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# ============================================================
# 1. CRIAR DIRETÓRIOS DE INSTALAÇÃO
# ============================================================

echo "📁 Criando diretório de instalação..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$LAUNCH_AGENTS_DIR"

# ============================================================
# 2. COPIAR SCRIPTS DE REMAPEAMENTO
# ============================================================

echo "📋 Copiando scripts..."
cp "$SCRIPT_DIR/src/key_remap.sh" "$INSTALL_DIR/"
cp "$SCRIPT_DIR/src/key_reset.sh" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/key_remap.sh"
chmod +x "$INSTALL_DIR/key_reset.sh"

# ============================================================
# 3. INSTALAR LAUNCHAGENT PARA PERSISTÊNCIA
# ============================================================

echo "⚙️  Configurando inicialização automática..."
cp "$SCRIPT_DIR/config/com.keywin2mac.keyremap.plist" "$LAUNCH_AGENTS_DIR/"

# Fix the path in plist to use absolute path
sed -i '' "s|~/.keywin2mac|$INSTALL_DIR|g" "$LAUNCH_AGENTS_DIR/com.keywin2mac.keyremap.plist"

# Load the LaunchAgent
launchctl unload "$LAUNCH_AGENTS_DIR/com.keywin2mac.keyremap.plist" 2>/dev/null || true
launchctl load "$LAUNCH_AGENTS_DIR/com.keywin2mac.keyremap.plist"
echo "   ✓ Remapeamento será aplicado automaticamente no login"

# ============================================================
# 4. APLICAR REMAPEAMENTO DE TECLAS AGORA
# ============================================================

echo ""
echo "🔑 Aplicando remapeamento de teclas..."
"$INSTALL_DIR/key_remap.sh"

# ============================================================
# 5. MENSAGEM DE CONCLUSÃO
# ============================================================

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                 ✅ Instalação Concluída!                 ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "📋 O que foi configurado:"
echo ""
echo "   TECLAS REMAPEADAS:"
echo "   ┌─────────────────┬─────────────────┐"
echo "   │ Tecla Windows   │ Função macOS    │"
echo "   ├─────────────────┼─────────────────┤"
echo "   │ Left Ctrl       │ Command (⌘)     │"
echo "   │ Right Ctrl      │ Command (⌘)     │"
echo "   │ Left Alt        │ Command (⌘)     │"
echo "   │ Windows Key     │ Command (⌘)     │"
echo "   └─────────────────┴─────────────────┘"
echo ""
echo "   ATALHOS QUE FUNCIONAM:"
echo "   • Ctrl+C         → Copiar"
echo "   • Ctrl+V         → Colar"
echo "   • Ctrl+X         → Recortar"
echo "   • Ctrl+A         → Selecionar tudo"
echo "   • Ctrl+Z         → Desfazer"
echo "   • Ctrl+S         → Salvar"
echo "   • Ctrl+F         → Buscar"
echo "   • Alt+Tab        → Alternar aplicações"
echo "   • Win+Space      → Spotlight"
echo ""
echo "📸 PRINT SCREEN:"
echo "   • Ctrl+Shift+3   → Captura tela toda"
echo "   • Ctrl+Shift+4   → Captura área selecionada"
echo "   • Ctrl+Shift+5   → Menu de captura"
echo ""
echo "📖 Documentação: $SCRIPT_DIR/README.md"
echo ""
