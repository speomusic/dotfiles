function! FetchKlausCommits() abort
    let hooksDir = trim(system("git config get core.hooksPath"))
    if v:shell_error != 0 || empty(hooksDir)
        echo hooksDir
        return
    endif
    let output = system(shellescape(hooksDir .. "/klaus-fetch"))
    if v:shell_error != 0
        echo output
        return
    endif
    cexpr output
endfunction
