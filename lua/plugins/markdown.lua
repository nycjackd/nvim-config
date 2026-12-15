return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  opts = {
    code = { border = "thin" },
    latex = { converter = vim.fn.expand("~/.virtualenvs/neovim/bin/latex2text") },
  },
}
