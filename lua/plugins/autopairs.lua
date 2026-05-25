return {
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true,
        spec = function()
            require('nvim-autopairs').setup()
        end,
    }
}
