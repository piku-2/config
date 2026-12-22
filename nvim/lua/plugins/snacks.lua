return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        -- 検索（<leader>ff など）で隠しファイルを表示しつつ .git 等を除外
        hidden = true,
        ignored = true, -- .gitignore対象も見たい場合のみ true
        exclude = {
          ".git",
          ".svn",
          ".hg",
          "CVS",
          ".DS_Store",
          "Thumbs.db",
        },
        sources = {
          -- 左側のファイルエクスプローラー（<leader>e）
          explorer = {
            hidden = true,
            ignored = true, -- 不要なら false または削除
            exclude = {
              ".git",
              ".svn",
              ".hg",
              "CVS",
              ".DS_Store",
              "Thumbs.db",
            },
          },
        },
      },
    },
  },
}
