return {
    {
        'nvim-telescope/telescope.nvim', version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        config = function()
            require('telescope').setup {
                defaults = {
                    preview = false,

                },
                file_ignore_patterns = {
                  "%.o", "%.so", "%.a", "%.out", "%.exe", "%.dll",
                  "build/", ".cache/", ".git/"
                },
            }
        end,
    },
}
