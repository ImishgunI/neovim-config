return {
    {
        "mason-org/mason.nvim",
        build = ":MasonUpdate",
        opts = {
            PATH = "prepend",
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                }
            }
        },
    },
}
