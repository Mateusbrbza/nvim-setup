# Neovim

Config pessoal do Neovim, escrita do zero com [lazy.nvim](https://github.com/folke/lazy.nvim). Frequentemente adiciono e removo plugins para ver se me adapto, então cada funcionalidade fica isolada em seu próprio módulo.

O visual e os atalhos seguem os do NvChad, que era a base anterior. Ele não é mais usado, e a config antiga está em `nvchad-backup/`.

## 📁 Estrutura
```
init.lua                # Leader e carregamento dos módulos
colors/                 # Temas: tundra e catppuccin-mocha
after/lsp/              # Ajustes de cada servidor LSP
lua/
├── config/             # Opções, atalhos, autocmds, lazy.nvim e LSP
├── plugins/            # Plugins por categoria
├── theme/              # Paleta e cores
└── util/               # Ícones, terminais e modo leitura do markdown
nvchad-backup/          # Config antiga, baseada no NvChad
```

## 📦 Instalar em outra máquina

### 1. Pré-requisitos
| Item | Para quê |
|---|---|
| **Neovim 0.11.x** (0.11.3 ou mais novo) | Na 0.12+ o markdown quebra, porque o nvim-treesitter usa a branch antiga `master` |
| Git, curl, tar, unzip e um compilador C | Baixar plugins e compilar os parsers do Treesitter |
| Node.js | Servidores de TypeScript, ESLint, HTML, Tailwind, YAML e Python (pyright), e o prettier |
| Python 3 com `venv` | Instalar o ruff |
| Go | gopls e os formatadores de Go |
| ripgrep | Busca de texto (`<leader>fw`) |
| lazygit | `<leader>gg` |
| Uma [Nerd Font](https://www.nerdfonts.com) no terminal | Ícones. Uso a JetBrainsMono Nerd Font |

O Homebrew e outros gerenciadores já entregam uma versão mais nova do Neovim. Para fixar a 0.11, use o [bob](https://github.com/MordechaiHadad/bob):
```sh
bob install 0.11.4 && bob use 0.11.4
```
e coloque `~/.local/share/bob/nvim-bin` no início do `PATH`.

**macOS**
```sh
xcode-select --install
brew install bob git node python go ripgrep lazygit
brew install --cask font-jetbrains-mono-nerd-font
```

**Linux:** instale os mesmos itens pelo gerenciador da distribuição. No Debian e no Ubuntu, inclua `build-essential` e `python3-venv`. Para copiar e colar com o sistema, instale também `wl-clipboard` (Wayland) ou `xclip` (X11).

### 2. Clonar
Se já existir uma config, guarde-a antes, junto com os dados:
```sh
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
```
```sh
git clone git@github.com:Mateusbrbza/nvim-config.git ~/.config/nvim
```

### 3. Primeira abertura
Abra o `nvim` e espere: plugins, parsers, servidores LSP e formatadores são instalados sozinhos. Quando as notificações pararem, feche e abra de novo. Para conferir, use `:checkhealth`, `:Lazy` e `:Mason`.

### 4. Fora deste repositório
- **Terminal:** os atalhos com Alt (`<A-h>`, `<A-v>`, `<A-i>`) no macOS precisam que o terminal envie Option como Alt. No Alacritty: `option_as_alt = "Both"`.
- **tmux:** `<C-h/j/k/l>` só navega entre painéis com o plugin `christoomey/vim-tmux-navigator` também no `~/.tmux.conf`.
- **Python:** o pyright usa sozinho o ambiente em `.venv` ou `venv` na raiz do projeto.

## 🎨 Temas
`tundra` (padrão) e `catppuccin-mocha`. `<leader>th` troca só na sessão atual. Para mudar o padrão, edite a última linha do `init.lua`.

## 🧩 Plugins
- **Interface:** snacks.nvim (dashboard, terminais, pickers, notificações), lualine.nvim, bufferline.nvim, which-key.nvim, nvim-web-devicons, nvim-highlight-colors
- **Navegação:** nvim-tree.lua, vim-tmux-navigator
- **LSP:** nvim-lspconfig, trouble.nvim, mason.nvim, mason-tool-installer.nvim
- **Autocompletar:** nvim-cmp, LuaSnip, friendly-snippets, nvim-autopairs
- **Formatação:** conform.nvim
- **Git:** gitsigns.nvim, lazygit (via snacks.nvim)
- **Sintaxe:** nvim-treesitter, nvim-ts-autotag
- **Markdown:** render-markdown.nvim

## ⌨️ Atalhos principais
O leader é o espaço. A lista completa abre com `<leader>ch`.

| Atalho | Ação |
|---|---|
| `<leader>ff` / `<leader>fw` | Buscar arquivo / palavra |
| `<leader>fo` / `<leader>fb` | Arquivos recentes / buffers |
| `<C-n>` / `<leader>e` | Abrir / focar a árvore de arquivos |
| `<Tab>` / `<S-Tab>` / `<leader>x` | Próximo / anterior / fechar buffer |
| `<leader>fm` | Formatar arquivo |
| `gd` / `gr` / `<leader>ra` | Definição / referências / renomear |
| `<leader>tt` / `<leader>tb` | Problemas do projeto / do buffer |
| `<leader>gg` | Lazygit |
| `]c` / `[c` | Próximo / anterior trecho alterado |
| `<leader>ghs` / `<leader>ghr` / `<leader>ghp` | Adicionar ao commit / descartar / ver trecho |
| `<A-h>` / `<A-v>` / `<A-i>` | Terminal horizontal / vertical / flutuante |
| `<leader>md` | Ler markdown |

## 🗄️ Config antiga
```sh
NVIM_APPNAME=nvim/nvchad-backup nvim
```
