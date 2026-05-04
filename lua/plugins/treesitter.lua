return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	branch = "main",
	config = function()
		require("nvim-treesitter")
			.install({
				"javascript",
				"python",
				"lua",
				"java",
				"php",
				"php_only",
				"html",
				"css",
				"blade",
			})
			:wait(30000)

		vim.api.nsl = nil -- (no-op, ignore)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "javascript", "python", "lua", "java", "php", "html", "css", "blade" },
			callback = function()
				vim.treesitter.start()
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
