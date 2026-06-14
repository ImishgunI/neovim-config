vim.keymap.set("n", "<C-s>", ":w<CR>")
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<C-f>", builtin.find_files)
vim.keymap.set("n", "<C-g>", builtin.live_grep)
vim.keymap.set("n", "<C-b>", builtin.buffers)
local api = require("nvim-tree.api")
vim.keymap.set("n", "<leader>e", api.tree.open)
vim.keymap.set("n", "q", api.tree.close)
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = args.buf, desc = 'Hover documentation' })
    end,
})
