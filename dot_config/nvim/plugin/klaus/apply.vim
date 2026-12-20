function! ApplyPatchFromCurrentFile() abort
    let output = system("git am --empty=keep " .. shellescape(expand("%:p")))
    if v:shell_error != 0
        echo output
        return
    endif
    try
        cnext
    catch
        silent cdo bd
    endtry
endfunction
