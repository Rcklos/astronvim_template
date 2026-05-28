-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- Configuration table of features provided by AstroLSP
    features = {
      codelens = true, -- enable/disable codelens refresh on start
      inlay_hints = true, -- enable/disable inlay hints on start
      semantic_tokens = true, -- enable/disable semantic token highlighting
    },
    -- customize lsp formatting options
    formatting = {
      -- control auto formatting on save
      format_on_save = {
        enabled = true, -- enable or disable format on save globally
        allow_filetypes = { -- enable format on save for specified filetypes only
          -- "go",
        },
        ignore_filetypes = { -- disable format on save for specified filetypes
          -- "python",
        },
      },
      disabled = { -- disable formatting capabilities for the listed language servers
        -- disable lua_ls formatting capability if you want to use StyLua to format your lua code
        "lua_ls",
        "clangd",
      },
      timeout_ms = 1000, -- default format timeout
      -- filter = function(client) -- fully override the default formatting function
      --   return true
      -- end
    },
    -- enable servers that you already have installed without mason
    servers = {
      -- "pyright"
    },
    -- customize language server configuration passed to `vim.lsp.config`
    -- client specific configuration can also go in `lsp/` in your configuration root (see `:h lsp-config`)
    config = {
      -- ["*"] = { capabilities = {} }, -- modify default LSP client settings such as capabilities
      lua_ls = {
        cmd = {"lua-language-server", "--develop=true"},
      },
      ts_ls = {
        filetypes = {
          "javascript", "javascripttreact", "javascript.jsx",
          "typescript", "typescripttreact", "typescript.tsx",
          "vue"
        },
        init_options = {
          plugins = {
            {
              name = "@vue/typescript-plugin",
              -- location = "/Users/centurygame/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin",
              location = "/Users/centurygame/Library/pnpm/global/5/node_modules/@vue/typescript-plugin",
              languages = {"javascript", "typescript", "vue"}
            }
          }
        },
        -- settings = {
        --   typescript = {
        --     tsserver = {
        --       useSyntaxServer = "never",
        --     },
        --     inlayHints = {
        --       includeInlayParameterNameHints = "all",
        --       includeInlayParameterNameHintsWhenArgumentMatchesName = true,
        --       includeInlayFunctionParameterTypeHints = true,
        --       includeInlayVariableTypeHints = true,
        --       includeInlayVariableTypeHintsWhenTypeMatchesName = true,
        --       includeInlayPropertyDeclarationTypeHints = true,
        --       includeInlayFunctionLikeReturnTypeHints = true,
        --       includeInlayEnumMemberValueHints = true,
        --     }
        --   }
        -- }
      },
      -- volar = {
      --   cmd = {"pnpm", "vue-language-server", "--stdio"},
      --   init_options = {
      --     vue = {
      --       hybridMode = true
      --     }
      --   }
      -- }
    },
    -- customize how language servers are attached
    handlers = {
      -- a function with the key `*` modifies the default handler, functions takes the server name as the parameter
      -- ["*"] = function(server) vim.lsp.enable(server) end

      -- the key is the server that is being setup with `vim.lsp.config`
      -- rust_analyzer = false, -- setting a handler to false will disable the set up of that language server
    },
    lsp_handlers = {
      ["window/showMessage"] = function(_, result, ctx)
        if not result or not result.message then return end

        local client = ctx and ctx.client_id and vim.lsp.get_client_by_id(ctx.client_id)
        local title = ("LSP%s"):format(client and (": " .. client.name) or "")
        local levels = {
          [vim.lsp.protocol.MessageType.Error] = vim.log.levels.ERROR,
          [vim.lsp.protocol.MessageType.Warning] = vim.log.levels.WARN,
          [vim.lsp.protocol.MessageType.Info] = vim.log.levels.INFO,
          [vim.lsp.protocol.MessageType.Log] = vim.log.levels.DEBUG,
        }

        vim.notify(result.message, levels[result.type] or vim.log.levels.INFO, { title = title })
      end,
    },
    -- Configure buffer local auto commands to add when attaching a language server
    autocmds = {
      -- first key is the `augroup` to add the auto commands to (:h augroup)
      lsp_codelens_refresh = {
        -- Optional condition to create/delete auto command group
        -- can either be a string of a client capability or a function of `fun(client, bufnr): boolean`
        -- condition will be resolved for each client on each execution and if it ever fails for all clients,
        -- the auto commands will be deleted for that buffer
        cond = "textDocument/codeLens",
        -- cond = function(client, bufnr) return client.name == "lua_ls" end,
        -- list of auto commands to set
        {
          -- events to trigger
          event = { "InsertLeave", "BufEnter" },
          -- the rest of the autocmd options (:h nvim_create_autocmd)
          desc = "Refresh codelens (buffer)",
          callback = function(args)
            if require("astrolsp").config.features.codelens then vim.lsp.codelens.refresh { bufnr = args.buf } end
          end,
        },
      },
    },
    -- mappings to be set up on attaching of a language server
    mappings = {
      n = {
        -- a `cond` key can provided as the string of a server capability to be required to attach, or a function with `client` and `bufnr` parameters from the `on_attach` that returns a boolean
        gd = {
          function() Snacks.picker.lsp_definitions() end,
          desc = "Definition of current symbol",
          cond = "textDocument/definition",
        },
        gD = {
          function() Snacks.picker.lsp_declarations() end,
          desc = "Declaration of current symbol",
          cond = "textDocument/declaration",
        },
        grr = {
          function() Snacks.picker.lsp_references() end,
          desc = "References of current symbol",
          cond = "textDocument/references"
        },
        ["<Leader>uY"] = {
          function() require("astrolsp.toggles").buffer_semantic_tokens() end,
          desc = "Toggle LSP semantic highlight (buffer)",
          cond = function(client)
            return client:supports_method "textDocument/semanticTokens/full" and vim.lsp.semantic_tokens ~= nil
          end,
        },
      },
    },
    -- A custom `on_attach` function to be run after the default `on_attach` function
    -- takes two parameters `client` and `bufnr`  (`:h lsp-attach`)
    on_attach = function(client, bufnr)
      -- this would disable semanticTokensProvider for all clients
      -- client.server_capabilities.semanticTokensProvider = nil
    end,
  },
}
