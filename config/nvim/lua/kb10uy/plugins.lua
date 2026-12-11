local function github(repo)
  return "https://github.com/" .. repo;
end

--- Initializes LSP server settings.
local function initialize_lsp()
  local cmp = require("cmp");
  local types = require("cmp.types");
  local cmp_lsp = require("cmp_nvim_lsp");

  cmp.setup({
    snippet = {
      expand = function (args)
        vim.snippet.expand(args.body);
      end,
    },
    mapping = {
      ["<C-w>"] = { i = cmp.mapping.select_prev_item({ behavior = types.cmp.SelectBehavior.Select }) },
      ["<C-s>"] = { i = cmp.mapping.select_next_item({ behavior = types.cmp.SelectBehavior.Select }) },
      ["<C-Space>"] = cmp.mapping(cmp.mapping.complete(), { "i", "c" }),
      ["<CR>"] = cmp.mapping.confirm({ select = true }),
    },
    sources = cmp.config.sources(
      {
        { name = "nvim_lsp" },
      },
      {
        { name = "buffer" },
      }
    ),
  });

  cmp.setup.cmdline("/", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = "buffer"},
    },
  });
  cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources(
      {
        { name = "path" },
      },
      {
        { name = "cmdline" },
      }
    )
  });

  -- Register LSP servers
  local capabilities = cmp_lsp.default_capabilities();
  vim.lsp.config("rust_analyzer", {
    capabilities = capabilities,
    cmd = { "rustup", "run", "stable", "rust-analyzer" },
  });
  vim.lsp.config("clangd", { capabilities = capabilities });
  vim.lsp.enable({ "rust_analyzer", "clangd" });

  -- Set completion options
  vim.opt.completeopt = { "noinsert", "menuone", "noselect" };
  vim.opt.shortmess:append({ c = true });
end

local function setup()
  vim.g.user_emmet_install_global = 0;
  vim.g.lean_config = { mappings = true };
  vim.pack.add({
    -- Editor extensions
    github("editorconfig/editorconfig-vim"),
    github("kana/vim-operator-user"),
    github("rhysd/vim-operator-surround"),
    github("mattn/emmet-vim"),
    github("ibhagwan/fzf-lua"),

    -- Filetypes
    github("dmix/elvish.vim"),
    github("cespare/vim-toml"),
    github("rust-lang/rust.vim"),
    github("chr4/nginx.vim"),
    github("isobit/vim-caddyfile"),
    github("google/vim-jsonnet"),
    github("Julian/lean.nvim"),

    -- LSP
    github("neovim/nvim-lspconfig"),
    github("hrsh7th/nvim-cmp"),
    github("hrsh7th/cmp-nvim-lsp"),
    github("hrsh7th/cmp-path"),

    -- Misc.
    github("vim-jp/vimdoc-ja"),
    github("sonph/onehalf"),
  });

  local onehalf = vim.pack.get({ "onehalf" }, { info = false })[1];
  vim.opt.rtp:append(onehalf.path .. "/vim");

  vim.api.nvim_create_autocmd("FileType", {
    pattern = { "rust", "go", "c", "cpp" },
    once = true,
    callback = initialize_lsp,
  });
end

return { setup = setup };
