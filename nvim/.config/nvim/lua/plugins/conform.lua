return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_format" },
			sh = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			yaml = { "prettierd" },
			json = { "prettierd" },
			markdown = { "prettierd" },
			html = { "prettierd" },
		},

		-- formatters = {
		-- 	shfmt = {
		-- 		prepend_args = {
		-- 			"-i",
		-- 			"2", -- Odsazení 2 mezery
		-- 			"-ci", -- Odsazení switch/case
		-- 			"-sr", -- Zjednodušení přesměrování
		-- 		},
		-- 	},
		-- },

		format_on_save = {
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
}
