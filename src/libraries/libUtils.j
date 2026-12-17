function error takes string text returns nothing
    if LOG_LEVEL == "all" or LOG_LEVEL == "errors" then
        call BJDebugMsg("[ERROR] " + text)
    endif
endfunction

function logInfo takes string text returns nothing
    call BJDebugMsg(text)
endfunction
