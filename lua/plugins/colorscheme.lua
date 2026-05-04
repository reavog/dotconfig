return {
	{
		"ray-x/starry.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("starry").setup({
				style = {
					name = "moonlight", -- or "dracula", "mariana", "deepocean", "earlysummer", etc.
				},
			})
			vim.cmd.colorscheme("starry")
		end,
	},
}
