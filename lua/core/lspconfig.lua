vim.lsp.config['lua_ls'] = {
    cmd = { 'lua-language-server' },
    filetype = { 'lua' },
    root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".git" },

    setting = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            diagnostics = { 
                globals = { 'vim' } 
            },
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
            telemetry = {
                enable = false,
            },
        },
    },
}
vim.lsp.enable('lua_ls')

vim.lsp.config['gopls'] = {
    filetype = { 'go' },
    settings = {
        gopls = {
            analyses = {
                unusedparams = true,
            },
            staticcheck = true,
            gofumpt = true,
            completeUnimported = true,
            usePlaceholders = true,
            semanticTokens = true,
            hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
            },
        },
    },
}
vim.lsp.enable('gopls')

vim.lsp.config['clangd'] = {
    cmd = {
        "clangd",
        "--offset-encoding=utf-8",
        "--background-index",
        "--suggest-missing-includes",
        "--all-scopes-completion",
        "--clang-tidy",
        "--query-driver=/usr/bin/g++,/usr/bin/gcc,/usr/bin/clang,/usr/bin/clang++,/run/current-system/sw/bin/*,/nix/store/*-gcc-wrapper-*/bin/g++,/nix/store/*-clang-wrapper-*/bin/clang++",
        "--compile-commands-dir=build",
    },
    filetype = {
        "c", "cpp"
    },
    init_options = {
        clangdFileStatus = true,
        usePlaceholders = true,
        completeUnimported = true,
    }
}
vim.lsp.inlay_hint.enable(true)
vim.lsp.enable('clangd')

local vue_plugin_path = "/usr/local/lib/node_modules/@vue/language-server"
vim.lsp.config['ts_ls'] = {
    cmd = { 'typescript-language-server', '--stdio'},
    init_options = { 
        hostInfo = "neovim",
        plugins = {
            {
                name = "@vue/typescript-plugin",
                location = vue_plugin_path,
                languages = { "javascript", "typescript", "vue" },
            }
        }
    },
    filetypes = {
        "javascript", "typescript",
    },
    root_markers = { "package.json", "tsconfig.json", ".git"}
}
vim.lsp.enable("ts_ls")

vim.lsp.config['vue_ls'] = {
    cmd = {
        "vue-language-server", "--stdio",
    },
    filetype = { "vue" },
    root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
    init_options = {
        vue = {
          hybridMode = true,
        },
    },
}
vim.lsp.enable("vue_ls")

vim.lsp.config['vtsls'] = {
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    {
                        name = '@vue/typescript-plugin',
                        location = vim.fn.stdpath('data') .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
                        languages = { 'vue' },
                    }
                }
            }
        }
    }
}
vim.lsp.enable("vtsls")

vim.lsp.config['dockerls'] = {
  cmd = { "docker-langserver", "--stdio" },
  filetypes = { "dockerfile" },
  root_markers = { "Dockerfile", "docker-compose.yml", "compose.yml", ".git" },
  
  -- Дополнительные настройки (опционально)
  settings = {
    docker = {
      languageserver = {
        formatter = {
          ignoreMultilineInstructions = false,
        },
      },
    },
  },
}
vim.lsp.enable("dockerls")

vim.lsp.config['docker_compose_language_service'] = {
  cmd = { "compose-language-service", "--stdio" },
  filetypes = { "yaml.docker-compose" }, -- требует правильной настройки filetype в Neovim
  root_markers = { "docker-compose.yml", "compose.yml", ".git" },
}
vim.lsp.enable('docker_compose_language_service')

vim.lsp.config['yamlls'] = {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab" },
  root_markers = { ".git" },
  settings = {
    -- Отключаем отправку телеметрии RedHat
    redhat = { telemetry = { enabled = false } },
    yaml = {
      -- Включаем форматирование (по умолчанию в сервере выключено)
      format = { enable = true },
      -- Автоматическая подгрузка JSON-схем со SchemaStore
      schemaStore = {
        enable = true,
        url = "https://schemastore.org",
      },
      -- Ручное сопоставление специфичных схем (например, для Kubernetes)
      schemas = {
        -- ["kubernetes"] = "glob_pattern_тут",
      },
    },
  },
}
vim.lsp.enable("yamlls")

-- Встроенная конфигурация rust-analyzer для Neovim 0.11+
vim.lsp.config['rust_analyzer'] = {
  -- Путь к бинарнику. Если rustup добавил его в PATH, достаточно просто имени.
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", "rust-toolchain", "rust-toolchain.toml", ".git" },
  -- Специфичные настройки для работы Cargo и подсказок
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" },
      checkOnSave = true,
      -- Настройка встроенных подсказок типов и аргументов (Inlay Hints)
      inlayHints = {
        bindingModeHints = { enable = true },
        chainingHints = { enable = true },
        closingBraceHints = { enable = true },
        parameterHints = { enable = true },
        typeHints = { enable = true },
      },
      -- Оптимизация для больших проектов
      procMacro = {
        enable = true, -- Включает поддержку макросов (например, из serde или tokio)
      },
    },
  },
}
vim.lsp.enable('rust_analyzer')

-- Конфигурация Pyright для Neovim 0.11+
vim.lsp.config['pyright'] = {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly", -- Чтобы не спамить ошибками по всему проекту
      },
    },
  },
}
vim.lsp.enable('pyright')

vim.lsp.config['zls'] = {
    cmd = { "zls" },
    filetypes = { "zig" },
    root_markers = { "build.zig", ".zig" },
    settings = {
        single_file_support = true,
        enable_snippets = true,
        semantic_tokens = "full",
        enable_inlay_hints = true,
        inlay_hints_show_variable_type_hints = true,
        inlay_hints_show_parameter_name = true,
        inlay_hints_show_builtin = true,
    }
}
vim.lsp.enable('zls')
