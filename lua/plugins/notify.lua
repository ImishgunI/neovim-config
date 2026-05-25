return {
    {
        "rcarriga/nvim-notify",
        opts = {
            render = "compact",
        },
        config = function()
            require("notify").setup()
            vim.notify = require("notify")
        end,
    },
}
