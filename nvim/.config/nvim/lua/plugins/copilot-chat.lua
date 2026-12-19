return {
	"CopilotC-Nvim/CopilotChat.nvim",
	branch = "main",

	dependencies = {
		"zbirenbaum/copilot.lua",
		"nvim-lua/plenary.nvim",
	},

	cmd = {
		"CopilotChat",
		"CopilotChatOpen",
		"CopilotChatToggle",
		"CopilotChatClose",
		"CopilotChatExplain",
		"CopilotChatReview",
		"CopilotChatFix",
		"CopilotChatOptimize",
		"CopilotChatTests",
	},

	opts = {
		window = {
			layout = "vertical",
			width = 0.4,
		},
	},
}
