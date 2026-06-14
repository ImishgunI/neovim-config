return {
    {
      "romus204/tree-sitter-manager.nvim",
      dependencies = {},
      config = function()
        require("tree-sitter-manager").setup({
          -- Default Options
          ensure_installed = {
              "lua", "vim", "vimdoc", "markdown", "markdown_inline",
              "python", "javascript", "typescript", "vue", "go",
              "rust", "c", "cpp", "dockerfile", "nginx", "yaml",
              "html", "css", "json", "zsh", "passwd", "zig",
          }, 
          border = nil, 
          auto_install = true,
          highlight = true,
          -- languages = {}, -- override or add new parser sources
        })
      end
    }, 
}
