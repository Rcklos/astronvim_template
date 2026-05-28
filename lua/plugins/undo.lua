return {
    {
        'kevinhwang91/nvim-fundo',
        dependencies = {
            'kevinhwang91/promise-async',
        },
        build = function()
            require('fundo').install()
        end,
        init = function() vim.o.undofile = true end,
        config = function()
            require("fundo").setup()
        end,
        lazy = false,
    },
    {
        "y3owk1n/time-machine.nvim",
        version = "*", -- remove this if you want to use the `main` branch
        opts = {
          -- your configuration comes here
          -- or leave it empty to use the default settings
          -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>j",
                "",
                desc = "Time Machine",
            },
            {
                "<leader>jt",
                "<cmd>TimeMachineToggle<cr>",
                desc = "[Time Machine] Toggle Tree",
            },
            {
                "<leader>jx",
                "<cmd>TimeMachinePurgeCurrent<cr>",
                desc = "[Time Machine] Purge current",
            },
            {
                "<leader>jX",
                "<cmd>TimeMachinePurgeAll<cr>",
                desc = "[Time Machine] Purge all",
            },
            {
                "<leader>jl",
                "<cmd>TimeMachineLogShow<cr>",
                desc = "[Time Machine] Show log",
            },
        },
    }
}
