return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	opts = {
		formatters_by_ft = {
			sh = { "shfmt" },
			bash = { "shfmt" },
			python = { "ruff_format" },
			lua = { "stylua" },
			yaml = { "prettierd" },
			json = { "prettierd" },
			html = { "prettierd" },
			c = { "clang-format" },
			cpp = { "clang-format" },
		},

		formatters = {
			shfmt = {
				prepend_args = {
					"-i",
					"2", -- Odsazení 2 mezery
					"-ci", -- Odsazení switch/case
					"-sr", -- Zjednodušení přesměrování
				},
			},
		},

		format_on_save = {
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
}
