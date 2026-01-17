# KeyWin2Mac 🎹

**Remapeador de teclado Windows para macOS** - Use seu teclado padrão Windows com atalhos familiares no Mac.

## 🚀 Instalação

```bash
cd ~/keywin2mac
chmod +x install.sh
./install.sh
```

## 🗑️ Desinstalação

```bash
cd ~/keywin2mac
./uninstall.sh
```

---

## ⌨️ Teclas Remapeadas

| Tecla Windows | Função macOS |
|--------------|--------------|
| **Left Ctrl** | Command (⌘) |
| **Right Ctrl** | Command (⌘) |
| **Left Alt** | Command (⌘) |
| **Windows Key** | Command (⌘) |

---

## ✅ Atalhos que Funcionam

| Atalho | Ação |
|--------|------|
| `Ctrl+C` | Copiar |
| `Ctrl+V` | Colar |
| `Ctrl+X` | Recortar |
| `Ctrl+A` | Selecionar tudo |
| `Ctrl+Z` | Desfazer |
| `Ctrl+S` | Salvar |
| `Ctrl+F` | Buscar |
| `Ctrl+N` | Novo |
| `Ctrl+W` | Fechar aba |
| `Ctrl+T` | Nova aba |
| `Alt+Tab` | Alternar apps |
| `Win+Space` | Spotlight |

---

## 📸 Print Screen

| Atalho | Ação |
|--------|------|
| `Ctrl+Shift+3` | Captura tela inteira |
| `Ctrl+Shift+4` | Captura área selecionada |
| `Ctrl+Shift+5` | Menu de captura |

---

## 🔧 Comandos Úteis

```bash
# Resetar para teclas padrão do macOS
~/.keywin2mac/key_reset.sh

# Reaplicar remapeamento
~/.keywin2mac/key_remap.sh

# Ver mapeamento atual
hidutil property --get "UserKeyMapping"
```

---

**MIT License** | Desenvolvido para facilitar a transição Windows → macOS 🍎
