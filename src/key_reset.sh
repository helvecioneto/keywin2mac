#!/bin/bash

# ============================================================
# KeyWin2Mac - Reset Script  
# Restores original key mappings
# ============================================================

echo "🔄 Restaurando mapeamento original de teclas..."

hidutil property --set '{"UserKeyMapping": []}' > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "✅ Mapeamento original restaurado!"
    echo "   Todas as teclas estão com comportamento padrão do macOS."
else
    echo "❌ Erro ao restaurar mapeamento"
    exit 1
fi
