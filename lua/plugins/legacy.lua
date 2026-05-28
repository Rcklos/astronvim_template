return {
    'danilamihailov/beacon.nvim',
    -- goto-preview
    {
        "rmagatti/goto-preview",
        event = "BufEnter",
        config = true,
        opts = {
            default_mappings = true,
        },
    },
    -- wakatime
    {
        'wakatime/vim-wakatime'
        , lazy = false
    },
    "nvim-lua/plenary.nvim",
    {
    	"L3MON4D3/LuaSnip",
    	-- follow latest release.
    	version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
    	-- install jsregexp (optional!).
    	build = "make install_jsregexp"
    },
    -- { "max397574/better-escape.nvim", enabled = false },
    "sindrets/diffview.nvim",
    {
        "ray-x/lsp_signature.nvim",
        event = "BufRead",
        config = function() require("lsp_signature").setup() end,
    },
    {
        "okuuva/auto-save.nvim",
        version = '^1.0.0', -- see https://devhints.io/semver, alternatively use '*' to use the latest tagged release
        cmd = "ASToggle", -- optional for lazy loading on command
        event = { "InsertLeave", "TextChanged" }, -- optional for lazy loading on trigger events
        opts = {
          -- your config goes here
          -- or just leave it empty :)
        },
    },

    { -- 自动美化空格
        "mcauley-penney/tidy.nvim",
        opts = {
            enabled_on_save = false,
            only_modified_lines = true,
        },
        keys = {
            {
                "<leader>tb",
                function() require("tidy").toggle() end,
                desc = "Toggle tidy",
            },
            {
                "<leader>tr",
                function() require("tidy").run() end,
                desc = "Run tidy"
            }
        },
    },
}
