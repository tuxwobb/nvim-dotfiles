return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	ft = { "markdown" },
	opts = {
		heading = {
			enabled = true,
			sign = false,
		},
		code = {
			enabled = true,
			style = "full",
		},
		checkbox = {
			enabled = true,
		},
	},
}
