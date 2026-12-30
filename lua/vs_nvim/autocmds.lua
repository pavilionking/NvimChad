local myAutoGroup = vim.api.nvim_create_augroup("myAutoGroup", {
  clear = true,
})

local autocmd = vim.api.nvim_create_autocmd

-- nvim-tree 自动关闭
-- autocmd("BufEnter", {
--   nested = true,
--   group = myAutoGroup,
--   callback = function()
--     if #vim.api.nvim_list_wins() == 1 and vim.api.nvim_buf_get_name(0):match("NvimTree_") ~= nil then
--       vim.cmd("quit")
--     end
--   end,
-- })

-- 自动切换输入法，需要安装 im-select
-- 用绝对路径，避免 VS Code 启动时 PATH 缺失导致找不到 im-select（E475）
local imSelect = "/usr/local/bin/im-select"
local defaultIM = "com.apple.keylayout.ABC"
local currentIM = defaultIM
-- local currentIM = "com.aodaren.inputmethod.Qingg"

autocmd("InsertLeave", {
  group = myAutoGroup,
  callback = function()
    currentIM = vim.fn.system({ imSelect })
    vim.fn.system({ imSelect, defaultIM })
  end,
})

autocmd("InsertEnter", {
  group = myAutoGroup,
  callback = function()
    vim.fn.system({ imSelect, currentIM })
  end,
})
