return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		default_file_explorer = false,
		columns = {
			"icon",
		},
		view_options = {
			show_hidden = true,
		},
		skip_confirm_for_simple_edits = false,
	},

	-- Optional dependencies
	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	lazy = false,
}
