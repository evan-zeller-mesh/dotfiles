return {
  "pablopunk/pi.nvim",
  dependencies = { "folke/snacks.nvim" },
  keys = {
    { "<leader>pi", "<cmd>PiAsk<cr>", desc = "Ask pi", mode = "n" },
    { "<leader>pi", ":PiAskSelection<cr>", desc = "Ask pi (selection)", mode = "v" },
  },
  opts = {
    provider = "llama-server",
    model = "Qwen_Qwen3.6-35B-A3B-Q4_K_M.gguf",
  },
  config = function(_, opts)
    local pi = require("pi")
    pi.setup(opts)

    -- pi.nvim only shows its floating status window when nvim-notify is
    -- absent, otherwise it reports progress via toast notifications. Hiding
    -- "notify" from require() for the duration of pi.run() forces the
    -- floating window every time, matching the upstream demo.
    local run = pi.run
    pi.run = function(run_opts)
      local loaded, preload = package.loaded.notify, package.preload.notify
      package.loaded.notify = nil
      package.preload.notify = function()
        error("notify hidden for pi.nvim floating UI")
      end
      local ok, err = pcall(run, run_opts)
      package.loaded.notify, package.preload.notify = loaded, preload
      if not ok then
        error(err)
      end
    end
  end,
}
