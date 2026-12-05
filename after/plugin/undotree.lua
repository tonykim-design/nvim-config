vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)


-- Automatically check for external file changes when focusing Neovim or moving the cursor
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  pattern = "*",
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Optional: notify you when an external tool modifies the file
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  pattern = "*",
  callback = function()
    vim.notify("File changed on disk. Buffer reloaded (press 'u' to undo).", vim.log.levels.WARN)
  end,
})
