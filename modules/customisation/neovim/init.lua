-- Neovim configuration (managed by Nix, see modules/home.nix)

vim.g.mapleader = " "
vim.opt.number = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.updatetime = 250

-- File explorer sidebar
require("nvim-tree").setup({
  view = { width = 34, side = "left" },
  renderer = { group_empty = true, indent_markers = { enable = true } },
  git = { enable = true },
})

-- Open the tree automatically when nvim starts on a directory (or nothing)
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local argv = vim.fn.argv()
    if #argv == 0 or vim.fn.isdirectory(argv[1]) == 1 then
      vim.cmd("NvimTreeOpen")
    end
  end,
})

-- <Space>e  toggle sidebar (reveals current file when open)
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeFindFileToggle<cr>", { desc = "Toggle file explorer" })

-- :SudoWrite [file] — save root-owned files (e.g. anything under /etc/nixos)
vim.api.nvim_create_user_command("SudoWrite", function(ctx)
  local file = (ctx.args ~= "") and ctx.args or vim.fn.expand("%:p")
  vim.cmd("write !sudo tee " .. vim.fn.shellescape(file) .. " > /dev/null")
  vim.notify("Saved with sudo: " .. file, vim.log.levels.INFO)
end, { nargs = "?", desc = "Write current (or given) file with sudo" })
