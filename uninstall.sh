#!/bin/bash

# ============================================================
# KeyWin2Mac - Uninstallation Script
# Removes all KeyWin2Mac configurations
# ============================================================

INSTALL_DIR="$HOME/.keywin2mac"
LAUNCH_AGENTS_DIR="$HOME/Library/LaunchAgents"
SERVICES_DIR="$HOME/Library/Services"
PLIST_FILE="com.keywin2mac.keyremap.plist"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║           KeyWin2Mac - Desinstalador                     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Unload LaunchAgent
echo "⏹️  Parando serviço..."
if [ -f "$LAUNCH_AGENTS_DIR/$PLIST_FILE" ]; then
    launchctl unload "$LAUNCH_AGENTS_DIR/$PLIST_FILE" 2>/dev/null || true
    rm -f "$LAUNCH_AGENTS_DIR/$PLIST_FILE"
    echo "   ✓ LaunchAgent removido"
fi

# Reset key mappings
echo "🔄 Restaurando teclas originais..."
hidutil property --set '{"UserKeyMapping": []}' > /dev/null 2>&1
echo "   ✓ Mapeamento de teclas restaurado"

# Remove installation directory
echo "🗑️  Removendo arquivos..."
if [ -d "$INSTALL_DIR" ]; then
    rm -rf "$INSTALL_DIR"
    echo "   ✓ Diretório de instalação removido"
fi

# Remove Automator services
echo "🔧 Removendo serviços do Automator..."
for service in "OpenFinder" "LockScreen" "Screenshot"; do
    if [ -d "$SERVICES_DIR/${service}.workflow" ]; then
        rm -rf "$SERVICES_DIR/${service}.workflow"
        echo "   ✓ ${service}.workflow removido"
    fi
done

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║              ✅ Desinstalação Concluída!                 ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "Seu teclado agora está com o comportamento padrão do macOS."
echo ""
