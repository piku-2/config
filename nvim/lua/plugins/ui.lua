return {
  -- ステータスラインからLSP名を消す
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_x = vim.tbl_filter(function(item)
        local name = type(item) == "table" and item[1] or item
        return name ~= "lsp_status"
      end, opts.sections.lualine_x or {})
      return opts
    end,
  },

  -- 右下のLSP通知を消す
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        progress = {
          enabled = false,
        },
        message = {
          enabled = false,
        },
      },
    },
  },
}
