return {
  {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
    ft = { "cs", "fsharp", "vb" },
    config = function()
      local dotnet = require("easy-dotnet")

      dotnet.setup({
        -- Options
        terminal = function(path, action)
          local commands = {
            run = function()
              return "dotnet run --project " .. path
            end,
            test = function()
              return "dotnet test " .. path
            end,
            restore = function()
              return "dotnet restore " .. path
            end,
            build = function()
              return "dotnet build " .. path
            end,
          }

          local cmd = commands[action]()
          vim.cmd("botright split")
          vim.cmd("resize 10")
          vim.fn.termopen(cmd)
        end,
        secrets = {
          path = vim.fn.stdpath("data") .. "/easy-dotnet/secrets",
        },
        csproj_mappings = true,
        auto_bootstrap_namespace = true,
      })

      -- Key mappings
      vim.keymap.set("n", "<leader>dr", dotnet.run_project, { desc = "Dotnet Run" })
      vim.keymap.set("n", "<leader>dt", dotnet.test_project, { desc = "Dotnet Test" })
      vim.keymap.set("n", "<leader>db", dotnet.build_project, { desc = "Dotnet Build" })
      vim.keymap.set("n", "<leader>dR", dotnet.restore_project, { desc = "Dotnet Restore" })
      vim.keymap.set("n", "<leader>dp", dotnet.pick_project, { desc = "Dotnet Pick Project" })
      vim.keymap.set("n", "<leader>ds", dotnet.secrets, { desc = "Dotnet Secrets" })
      vim.keymap.set("n", "<leader>dn", dotnet.new_item, { desc = "Dotnet New Item" })
    end,
  },
}
