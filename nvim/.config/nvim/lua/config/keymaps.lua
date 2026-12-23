-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- BufferLine
vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })

-- Neotree
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Explorer" })

-- Telescope
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find Files" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find Buffers" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Find Text" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Find Help" })

-- LazyGit
vim.keymap.set("n", "<leader>lg", "<cmd>LazyGit<cr>", { desc = "Lazygit" })

-- Mason
vim.keymap.set("n", "<leader>M", "<cmd>Mason<cr>", { desc = "Mason" })

-- Lazy
vim.keymap.set("n", "<leader>L", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Oil
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })

-- Trouble
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>xX",
	"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
	{ desc = "Buffer Diagnostics (Trouble)" }
)
vim.keymap.set("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })
vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>cl",
	"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
	{ desc = "LSP Definitions / references / ... (Trouble)" }
)

-- Code formatting
vim.keymap.set("n", "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, {
	desc = "Format code",
})

-- ToggleTerm
vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm direction=horizontal<CR>", {
	desc = "Toggle terminal",
})

vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", {
	desc = "Floating terminal",
})

vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>", {
	desc = "Vertical terminal",
})

vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", {
	desc = "Horizontal terminal",
})

vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], {
	desc = "Exit terminal mode",
})

-- TODO Comments
vim.keymap.set("n", "<leader>xt", "<cmd>Trouble todo toggle<CR>", {
	desc = "TODO list (Trouble)",
})

vim.keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<CR>", {
	desc = "Find TODOs (Telescope)",
})

vim.keymap.set("n", "]t", function()
	require("todo-comments").jump_next()
end, {
	desc = "Next TODO",
})

vim.keymap.set("n", "[t", function()
	require("todo-comments").jump_prev()
end, {
	desc = "Previous TODO",
})

-- Mini-buf remove
vim.keymap.set("n", "<leader>bd", function()
	require("mini.bufremove").delete(0, false)
end, {
	desc = "Close buffer (keep layout)",
})

-- Copilot Chat
vim.keymap.set("n", "<leader>aa", "<cmd>CopilotChatToggle<CR>", {
	desc = "Toggle AI Chat",
})

vim.keymap.set("n", "<leader>ae", "<cmd>CopilotChatExplain<CR>", {
	desc = "Explain code",
})

vim.keymap.set("n", "<leader>ar", "<cmd>CopilotChatReview<CR>", {
	desc = "Review code",
})

vim.keymap.set("n", "<leader>af", "<cmd>CopilotChatFix<CR>", {
	desc = "Fix code",
})

vim.keymap.set("n", "<leader>at", "<cmd>CopilotChatTests<CR>", {
	desc = "Generate tests",
})
vim.keymap.set("x", "<leader>ae", "<cmd>CopilotChatExplain<CR>", {
	desc = "Explain selection",
})

-- Which-key groups
require("which-key").add({
	{ "<leader>l", group = "Lazygit" },
	{ "<leader>f", group = "Find" },
	{ "<leader>c", group = "Code" },
	{ "<leader>x", group = "Diagnosis" },
	{ "<leader>a", group = "AI / Copilot" },
	{ "<leader>b", group = "Buffer" },
	{ "<leader>t", group = "Terminal" },
	{ "<leader>o", group = "Orgmode" },
})

-- Local leader
vim.keymap.set("n", "<localleader>r", "<cmd>!python3 %<CR>", {
	desc = "Run Python script",
	buffer = true,
})
