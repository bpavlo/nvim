# Gremlin's simplified config

## Structure

Keeping it simple for my very stupid self.

```
colors/
  oksolar.lua
init.lua
nvim-pack-lock.json
```


## Plugins

Managed with [`vim.pack`](https://neovim.io/doc/user/pack.html#vim.pack);

- [snacks.nvim](https://github.com/folke/snacks.nvim): fuzzy picker (files, buffers, grep, symbols, diagnostics)
- [which-key.nvim](https://github.com/folke/which-key.nvim): key-hint popup
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig): language server settings
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter): grammars, installed on first use per file type
- [mini.base16](https://github.com/nvim-mini/mini.base16): builds the OKSolar colorscheme in `colors/oksolar.lua`
