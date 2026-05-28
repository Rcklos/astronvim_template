local api_key = "lumos-7973e55691f74c8b53e5d3950239fd3edbc92cfbe532322bffb8b1d2567e0057d87a2d27b3ca43186ab6b9034085797c101b9ab9db6b0303ad011dd45b1b0d82.cb439841fe0cdb70039c0752b5899603"
local ai_url = "https://lumos.diandian.info/winky/qwen/v1/chat/completions"
local ai_model = "qwen3-coder-plus"

return {
    {
        "olimorris/codecompanion.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
            "hrsh7th/nvim-cmp", -- Optional: For using slash commands and variables in the chat buffer
            -- "nvim-telescope/telescope.nvim", -- Optional: For using slash commands
            { "MeanderingProgrammer/render-markdown.nvim", ft = { "markdown", "codecompanion" } }, -- Optional: For prettier markdown rendering
            { "stevearc/dressing.nvim", opts = {} }, -- Optional: Improves `vim.ui.select`
        },
        -- config = true,
        opts = function ()
            return {
                opts = {
                    language = "Chinese",
                    log_level = "DEBUG",
                },
                strategies = {
                    chat = {
                        adapter = "mydefault",
                    },
                    inline = {
                        adapter = "mydefault"
                    },
                },
                display = {
                    inline = {
                        layout = "vertical",
                    },
                    action_palette = {
                        provider = "snacks"
                    }
                },
                adapters = {
                    http = {
                        -- deepseek = function()
                        -- 		return require("codecompanion.adapters").extend("openai", {
                        -- 			env = {
                        -- 				api_key = "lumos-055741e189497c79cf1cd23ada77a33119b33cff9108dac119da852df524162a525b6ec06149363216249207dba892e47380067dff4eda2e459b152ea069511a.70b0a3511a718066e9dde1ffb0613782"
                        -- 			},
                        -- 			schema = {
                        -- 				model = {
                        -- 					-- default = "deepseek-ai/DeepSeek-R1",
                        -- 					-- default = "deepseek-ai/DeepSeek-R1-Distill-Qwen-7B",
                        -- 					-- default = "Qwen/Qwen2.5-Coder-32B-Instruct"
                        -- 				  default = "deepseek-reasoner"
                        -- 				},
                        -- 				max_tokens = {
                        -- 					default = 30000
                        -- 				},
                        -- 			},
                        -- 			url = "https://lumos-test.diandian.info/winky/deepseek/v1/chat/completions",
                        -- 		})
                        -- end,
                        -- claude = function()
                        -- 		return require("codecompanion.adapters").extend("openai", {
                        -- 			env = {
                        -- 				api_key = api_key
                        -- 			},
                        -- 			schema = {
                        -- 				model = {
                        -- 					-- default = "deepseek-ai/DeepSeek-R1",
                        -- 					-- default = "deepseek-ai/DeepSeek-R1-Distill-Qwen-7B",
                        -- 					-- default = "Qwen/Qwen2.5-Coder-32B-Instruct"
                        -- 				  default = "claude-opus-4-20250514"
                        -- 				},
                        -- 				max_tokens = {
                        -- 					default = 30000
                        -- 				},
                        -- 			},
                        -- 		  url = "https://lumos.diandian.info/winky/claude/v1/chat/completions",
                        -- 		})
                        -- end,
                        mydefault = function()
                    		return require("codecompanion.adapters").extend("openai", {
                    			env = {
                    				api_key = api_key
                    			},
                    			schema = {
                    				model = {
                    				    default = ai_model
                    				},
                    				max_tokens = {
                    					default = 30000
                    				},
                    			},
                    		    url = ai_url,
                    		})
                        end,
                    }
                    -- ollama = function ()
                    --   return require("codecompanion.adapters").extend("ollama", {
                    --     env = {
                    --       url = "http://localhost:11434",
                    --     },
                    --     headers = {
                    --       ["Content-Type"] = "appliacation/json",
                    --     },
                    --     schema = {
                    --       -- default = "minicpm-v",
                    --       default = "modelscope.cn/unsloth/DeepSeek-R1-Distill-Qwen-7B-GGUF",
                    --     },
                    --     parameters = {
                    --       sync = true,
                    --     }
                    --   })
                    -- end
                }
            }
        end,
    },
    {
        "coder/claudecode.nvim",
        dependencies = { "folke/snacks.nvim" },
        config = true,
        keys = {
            { "<leader>a", nil, desc = "AI/Claude Code" },
            { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
            { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
            { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
            { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
            { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
            { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
            { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
            {
                "<leader>as",
                "<cmd>ClaudeCodeTreeAdd<cr>",
                desc = "Add file",
                ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
            },
            -- Diff management
            { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
            { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
        },
    }
}
