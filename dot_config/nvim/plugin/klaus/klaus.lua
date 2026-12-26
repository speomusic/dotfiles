local function klaus(cmd)
    local targetRemote = vim.fn.resolve(vim.fn.getcwd(-1))
    local function isUsable(tab)
        local remoteArgs = {"git", "remote", "get-url", "origin"}
        local remote = vim.system(remoteArgs, { text = true }):wait()
        if remote.code ~= 0 then return false end
        local foundRemote = vim.fn.resolve(vim.trim(remote.stdout))
        return foundRemote == targetRemote
    end
    local tab = vim.iter(vim.api.nvim_list_tabpages()):find(isUsable)
    if not tab then error("Klaus: no tabpage set up.", 0) end
    local commitArgs = {"git", "commit", "--allow-empty", "-m", cmd.args}
    local commit = vim.system(commitArgs, { text = true }):wait()
    if commit.code ~= 0 then error("Klaus: " .. commit.stderr, 0) end
    local win = vin.api.nvim_tabpage_get_win(tab)
    local buf = vin.api.nvim_win_get_buf(win)
    local channel = vim.bo[buf].channel
    vim.api.nvim_chan_send(channel, "/klaus\r")
end

local function klausFetch(cmd)
    local fetchArgs = {stdpath("config") .. "/plugin/klaus/fetch"}
    local fetch = vim.system(fetchArgs, { text = true }):wait()
    if fetch.code ~= 0 then error("Klaus: " .. vim.trim(fetch.stdout), 0) end
    local files = fetch.stdout:split("\n", {trimempty=true})
    vim.fn.setqflist(vim.iter(files):map(function(f) return {filename = f} end))
    vim.cmd.cc(1)
end

local function klausApply(cmd)
    local applyArgs = {"git", "am", "--empty=keep", shellescape(expand("%:p"))}
    local apply = vim.system(applyArgs, { text = true }):wait()
    if apply.code ~= 0 then error("Klaus: " .. vim.trim(apply.stdout), 0) end
    vim.cmd([[
        try
            cnext
        catch
            silent cdo bd
        endtry
    ]])
end

vim.api.nvim_create_user_command('Klaus', klaus)
vim.api.nvim_create_user_command('KlausFetch', klausFetch)
vim.api.nvim_create_user_command('KlausApply', klausApply)
