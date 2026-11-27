return {
  -- 2. Cấu hình Neo-tree để tự động cập nhật icon và trạng thái khi tạo file mới bằng phím 'a'
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        use_libuv_file_watcher = true, -- Tự động theo dõi và làm mới khi tạo/sửa file
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    },
  },
}
