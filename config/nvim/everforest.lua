return {
	"sainnhe/everforest",
	lazy = false,
	priority = 1000,
	config = function()
		-- options: "soft", "medium", "hard"
		vim.g.everforest_background = "medium"
		vim.g.everforest_better_performance = 1
	end,
}
