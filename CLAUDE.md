# Configuração pessoal do Neovim (NvChad + lazy.nvim)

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
