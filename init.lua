vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.undofile = true
vim.o.swapfile = false
vim.o.scrolloff = 8
vim.o.clipboard = "unnamedplus"
vim.o.winborder = "rounded"
vim.o.completeopt = "menuone,noselect,fuzzy,popup"
vim.o.autocomplete = true
vim.o.complete = ".,o"
vim.o.list = false
vim.o.cursorline = true
vim.o.cursorlineopt = 'number'
vim.o.signcolumn = 'yes'
vim.o.statuscolumn = '%s%=%l '

-- Plugins
vim.pack.add({
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-mini/mini.base16",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

vim.cmd.packadd("nvim.undotree")

require("snacks").setup({
  picker = {
    enabled = true,
  },
})
require("which-key").setup()

-- Colorscheme
vim.cmd.colorscheme("oksolar")

-- Treesitter
local ts = require("nvim-treesitter")
ts.install({ "bash", "fish", "nix", "python" })


vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if vim.list_contains(ts.get_available(), lang) then
      ts.install(lang)
    end
    pcall(vim.treesitter.start)
  end,
})

-- LSP

local servers = {
  bashls = "bash-language-server",
  docker_language_server = "docker-language-server",
  fish_lsp = "fish-lsp",
  gopls = "gopls",
  helm_ls = "helm_ls",
  lua_ls = "lua-language-server",
  nil_ls = "nil",
  ruff = "ruff",
  terraformls = "terraform-ls",
  tinymist = "tinymist",
  ty = "ty",
  yamlls = "yaml-language-server",
}
for name, program in pairs(servers) do
  if vim.fn.executable(program) == 1 then
    vim.lsp.enable(name)
  end
end

vim.lsp.config("nil_ls", {
  settings = {
    ["nil"] = {
      formatting = { command = { "nixfmt" } },
    },
  },
})

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = {
    "*.sh", "*.fish", "*.nix", "*.py", "*.lua",
    "*.yaml", "*.yml", "*.go", "*.tf", "*.typ",
  },
  callback = function() vim.lsp.buf.format() end,
})

-- Keymaps

vim.keymap.set("n", "<leader>f", function() Snacks.picker.files() end, { desc = "Files" })
vim.keymap.set("n", "<leader>b", function() Snacks.picker.buffers() end, { desc = "Buffers" })
vim.keymap.set("n", "<leader>/", function() Snacks.picker.grep() end, { desc = "Search text" })
vim.keymap.set("n", "<leader>h", function() Snacks.picker.help() end, { desc = "Help" })
vim.keymap.set("n", "<leader>s", function() Snacks.picker.lsp_symbols() end, { desc = "Symbols" })
vim.keymap.set("n", "<leader>d", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>k", function() Snacks.picker.keymaps() end, { desc = "Search keymaps" })
vim.keymap.set("n", "<leader>u", "<cmd>Undotree<cr>", { desc = "Undotree" })
