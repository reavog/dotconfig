-- :Ex keymap
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- opens lazy.nvim logs
vim.keymap.set("n", "<leader>l", ":Lazy<CR>", { desc = "Open Lazy" })

-- Undotree toggle
vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

-- buffer keymaps
vim.keymap.set("n", "<S-h>", vim.cmd.bp)
vim.keymap.set("n", "<S-l>", vim.cmd.bn)
--buffer manipulation
vim.keymap.set("n", "<leader>bd", vim.cmd.bd, { desc = "Close current buffer" })
vim.keymap.set("n", "<leader>bp", vim.cmd.BufferLineCloseLeft, { desc = "Close buffers to the left" })
vim.keymap.set("n", "<leader>bn", vim.cmd.BufferLineCloseRight, { desc = "Close buffers to the right" })
vim.keymap.set("n", "<leader>bo", vim.cmd.BufferLineCloseOthers, { desc = "Close other buffers" })

-- nvim-tree keymaps
vim.keymap.set("n", "<leader>e", vim.cmd.NvimTreeToggle)

-- window traversal kepmap
vim.keymap.set("n", "<leader>v", "<C-w>v", { desc = "Create vertical split" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to down window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to up window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- code keymap
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float)

-- lazygit keymap
vim.keymap.set("n", "<leader>gg", function()
	local buf = vim.api.nvim_create_buf(false, true)
	local width = math.floor(vim.o.columns * 0.9)
	local height = math.floor(vim.o.lines * 0.9)

	vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2),
		style = "minimal",
		border = "rounded",
	})

	vim.fn.jobstart("lazygit", {
		term = true,
		on_exit = function()
			vim.api.nvim_buf_delete(buf, { force = true })
		end,
	})

	vim.cmd("startinsert")
end)

-- move command remap
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")

-- system clipboard yank
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')

-- typst compile
vim.keymap.set("n", "<leader>tc", function()
	vim.cmd("!typst compile " .. vim.fn.shellescape(vim.fn.expand("%")))
end, { desc = "Typst compile current file" })

-- for wrap
vim.keymap.set("n", "j", "gj", { buffer = true })
vim.keymap.set("n", "k", "gk", { buffer = true })
