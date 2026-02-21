# ToolBoxSH
Automated setup for a productive terminal environment.

## Quick Install

```bash
curl -sSL https://raw.githubusercontent.com/daniel543x/ToolBoxSH/refs/heads/main/install.sh | bash
```

## What it does

The script automatically: 
1. Installs dependencies (`git`, `curl`, `unzip`, `fontconfig`)
2. Installs Nerd Fonts (Meslo) from ryanoasis – required for icons and glyphs.
4. Deploys configurations: 
    - bashrc (custom prompt, aliases, git integration)
    - vimrc (plugin, syntax highlighting)
    - fastfetch config (system info with section and icons)
