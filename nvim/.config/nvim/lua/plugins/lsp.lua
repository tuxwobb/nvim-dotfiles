return {
	"neovim/nvim-lspconfig",

	config = function()
		-- Bash Language Server
		vim.lsp.config("bashls", {
			settings = {
				bashIde = {
					shellcheckPath = "shellcheck",
					shellcheckArguments = {},
				},
			},
		})
		-- vim.lsp.enable("bashls")

		-- Python Language Server
		vim.lsp.config("basedpyright", {
			settings = {
				basedpyright = {
					analysis = {
						typeCheckingMode = "basic",
						autoImportCompletions = true,
					},
				},
			},
		})
		-- vim.lsp.enable("basedpyright")
		-- vim.lsp.enable("ruff")

		-- Lua Language Server
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					workspace = {
						checkThirdParty = false,
					},
				},
			},
		})
		-- vim.lsp.enable("lua_ls")

		-- YAML Language Server
		vim.lsp.config("yamlls", {
			settings = {
				yaml = {
					validate = true,
					hover = true,
					completion = true,

					schemaStore = {
						enable = false,
						url = "",
					},

					schemas = require("schemastore").yaml.schemas(),

					format = {
						enable = true,
					},
				},
			},
		})
		-- vim.lsp.enable("yamlls")

		-- C/C++ Language Server
		vim.lsp.config("clangd", {
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
				"--completion-style=detailed",
				"--header-insertion=iwyu",
			},
		})
		-- vim.lsp.enable("clangd")
	end,
}
