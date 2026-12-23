# Configuração pessoal do Neovim (NvChad + lazy.nvim)

Config de uso pessoal, organizada em módulos para que plugins possam ser adicionados,
testados e removidos com facilidade. A base é o NvChad v2.5, com o lazy.nvim como
gerenciador de plugins.

## Estrutura

```
init.lua            # Leader (espaço), bootstrap do lazy.nvim, NvChad e plugins
lazy-lock.json      # Versões travadas dos plugins
lua/
├── config.lua      # Roda após o init: carrega tema, options, mappings e autocmds
├── options.lua     # Opções do Neovim
├── autocmds.lua    # Autocmds próprios
├── chadrc.lua      # NvChad: tema, base46, statusline e dashboard
├── utils.lua       # Funções auxiliares
├── mappings.lua    # Importa cada módulo de mappings/ e chama o setup() dele
├── mappings/       # Atalhos por categoria: basic, folding, git, lsp, utilities, ui
├── plugins/        # Specs do lazy.nvim por categoria, importadas em plugins/init.lua
└── configs/        # Opções e setup dos plugins, separados das specs
    └── lsp/        # Um arquivo por servidor LSP
```

O `README.md` descreve o projeto com mais detalhes, mas pode estar desatualizado. Em caso
de diferença, vale o código.

## Onde mexer

- **Plugin novo:** crie a spec no arquivo da categoria em `lua/plugins/`. Se for uma
  categoria nova, crie o arquivo e importe em `lua/plugins/init.lua`. Configuração longa vai
  em `lua/configs/<plugin>.lua`.
- **Remover plugin:** apague a spec e também o arquivo em `configs/`, os atalhos, a
  integração em `chadrc.lua` e a entrada no `lazy-lock.json`.
- **Atalho:** use o módulo da categoria em `lua/mappings/`, sempre com `desc`. Um módulo
  novo precisa expor `M.setup()` e ser importado e chamado em `lua/mappings.lua`.
- **Linguagem (LSP):** crie `lua/configs/lsp/<linguagem>.lua`, registre e habilite em
  `lua/configs/lspconfig.lua`, e adicione o servidor em `lua/configs/mason-lspconfig.lua` e
  em `lua/plugins/development.lua`.
- **Cores:** use a paleta do base46 em vez de valores hexadecimais fixos, para acompanhar a
  troca de tema.

## Como trabalhar aqui

- Responda em português. No código, siga o padrão atual: nomes e comentários em inglês.
- Leia os arquivos envolvidos antes de editar e faça só a mudança pedida. Problemas
  encontrados fora do pedido devem ser relatados, não corrigidos por conta própria.
- Antes de criar um atalho, confira se ele já existe em `lua/mappings/`, nas specs de
  `lua/plugins/` e nos atalhos do NvChad.
- Não adicione nem sugira plugins ou atalhos de IA no Neovim. IA é usada só fora dele,
  pelo terminal.
- Antes de sugerir um plugin, veja se o snacks.nvim ou o NvChad já resolvem.
- Não atualize os outros plugins (`:Lazy update` ou `:Lazy sync`) sem eu pedir. Ao instalar
  um plugin, use `:Lazy install` e inclua o `lazy-lock.json` no commit.
- Não edite nada em `~/.local/share/nvim`: são arquivos gerados ou de terceiros.
- Formate com o stylua (`.stylua.toml`) só os arquivos que criar. Boa parte dos antigos não
  está formatada, e reformatar polui o diff.
- Ao adicionar ou remover um plugin, atualize também as listas do `README.md`.

## Verificação

Depois de qualquer mudança, confirme que o Neovim abre sem erros (a saída deve ser vazia):

```sh
nvim --headless "+lua vim.defer_fn(function() vim.cmd('messages') vim.cmd('qa!') end, 1000)"
```

Isso não carrega os plugins lazy, então teste também a funcionalidade alterada. Ao mudar o
tema ou as `integrations` em `chadrc.lua`, recompile o cache de cores:

```sh
nvim --headless "+lua require('base46').load_all_highlights()" +qa
```

## Armadilhas

- Quando a spec tem `config = function()`, o lazy.nvim ignora o retorno dela e não chama o
  `setup()` do plugin. `return require "configs.x"` só funciona se o próprio arquivo chamar
  o `setup()`. Para devolver uma tabela de opções, use `opts`.
- O padrão do lazy.nvim aqui é `lazy = true`: sem `event`, `ft`, `cmd`, `keys` ou
  `lazy = false`, o plugin não carrega sozinho.
- O nvim-treesitter usa a branch `master`, com a API `nvim-treesitter.configs`. Exemplos da
  branch `main` não funcionam.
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
