vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		markdown = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "prettier", stop_after_first = true },
		python = { "ruff_format", "ruff_organize_imports" },
		java = { "google-java-format" },
	},
	format_on_save = { timeout_ms = 3000, lsp_format = "fallback" },
})
