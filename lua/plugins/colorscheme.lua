return {
    --[[ {
        "catppuccin/nvim",
        priority = 1000,
        lazy = false,
        config = function()
            require("catppuccin").setup({
                flavor = "macchiato",
                transparent_background = false,
            })
            vim.cmd.colorscheme("catppuccin")
        end,
    }, ]]
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            vim.cmd("colorscheme rose-pine")
        end
    },
}
