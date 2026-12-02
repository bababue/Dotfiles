return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = {
		"markdown",
		"AgenticChat",
		"AgenticInput",
	},
	config = function()
		require("render-markdown").setup({
			file_types = {
				"markdown",
				"AgenticChat",
				"AgenticInput",
			},
		})
	end,
}
