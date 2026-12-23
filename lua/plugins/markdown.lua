-- Markdown rendering inside the terminal
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    cmd = "RenderMarkdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = function()
      return require "configs.render-markdown"
    end,
    config = function(_, opts)
      dofile(vim.g.base46_cache .. "render-markdown")
      require("configs.render-markdown-ui").setup()
      require("render-markdown").setup(opts)
    end,
  },
}
