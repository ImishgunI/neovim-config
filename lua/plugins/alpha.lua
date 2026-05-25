return {
    {
        "goolord/alpha-nvim",
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            local alpha = require("alpha")
            local dashboard = require("alpha.themes.dashboard")

            -- 1. Настройка логотипа (ASCII-арт)
            dashboard.section.header.val = {
                "                                                     ",
                "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
                "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
                "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
                "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
                "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
                "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
                "                                                     ",
            }

            -- 2. Кнопки быстрого доступа (маппинги)
            -- Синтаксис: dashboard.button("клавиша", "иконка текст", "команда")
            dashboard.section.buttons.val = {
                dashboard.button("n", "  New File", "<cmd>ene <BAR> startinsert <CR>"),
                dashboard.button("f", "  Find File", "<cmd>Telescope find_files<CR>"),
                dashboard.button("r", "  Recent Files", "<cmd>Telescope oldfiles<CR>"),
                dashboard.button("g", "  Live Text Search", "<cmd>Telescope live_grep<CR>"),
                dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
            }

            -- 3. Настройка футера (нижней панели)
            -- Выведем количество плагинов, если у вас lazy.nvim
            local stats = require("lazy").stats()
            local total_plugins = stats.count
            dashboard.section.footer.val = "⚡ Loaded " .. total_plugins .. " plugins"

            -- Настройка внешнего вида футера
            dashboard.section.footer.opts.hl = "Type"
            dashboard.section.header.opts.hl = "AlphaHeader"
            dashboard.section.buttons.opts.hl = "AlphaButtons"

            -- Применяем конфигурацию
            alpha.setup(dashboard.opts)

            -- Отключаем отображение статус-линии и таб-линии на стартовом экране
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "alpha",
                callback = function()
                    vim.opt_local.laststatus = 0
                    vim.opt_local.showtabline = 0
                end,
            })

            -- Возвращаем статус-линию обратно при выходе из alpha
            vim.api.nvim_create_autocmd("BufUnload", {
                buffer = 0,
                callback = function()
                    vim.opt.laststatus = 3
                    vim.opt.showtabline = 2
                end,
            })
        end,
    },
}
