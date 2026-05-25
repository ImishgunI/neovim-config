return {
    {
      'nvim-treesitter/nvim-treesitter',
      lazy = false,
      build = ':TSUpdate',
        config = function()
            require('nvim-treesitter').setup {
                install_dir = vim.fn.stdpath('data') .. '/site'
            }
            require('nvim-treesitter').install { 
                'rust', 'javascript', 'zig', 'go', 'python',
                'c', 'cpp', 'typescript', 'vue', 'markdown',
                'vimdoc', 'lua', 'markdown_inline', 'yaml',
                'nginx', 'dockerfile', 'json', 'zsh', 'passwd',
                'html', 'css', 'vim'
            }
        end,
    },
}
