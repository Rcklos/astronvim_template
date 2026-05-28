return {
    -- customize dashboard options
    {
        "folke/snacks.nvim",
        opts = {
            dashboard = {
                preset = {
                    header = table.concat({
                        " █████  ███████ ████████ ██████   ██████ ",
                        "██   ██ ██         ██    ██   ██ ██    ██",
                        "███████ ███████    ██    ██████  ██    ██",
                        "██   ██      ██    ██    ██   ██ ██    ██",
                        "██   ██ ███████    ██    ██   ██  ██████ ",
                        "",
                        "███    ██ ██    ██ ██ ███    ███",
                        "████   ██ ██    ██ ██ ████  ████",
                        "██ ██  ██ ██    ██ ██ ██ ████ ██",
                        "██  ██ ██  ██  ██  ██ ██  ██  ██",
                        "██   ████   ████   ██ ██      ██",
                    }, "\n"),
                },
            },
            picker = {
                highlights = {
                    normal = "SnacksPickerNormal", -- 关联自定义高亮组
                    match = "SnacksPickerMatch",
                    selected = "SnacksPickerSelected",
                    title = "SnacksPickerTitle",
                },
            },
            notifier = {
                timeout = 6000,
                width = { min = 40, max = 0.65 },
                height = { min = 1, max = 0.8 },
            },
            styles = {
                notification = {
                    wo = {
                        wrap = true,
                        linebreak = true,
                        breakindent = true,
                    },
                },
            },
            scratch = {}
        },
        keys = {
            {
                "<leader>ts",
                function () Snacks.scratch() end,
                desc = "Toggle Scratch Buffer"
            },
            { "<leader>tS",  function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
            {
                "<leader>fL",
                function()
                    Snacks.notifier.show_history({
                        filter = function(notif)
                            return type(notif.title) == "string" and vim.startswith(notif.title, "LSP")
                        end,
                    })
                end,
                desc = "Find LSP messages",
            },
        }
    },
    {
        "AstroNvim/astrocore",
        opts = function(_, opts)
            local maps = opts.mappings

            maps.n["<Leader>fn"] = {
                function()
                    require("snacks.notifier").show_history()
                end,
                desc = "Find notifications",
            }

            maps.n["<Leader>fN"] = {
                function()
                    require("snacks").picker.notifications()
                end,
                desc = "Find notifications (picker)",
            }
        end,
    },

}
