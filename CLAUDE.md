# Configuração pessoal do Neovim (lazy.nvim, sem NvChad)

Config de uso pessoal, escrita do zero e organizada em módulos para que plugins possam ser
adicionados, testados e removidos com facilidade. O visual e os atalhos seguem os do NvChad,
que era a base anterior, mas nada dele é usado aqui.

## Estrutura

```
init.lua                # Leader (espaço) e carregamento dos módulos
lazy-lock.json          # Versões travadas dos plugins
colors/                 # Um arquivo por tema: tundra (padrão) e catppuccin-mocha
after/lsp/              # Ajustes de cada servidor LSP, um arquivo por servidor
lua/
├── config/
│   ├── options.lua     # Opções do Neovim
│   ├── keymaps.lua     # Todos os atalhos globais
│   ├── autocmds.lua    # Autocmds próprios
│   ├── lazy.lua        # Bootstrap e opções do lazy.nvim
│   └── lsp.lua         # Servidores ativos, atalhos de LSP e diagnósticos
├── plugins/            # Specs por categoria, importadas automaticamente
├── theme/              # Paleta e cores do editor, da statusline e das abas
└── util/               # Ícones, terminais, blame e modo leitura do markdown
nvchad-backup/          # Config antiga, baseada no NvChad, só para referência
```

## Backup do NvChad

- `nvchad-backup/` é só referência: não altere nem apague nada nela, a menos que eu peça.
- Ela ainda abre com `NVIM_APPNAME=nvim/nvchad-backup nvim`. A tag `nvchad` marca o último
  commit em que era a config principal.
- Não use plugins do NvChad (`NvChad/*`, `nvchad/ui`, `base46`) na config atual.

## Onde mexer

- **Plugin:** adicione a spec no arquivo da categoria em `lua/plugins/`. Um arquivo novo
  nessa pasta é importado sozinho.
- **Remover plugin:** apague a spec, os atalhos, as cores em `lua/theme/init.lua` e a entrada
  no `lazy-lock.json`.
- **Atalho:** `lua/config/keymaps.lua`, sempre com descrição. Os que dependem de um servidor
  LSP ficam em `lua/config/lsp.lua`.
- **Linguagem (LSP):** adicione o servidor à lista `servers` em `lua/config/lsp.lua` e o
  pacote do Mason em `lua/plugins/lsp.lua`. Ajustes vão em `after/lsp/<servidor>.lua`.
- **Formatador:** `lua/plugins/format.lua`, e o pacote do Mason em `lua/plugins/lsp.lua`.
- **Cores:** use `require("theme").colors` em vez de valores hexadecimais soltos.
- **Tema novo:** crie a paleta em `lua/theme/palettes/<nome>.lua`, com as mesmas chaves da
  `tundra.lua`, e o `colors/<nome>.lua` que a carrega.
- **Ícones:** `lua/util/icons.lua`, escritos como código (`\u{f002}`).

## Como trabalhar aqui

- Responda em português. No código, nomes e comentários ficam em inglês.
- Leia os arquivos envolvidos antes de editar e faça só a mudança pedida. Problemas
  encontrados fora do pedido devem ser relatados, não corrigidos por conta própria.
- Antes de criar um atalho, confira se ele já existe em `lua/config/`.
- Não adicione nem sugira plugins ou atalhos de IA no Neovim. IA é usada só fora dele,
  pelo terminal.
- Antes de sugerir um plugin, veja se o Neovim ou o snacks.nvim já resolvem.
- Não atualize os outros plugins (`:Lazy update` ou `:Lazy sync`) sem eu pedir. Ao instalar
  um plugin, use `:Lazy install` e inclua o `lazy-lock.json` no commit.
- Não edite nada em `~/.local/share/nvim`: são arquivos gerados ou de terceiros.
- Formate os arquivos Lua com o stylua (`.stylua.toml`).
- Ao adicionar ou remover um plugin, atualize também a lista do `README.md`.

## Verificação

Depois de qualquer mudança, confirme que o Neovim abre sem erros (a saída deve ser vazia):

```sh
nvim --headless "+lua vim.defer_fn(function() vim.cmd('messages') vim.cmd('qa!') end, 1000)"
```

Isso não carrega os plugins lazy, então teste também a funcionalidade alterada.

## Armadilhas

- Os aliases `vim` e `vi` do shell rodam `nvim +Nvdash`. Por isso existe o comando `:Nvdash`
  em `lua/plugins/snacks.lua`: sem ele, os aliases dão erro.
- Ajustes de LSP ficam em `after/lsp/`, não em `lsp/`: os arquivos do nvim-lspconfig são
  lidos depois de `lsp/` e sobrescreveriam os nossos.
- Quando a spec tem `config = function()`, o lazy.nvim não chama o `setup()` do plugin.
  Prefira `opts`.
- O padrão do lazy.nvim aqui é `lazy = true`: sem `event`, `ft`, `cmd`, `keys` ou
  `lazy = false`, o plugin não carrega sozinho.
- O nvim-treesitter usa a branch `main`, que exige o Neovim 0.12+. Exemplos com
  `nvim-treesitter.configs` são da branch antiga e não funcionam. Os parsers da lista em
  `lua/plugins/treesitter.lua` são compilados pelo `tree-sitter-cli` do Mason, por isso só
  são instalados depois das ferramentas dele.
- Um autocmd remove espaços no fim das linhas ao salvar qualquer arquivo, inclusive
  markdown.

## Git

- Faça commit e push direto no `main`. Não crie outra branch, nem abra pull request,
  a menos que eu peça. Esta regra vale no lugar do padrão de criar uma branch antes de
  commitar.

## Mensagens de commit

Toda mudança deve ser classificada em uma destas categorias:

- **Adição de plugin**: um plugin novo e a configuração dele.
- **Correção**: algo que estava quebrado ou se comportando errado.
- **Ajuste**: mudança em algo que já funcionava (opções, atalhos, visual, versões).
- **Remoção de funcionalidade**: plugin, atalho ou comportamento retirado.

A mensagem deve ter a data e uma descrição extensa do que foi feito e por quê. Se o commit
tiver mudanças de mais de uma categoria, descreva cada uma na sua categoria.

Formato:

```
<Categoria>: <resumo curto>

Data: DD/MM/AAAA

O que foi feito:
<descrição extensa das mudanças, citando os arquivos e atalhos afetados>

Por quê:
<motivo da mudança e o problema que ela resolve>
```
