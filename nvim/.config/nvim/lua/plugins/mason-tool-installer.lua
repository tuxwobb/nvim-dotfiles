return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",

	dependencies = {
		"mason-org/mason.nvim",
	},

	opts = {
		ensure_installed = {
			-- custom packages
			"basedpyright",
			"bash-language-server",
			"lua-language-server",
			"prettierd",
			"ruff",
			"shellcheck",
			"shfmt",
			"stylua",
			"yaml-language-server",
			-- "clangd",
			"clang-format",
		},

		auto_update = false,
		run_on_start = true,
		start_delay = 3000,
		debounce_hours = 5,
	},
}
