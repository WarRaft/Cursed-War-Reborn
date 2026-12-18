timer SaveBlockTimer = CreateTimer()
dialog PreventSave_Dialog = DialogCreate()

function PreventSave_Exit takes nothing returns nothing
    call DialogDisplay(GetLocalPlayer(), PreventSave_Dialog, false)
endfunction

function PreventSave_StopSave takes nothing returns boolean
    local boolean GameAllowSave = false

    if not GameAllowSave then
        call DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Крашай залупы, а не курсид вар, уродище тупорылое!)")
        call DialogDisplay(GetLocalPlayer(), PreventSave_Dialog, true)
    endif

    call TimerStart(SaveBlockTimer, 0.00, false, function PreventSave_Exit)

    return false
endfunction
