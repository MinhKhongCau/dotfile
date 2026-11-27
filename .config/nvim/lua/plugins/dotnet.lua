return {
  -- 1. Kích hoạt gói hỗ trợ C# / .NET chính thức của LazyVim
  -- (Tự động cài OmniSharp, Treesitter C#, và các công cụ debug/test cho .NET)
  { import = "lazyvim.plugins.extras.lang.omnisharp" },

  --2. Cấu hình neovim cho phép gợi ý thư viện import của dotnet
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          enable_import_completion = true, -- Bắt buộc bật dòng này để tự động gợi ý & thêm 'using'
          organize_imports_on_format = true, -- Tự động sắp xếp lại using khi format code
        },
      },
    },
  },
}
