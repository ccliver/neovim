vim.g.mapleader = "\\"

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.cmd("source ~/.vimrc")
-- the vimrc's netrw drawer autocmd would call :Lexplore, which doesn't exist with netrw disabled
pcall(vim.api.nvim_del_augroup_by_name, "ProjectDrawer")
-- 'paste' disables mappings and autoindent; nvim handles bracketed paste itself
vim.opt.paste = false

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "loctvl842/monokai-pro.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("monokai-pro-classic")
      vim.api.nvim_set_hl(0, "LineNr", { fg = "#a8a8a8" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#d0d0d0" })
    end,
  },
  { "hashivim/vim-terraform" },
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        hijack_directories = { enable = true, auto_open = true },
        view = { width = 30 },
        update_focused_file = { enable = true },
      })
      vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })

      -- `nvim .` (or any directory): cd into it and open the tree beside an empty buffer
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function(data)
          if vim.fn.isdirectory(data.file) == 1 then
            vim.cmd.cd(data.file)
            require("nvim-tree.api").tree.open()
          end
        end,
      })
    end,
  },
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          offsets = { { filetype = "NvimTree", text = "Files", text_align = "left", separator = true } },
          diagnostics = false,
        },
      })
      vim.keymap.set("n", "gt", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer tab" })
      vim.keymap.set("n", "gT", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer tab" })
      vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer tab" })
    end,
  },
})
