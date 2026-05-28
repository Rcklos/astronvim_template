-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Customize Treesitter
-- --------------------
-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      highlight = true, -- enable/disable treesitter based highlighting
      indent = true, -- enable/disable treesitter based indentation
      auto_install = true, -- enable/disable automatic installation of detected languages
      ensure_installed = {
        "lua",
        "vim",
        -- add more arguments for adding more treesitter parsers
      },
    },
  },
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  opts = function(_, opts)
    require'nvim-treesitter.parsers'.get_parser_configs().sproto = {
      install_info = {
        url = "https://github.com/hanxi/tree-sitter-sproto",
	      branch = "main",
        files = {"src/parser.c"}
      },
      filetype = "sproto",
      generate_requires_npm = false,
      requires_generate = false,
      indent = { enable = true },
      highlight = { enable = true },
    }

    if type(opts.ensure_installed) == "table" then
      vim.list_extend(opts.ensure_installed, { "sproto" })
    end

  end
  -- opts = {
  --   ensure_installed = {
  --     "lua",
  --     "vim",
  --     "sproto",
  --     -- add more arguments for adding more treesitter parsers
  --   },
  -- },
}
