function! FetchKlausCommits() abort
    let hooksDir = system("git config get core.hooksPath")
    let output = system(hooksDir .. "/klaus-fetch")
    if v:shell_error != 0
        echo output
        return
    endif
    cexpr output
endfunction
