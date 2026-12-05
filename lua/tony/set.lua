vim.opt.guicursor=""
vim.opt.nu = true
vim.opt.relativenumber=true

vim.opt.autoread=true
vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained" }, {
  command = "if mode() != 'c' | checktime | endif",
  pattern = { "*" },
})

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = true
vim.opt.wrapmargin=0
vim.opt.textwidth=0
vim.opt.linebreak = true

vim.opt.swapfile=false
vim.opt.backup=false

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt. signcolumn= "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn ="+1"

vim.api.nvim_create_user_command("DiffDisk", function()
  local current_buf = vim.api.nvim_get_current_buf()
  local file_path = vim.api.nvim_buf_get_name(current_buf)
  local ft = vim.bo[current_buf].filetype

  -- Create a scratch buffer containing the new version from disk
  local disk_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[disk_buf].buftype = "nofile"
  vim.bo[disk_buf].bufhidden = "wipe"
  vim.bo[disk_buf].filetype = ft
  vim.api.nvim_buf_set_lines(disk_buf, 0, -1, false, vim.fn.readfile(file_path))

  -- Open side-by-side diff (Left: your current buffer, Right: Codex's version on disk)
  vim.cmd("vertical rightbelow sbuffer " .. disk_buf)
  vim.cmd("diffthis")
  vim.cmd("wincmd p")
  vim.cmd("diffthis")
end, {})
