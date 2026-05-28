-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- 配置文件类型
vim.filetype.add({
    extension = {
        sproto = "sproto",
    },
    pattern = {
        [".*/%.sproto$"] = "sproto",
    },
})

vim.api.nvim_create_user_command("LspShowMessages", function()
    require("snacks.notifier").show_history({
        filter = function(notif)
            return type(notif.title) == "string" and vim.startswith(notif.title, "LSP")
        end,
    })
end, { desc = "Show LSP showMessage notification history" })

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here
