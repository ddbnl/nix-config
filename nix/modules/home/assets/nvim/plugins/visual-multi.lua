return {
  {
    "mg979/vim-visual-multi",
    branch = "master",
    lazy = false,
    init = function()
      -- Basic settings
      vim.g.VM_theme = "purplegray"
      vim.g.VM_highlight_matches = "underline"

      -- Key mappings (optional, customize as needed)
      vim.g.VM_maps = {
        ["Find Under"] = "<C-n>",
        ["Find Subword Under"] = "<C-n>",
        ["Select All"] = "<C-A-n>",
        ["Start Regex Search"] = "\\/",
        ["Add Cursor Down"] = "<C-Down>",
        ["Add Cursor Up"] = "<C-Up>",
        ["Add Cursor At Pos"] = "\\\\",
        ["Visual Regex"] = "\\/",
        ["Visual All"] = "\\A",
        ["Visual Add"] = "\\a",
        ["Visual Find"] = "\\f",
        ["Visual Cursors"] = "\\c",
      }

      -- Don't show mode messages for VM
      vim.g.VM_set_statusline = 0
      vim.g.VM_silent_exit = 1
    end,
  },
}
