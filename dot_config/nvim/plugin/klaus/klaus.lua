local function getKlausTab()
    local toplevelArgs = {"git", "rev-parse", "--show-toplevel"}
    local bufferDir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
    local toplevelOpts = { text = true, cwd = bufferDir }
    local toplevel = vim.system(toplevelArgs, toplevelOpts):wait()
    if toplevel.code ~= 0 then error(vim.trim(toplevel.stderr), 0) end
    local targetRemote = vim.fn.resolve(vim.trim(toplevel.stdout))
    local function isUsable(tab)
        local remoteArgs = {"git", "remote", "get-url", "origin"}
        local tcwd = vim.fn.getcwd(-1, vim.api.nvim_tabpage_get_number(tab))
        local remote = vim.system(remoteArgs, { text = true, cwd = tcwd }):wait()
        if remote.code ~= 0 then return false end
        local foundRemote = vim.fn.resolve(vim.trim(remote.stdout))
        return foundRemote == targetRemote
    end
    local tab = vim.iter(vim.api.nvim_list_tabpages()):find(isUsable)
    if not tab then error("No tabpage set up.", 0) end
    return tab
end

local function klaus(cmd)
    local tab = getKlausTab()
    local win = vim.api.nvim_tabpage_get_win(tab)
    local buf = vim.api.nvim_win_get_buf(win)
    local channel = vim.bo[buf].channel
    if channel == 0 then error("Usable tab's active window not claude.", 0) end
    local commitArgs = {"git", "commit", "--allow-empty", "-m", cmd.args}
    local bufferDir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
    local commitOpts = { text = true, cwd = bufferDir }
    local commit = vim.system(commitArgs, commitOpts):wait()
    if commit.code ~= 0 then error(vim.trim(commit.stderr), 0) end
    vim.api.nvim_chan_send(channel, "/klaus\r")
end

local function klausFetch(cmd)
    local tab = getKlausTab()
    local tcwd = vim.fn.getcwd(-1, vim.api.nvim_tabpage_get_number(tab))
    local fetchArgs = {vim.fn.stdpath("config") .. "/plugin/klaus/fetch", tcwd}
    local bufferName = vim.api.nvim_buf_get_name(0)
    local bufferDir = vim.fs.dirname(bufferName)
    local fetchOpts = { text = true, cwd = bufferDir }
    local fetch = vim.system(fetchArgs, fetchOpts):wait()
    if fetch.code ~= 0 then
        print(vim.trim(fetch.stderr))
        return
    end
    local files = vim.split(fetch.stdout, "\n", {trimempty=true})
    local iter = vim.iter(files):map(function(f) return {filename = f} end)
    vim.fn.setqflist(iter:totable())
    if bufferName:match("/patch/%x+/%d+%-.*%.patch$") == nil then
        vim.cmd("normal! mQ")
    end
    vim.cmd("cc 1")
end

local function klausApply(cmd)
    local applyArgs = {"git", "am", "--empty=keep", vim.fn.expand("%:p")}
    local bufferDir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
    local applyOpts = { text = true, cwd = bufferDir }
    local apply = vim.system(applyArgs, applyOpts):wait()
    if apply.code ~= 0 then error(vim.trim(apply.stderr), 0) end
    vim.cmd([[
        try
            cnext
        catch
            normal! `Q
        endtry
    ]])
end

vim.api.nvim_create_user_command('Klaus', klaus, {nargs = "_"})
vim.api.nvim_create_user_command('KlausFetch', klausFetch)
vim.api.nvim_create_user_command('KlausApply', klausApply)
