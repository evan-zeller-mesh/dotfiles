return {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "MeanderingProgrammer/render-markdown.nvim",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    keys = {
        { "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", desc = "AI chat",                  mode = { "n", "v" } },
        -- { "<leader>ca", "<cmd>CodeCompanionActions<cr>",     desc = "AI actions",               mode = { "n", "v" } },
        { "<leader>ci", ":CodeCompanion ",                   desc = "AI inline prompt",         mode = { "n", "v" } },
        { "ga",         "<cmd>CodeCompanionChat Add<cr>",    desc = "Add selection to AI chat", mode = "v" },
    },
    opts = {
        adapters = {
            http = {
                druk = function()
                    return require("codecompanion.adapters").extend("openai_compatible", {
                        name = "druk",
                        formatted_name = "Qwen3.6-35B (druk)",
                        env = {
                            url = "http://192.168.1.185:8081",
                            -- Name of an env var; codecompanion resolves it at request time.
                            api_key = "DRUK_API_KEY",
                        },
                        schema = {
                            model = { default = "qwen3.6-35b-a3b" },
                        },
                    })
                end,
            },
        },
        strategies = {
            chat = { adapter = "druk" },
            inline = { adapter = "druk" },
        },
    },
}
