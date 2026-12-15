return {
	"stevearc/conform.nvim",
	lazy = false,
	opts = {
		formatters_by_ft = {
			python = { "ruff_format" },
			lua = { "stylua" },
			markdown = { "injected" }, -- formats the code inside fences
		},
		formatters = {
			ruff_format = { command = vim.fn.expand("~/.virtualenvs/neovim/bin/ruff") },
		},
		format_on_save = { timeout_ms = 2000 },
	},
	keys = {
		{
			"<localleader>f",
			function()
				require("conform").format({ timeout_ms = 5000 })
			end,
			desc = "Format file",
		},
	},
}
