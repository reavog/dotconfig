local builtin = require('telescope.builtin')
return 
{
	'nvim-telescope/telescope.nvim', version = '*',
	dependencies = {
		'nvim-lua/plenary.nvim',
		-- optional but recommended
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	},
	keys = {
		{'<leader>ff', function() builtin.find_files() end, desc = 'Telescope find files'},
		{'<C-p>', function() builtin.git_file() end, desc = 'Telescope git file search'},
		{'<leader>fs', function() builtin.grep_string({ search = vim.fn.input("Grep > ") }) end, desc = 'Telescope grep search' },
	},
}
