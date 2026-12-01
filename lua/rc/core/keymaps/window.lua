vim.keymap.set("n", "<leader>so", "<cmd>only<CR>", { desc = "Close all other windows" })
vim.keymap.set("n", "<leader>sq", "<cmd>close<CR>", { desc = "Close current window" })

vim.keymap.set("n", "<leader>sh", "<cmd>leftabove vsplit<CR>", { desc = "Split window left" })
vim.keymap.set("n", "<leader>sj", "<cmd>rightbelow split<CR>", { desc = "Split window below" })
vim.keymap.set("n", "<leader>sk", "<cmd>leftabove split<CR>", { desc = "Split window above" })
vim.keymap.set("n", "<leader>sl", "<cmd>rightbelow vsplit<CR>", { desc = "Split window right" })

vim.keymap.set("n", "<leader>sp", "<C-w>l", { desc = "Move to previous window" })
vim.keymap.set("n", "<leader>h", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<leader>j", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<leader>k", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<leader>l", "<C-w>l", { desc = "Move to right window" })

local function has_neighbor(direction)
  local curr_winnr = vim.fn.winnr()
  local dest_winnr = vim.fn.winnr(direction)
  if curr_winnr == dest_winnr then
    return false
  end

  local dest_winid = vim.api.nvim_tabpage_list_wins(0)[dest_winnr]
  return dest_winid ~= nil and vim.api.nvim_win_get_config(dest_winid).relative == ""
end

local DIR_MAP = {
  h = { cmd = "vertical resize", trailing = "l", leading = "h", sign = -1 },
  l = { cmd = "vertical resize", trailing = "l", leading = "h", sign = 1 },
  j = { cmd = "resize", trailing = "j", leading = "k", sign = 1 },
  k = { cmd = "resize", trailing = "j", leading = "k", sign = -1 },
}

local function smart_resize(direction, amount)
  local config = DIR_MAP[direction]
  if not config then
    error("Invalid direction: " .. direction)
  end

  local has_trailing = has_neighbor(config.trailing)
  if not has_trailing and not has_neighbor(config.leading) then
    return
  end

  local delta = amount * config.sign * (has_trailing and 1 or -1)
  vim.cmd(("%s %+d"):format(config.cmd, delta))
end

vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Equalize window sizes" })
vim.keymap.set("n", "<Left>", function() smart_resize("h", 5) end, { desc = "Move pane border left" })
vim.keymap.set("n", "<Down>", function() smart_resize("j", 2) end, { desc = "Move pane border down" })
vim.keymap.set("n", "<Up>", function() smart_resize("k", 2) end, { desc = "Move pane border up" })
vim.keymap.set("n", "<Right>", function() smart_resize("l", 5) end, { desc = "Move pane border right" })
