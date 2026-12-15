-- Indentation
vim.opt.expandtab = true    -- Tab inserts spaces
vim.opt.shiftwidth = 4      -- width of one indent level
vim.opt.tabstop = 4         -- display width of a tab character
vim.opt.softtabstop = -1    -- follow shiftwidth

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true



-- Packages from default manager
vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' }
})
require("nvim-web-devicons").setup()

vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.nvim" },
})
require("mini.pairs").setup() -- autocompletes	
require("mini.comment").setup() -- gc in v mode, or gcc on line
require("mini.icons").setup()


-- Lazy package manager
require("config.lazy")

vim.g.python3_host_prog = vim.fn.expand("~/.virtualenvs/neovim/bin/python") -- For molten


-- Make molten display output in the normal way
vim.g.molten_virt_text_output = true
vim.g.molten_auto_open_output = false
vim.g.molten_virt_lines_off_by_1 = true

-- keymaps for jupyter notebooks
vim.keymap.set("n", "<localleader>mi", ":MoltenInit<CR>",
    { silent = true, desc = "Initialize the plugin" })
vim.keymap.set("n", "<localleader>e", ":MoltenEvaluateOperator<CR>",
    { silent = true, desc = "run operator selection" })
vim.keymap.set("n", "<localleader>rl", ":MoltenEvaluateLine<CR>",
    { silent = true, desc = "evaluate line" })
vim.keymap.set("n", "<localleader>rr", ":MoltenReevaluateCell<CR>",
    { silent = true, desc = "re-evaluate cell" })
vim.keymap.set("v", "<localleader>r", ":<C-u>MoltenEvaluateVisual<CR>gv",
    { silent = true, desc = "evaluate visual selection" })
-- Next one made by claude. \rc should run cell well, in general. Hopefully?
vim.keymap.set("n", "<localleader>rc", function()
  local open = [[^\s*```\s*{\?python]]
  local close = [[^\s*```\s*$]]
  local first = vim.fn.search(open, "bcnW")
  local prev_close = vim.fn.search(close, "bnW")
  local last = vim.fn.search(close, "cnW")

  if first == 0 or prev_close > first or last <= first + 1 then
    vim.notify("Not inside a Python cell")
    return
  end
  vim.fn.MoltenEvaluateRange(first + 1, last - 1)
end, { desc = "Run Python cell" })

-- Make new python cell
vim.keymap.set("n", "<localleader>nc", function()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  vim.api.nvim_buf_set_lines(0, row, row, false, { "```python", "", "```" })
  vim.api.nvim_win_set_cursor(0, { row + 2, 0 })
  vim.cmd("startinsert")
end, { desc = "New Python cell" })

-- Run all cells in ipynb
vim.keymap.set("n", "<localleader>ra", function()
  if #vim.fn.MoltenRunningKernels(true) == 0 then
    vim.notify("No kernel. Run :MoltenInit first", vim.log.levels.ERROR)
    return
  end

  local start
  for i, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
    if not start and line:match("^%s*```%s*{?python") then
      start = i
    elseif start and line:match("^%s*```%s*$") then
      if i > start + 1 then
        vim.fn.MoltenEvaluateRange(start + 1, i - 1)
      end
      start = nil
    end
  end
end, { desc = "Run all Python cells" })
