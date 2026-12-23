# Neovim

Config pessoal do Neovim, escrita do zero com [lazy.nvim](https://github.com/folke/lazy.nvim). Frequentemente adiciono e removo plugins para ver se me adapto, então cada funcionalidade fica isolada em seu próprio módulo.

O visual e os atalhos seguem os do NvChad, que era a base anterior. Ele não é mais usado, e a config antiga está em `nvchad-backup/`.

## 📁 Estrutura
```
init.lua                # Leader e carregamento dos módulos
colors/tundra.lua       # Tema
after/lsp/              # Ajustes de cada servidor LSP
lua/
├── config/             # Opções, atalhos, autocmds, lazy.nvim e LSP
├── plugins/            # Plugins por categoria
├── theme/              # Paleta e cores
└── util/               # Ícones, terminais e modo leitura do markdown
nvchad-backup/          # Config antiga, baseada no NvChad
```

## 📦 Instalação
Pré-requisitos: Neovim 0.11.3+, Git, um compilador C, Node.js, Go, ripgrep, lazygit e uma Nerd Font.

Clone em `~/.config/nvim` e abra o `nvim`. Plugins, servidores LSP e formatadores são instalados na primeira vez.

## 🧩 Plugins
- **Interface:** snacks.nvim (dashboard, terminais, pickers, notificações), lualine.nvim, bufferline.nvim, which-key.nvim, nvim-web-devicons, nvim-highlight-colors
- **Navegação:** telescope.nvim, telescope-file-browser.nvim, nvim-tree.lua, vim-tmux-navigator
- **LSP:** nvim-lspconfig, mason.nvim, mason-tool-installer.nvim
- **Autocompletar:** nvim-cmp, LuaSnip, friendly-snippets, nvim-autopairs
- **Formatação:** conform.nvim
- **Git:** gitsigns.nvim, git-blame.nvim, lazygit (via snacks.nvim)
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
| `<leader>gg` | Lazygit |
| `<A-h>` / `<A-v>` / `<A-i>` | Terminal horizontal / vertical / flutuante |
| `<leader>md` | Ler markdown |

## 🗄️ Config antiga
```sh
NVIM_APPNAME=nvim/nvchad-backup nvim
```
