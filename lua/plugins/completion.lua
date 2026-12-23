-- Completion, snippets and auto pairs
local icons = require "util.icons"

local function options()
  local cmp = require "cmp"
  local luasnip = require "luasnip"

  return {
    completion = { completeopt = "menu,menuone" },
    snippet = {
      expand = function(args) luasnip.lsp_expand(args.body) end,
    },

    mapping = {
      ["<C-n>"] = cmp.mapping.select_next_item(),
      ["<C-p>"] = cmp.mapping.select_prev_item(),
      ["<C-d>"] = cmp.mapping.scroll_docs(-4),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<C-e>"] = cmp.mapping.close(),
      ["<CR>"] = cmp.mapping.confirm { select = true },
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end, { "i", "s" }),
      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { "i", "s" }),
    },

    sources = {
      { name = "nvim_lsp" },
      { name = "luasnip" },
      { name = "buffer" },
      { name = "path" },
    },

    formatting = {
      fields = { "abbr", "kind", "menu" },
      format = function(_, item)
        item.kind = (" %s %s"):format(icons.kinds[item.kind] or "", item.kind)
        item.menu = nil
        if vim.fn.strchars(item.abbr) > 60 then
          item.abbr = vim.fn.strcharpart(item.abbr, 0, 60) .. "…"
        end
        return item
      end,
    },

    window = {
      completion = {
        border = "single",
        scrollbar = false,
        winhighlight = "Normal:CmpPmenu,CursorLine:CmpSel,Search:None,FloatBorder:CmpBorder",
      },
      documentation = {
        border = "single",
        winhighlight = "Normal:CmpDoc,FloatBorder:CmpDocBorder",
      },
    },
  }
end

return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      {
        "L3MON4D3/LuaSnip",
        dependencies = { "rafamadriz/friendly-snippets" },
        opts = { history = true, updateevents = "TextChanged,TextChangedI" },
        config = function(_, opts)
          require("luasnip").setup(opts)
          require("luasnip.loaders.from_vscode").lazy_load()
        end,
      },
      {
        "windwp/nvim-autopairs",
        opts = { fast_wrap = {}, disable_filetype = { "snacks_picker_input", "vim" } },
      },
    },
    opts = options,
    config = function(_, opts)
      local cmp = require "cmp"
      cmp.setup(opts)
      cmp.event:on(
        "confirm_done",
        require("nvim-autopairs.completion.cmp").on_confirm_done()
      )
    end,
  },
}
