return {
	"navarasu/onedark.nvim",
	enabled = false,
	priority = 1000,
	config = function()
		require("onedark").setup({
			style = "darker",
		})
	end,
}
