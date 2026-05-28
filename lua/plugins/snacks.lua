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
            scratch = {}
        },
        keys = {
            {
                "<leader>ts",
                function () Snacks.scratch() end,
                desc = "Toggle Scratch Buffer"
            },
            { "<leader>tS",  function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
        }
    },

}
