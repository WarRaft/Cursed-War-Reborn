timer SaveBlockTimer = CreateTimer()
dialog PreventSave___Dialog = DialogCreate()

function PreventSave___Exit takes nothing returns nothing
    call DialogDisplay(GetLocalPlayer(), PreventSave___Dialog, false)
endfunction

function PreventSave___StopSave takes nothing returns boolean
    local boolean GameAllowSave = false

    if not GameAllowSave then
        call DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "Крашай залупы, а не курсид вар, уродище тупорылое!)")
        call DialogDisplay(GetLocalPlayer(), PreventSave___Dialog, true)
    endif

    call TimerStart(SaveBlockTimer, 0.00, false, function PreventSave___Exit)

    return false
endfunction
