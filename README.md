# Neovim (LazyVim) Multi-Language IDE Config

Personal LazyVim configuration tailored for **Python (`uv`)**, **Terraform / OpenTofu**, **Go**, and **Rust**.

## 1. Install Prerequisites

### Fedora
```bash
# Core Neovim & CLI utilities
sudo dnf install -y neovim python3-neovim git ripgrep fd-find gcc-c++ make unzip nodejs wl-clipboard

# Language toolchains (Go, Rust, OpenTofu, uv)
sudo dnf install -y golang opentofu
curl -LsSf https://astral.sh | sh
curl --proto '=https' --tlsv1.2 -sSf https://rustup.rs | sh -s -- -y
source "\$HOME/.cargo/env"
rustup component add rust-analyzer

# Optional: JetBrainsMono Nerd Font
sudo dnf copr enable -y che/nerd-fonts
sudo dnf install -y jetbrains-mono-fonts nerd-fonts
```

### WSL (Ubuntu / Debian)
```bash
# Core dependencies
sudo apt update && sudo apt install -y git ripgrep fd-find build-essential curl unzip nodejs npm golang

# Latest Neovim
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
echo 'export PATH="\$PATH:/opt/nvim-linux-x86_64/bin"' >> ~/.bashrc

# uv & Rust
curl -LsSf https://astral.sh | sh
curl --proto '=https' --tlsv1.2 -sSf https://rustup.rs | sh -s -- -y
source ~/.bashrc
rustup component add rust-analyzer
```
*(On WSL, install **JetBrainsMono Nerd Font** on Windows and select it in Windows Terminal settings.)*

## 2. Clone & Launch Config

```bash
mv ~/.config/nvim{,.bak} 2>/dev/null
git clone https://github.com/Arvind-kumaar/nvim-config.git ~/.config/nvim
nvim
```
On first launch, **Lazy.nvim** will restore exact plugin versions from `lazy-lock.json`, and **Mason** will automatically install `pyright`, `ruff`, `terraform-ls`, `tflint`, `gopls`, `gofumpt`, `goimports`, `golangci-lint`, and `codelldb`.

## 3. Custom Keymaps & Cheatsheet

| Shortcut | Action |
| :--- | :--- |
| **`Space` + `r`** | Save and run current Python file via `uv run` |
| **`Space` + `e`** | Toggle file explorer sidebar |
| **`Ctrl` + `h` / `l`** | Switch focus between file explorer (left) and code (right) |
| **`Ctrl` + `/`** | Toggle floating terminal |
| **`Space` + `ff`** | Fuzzy find files across project |
| **`Space` + `sg`** | Search text across project (`ripgrep`) |
| **`gd` / `K`** | Go to definition / Hover documentation |
| **`:checkhealth vim.lsp`** | Verify active language servers |

