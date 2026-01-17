#!/bin/bash

# ============================================================
# KeyWin2Mac - Key Remapping Script
# Maps Windows keyboard keys to macOS equivalents using hidutil
# ============================================================

echo "🔧 KeyWin2Mac - Aplicando remapeamento de teclas..."

hidutil property --set '{
  "UserKeyMapping": [
    {
      "HIDKeyboardModifierMappingSrc": 0x7000000E0,
      "HIDKeyboardModifierMappingDst": 0x7000000E3
    },
    {
      "HIDKeyboardModifierMappingSrc": 0x7000000E4,
      "HIDKeyboardModifierMappingDst": 0x7000000E3
    },
    {
      "HIDKeyboardModifierMappingSrc": 0x7000000E2,
      "HIDKeyboardModifierMappingDst": 0x7000000E3
    },
    {
      "HIDKeyboardModifierMappingSrc": 0x7000000E3,
      "HIDKeyboardModifierMappingDst": 0x7000000E3
    }
  ]
}' > /dev/null 2>&1

# Mapeamentos:
# Left Ctrl (0xE0) → Command (0xE3)
# Right Ctrl (0xE4) → Command (0xE3)
# Left Alt (0xE2) → Command (0xE3)
# Windows Key (0xE3) → Command (0xE3)

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Remapeamento aplicado!"
    echo ""
    echo "Teclas configuradas:"
    echo "   • Ctrl → Command (⌘)"
    echo "   • Alt → Command (⌘)"
    echo "   • Windows → Command (⌘)"
    echo ""
    echo "Atalhos que funcionam:"
    echo "   • Ctrl+C/V/X/A/Z → Copiar/Colar/etc"
    echo "   • Alt+Tab → Alternar apps"
    echo "   • Win+Space → Spotlight"
    echo ""
else
    echo "❌ Erro ao aplicar remapeamento"
    exit 1
fi
