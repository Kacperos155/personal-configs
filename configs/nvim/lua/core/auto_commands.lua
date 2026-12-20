-- Highlight when yanking or pasting.
-- See `:h vim.hl.hl_op()`
if vim.fn.has('nvim-0.13') == 1 then
  vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
      vim.hl.hl_op({higroup='Visual', timeout=200})
    end,
  })
  vim.api.nvim_create_autocmd("TextPutPost", {
    desc = "Highlight when pasting text",
    callback = function()
      vim.hl.hl_op({higroup='Visual', timeout=200})
    end,
  })
else
  vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
      vim.hl.on_yank()
    end,
  })
end

-- Auto-open quickfix/loclist window when grep returns at least one result.
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
  desc = "Open quickfix window after grep with non-zero results",
  pattern = { "grep", "grepadd", "vimgrep", "vimgrepadd" },
  command = "cwindow",
})
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
  desc = "Open loclist window after lgrep with non-zero results",
  pattern = { "lgrep", "lgrepadd", "lvimgrep", "lvimgrepadd" },
  command = "lwindow",
})

-- Configure terminal mode.
vim.api.nvim_create_autocmd("TermOpen", {
  desc = "Disable mini.cursorword in terminal buffers",
  callback = function()
    -- This plugin can underline text being inserted in apps like Codex CLI.
    vim.b.minicursorword_disable = true
  end,
})
