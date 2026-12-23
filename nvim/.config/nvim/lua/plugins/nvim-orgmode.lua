return {
	"nvim-orgmode/orgmode",
	ft = { "org" },

	config = function()
		require("orgmode").setup({
			org_agenda_files = "~/org/**/*",
			org_default_notes_file = "~/org/inbox.org",
			org_todo_keywords = {
				"TODO",
				"NEXT",
				"WAITING",
				"|",
				"DONE",
				"CANCELLED",
			},
		})
	end,
}
