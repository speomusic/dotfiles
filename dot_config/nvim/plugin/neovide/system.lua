-- https://neovide.dev/faq.html#how-can-i-use-cmd-ccmd-v-to-copy-and-paste
if vim.fn.has("mac") == 1 then
  local function save() vim.cmd.write() end
  local function copy() vim.cmd([[normal! "+y]]) end
  local function paste() vim.api.nvim_paste(vim.fn.getreg("+"), true, -1) end

  vim.keymap.set({ "n", "i", "v" }, "<D-s>", save, { desc = "Save" })
  vim.keymap.set("v", "<D-c>", copy, { silent = true, desc = "Copy" })
  vim.keymap.set({ "n", "i", "v", "c", "t" }, "<D-v>", paste, { silent = true, desc = "Paste" })

  vim.api.nvim_create_autocmd("UIEnter", {
    callback = function()
      if not vim.g.neovide then return end
      vim.schedule(function()
        local tab = vim.api.nvim_get_current_tabpage()
        vim.cmd("tabnew | tabclose")
        -- tabclose may land on a different tab; go back to the original
        if vim.api.nvim_tabpage_is_valid(tab) then
          vim.api.nvim_set_current_tabpage(tab)
        end
      end)
    end,
  })
end
