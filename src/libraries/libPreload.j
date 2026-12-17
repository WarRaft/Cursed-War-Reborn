function libPreload__preload takes integer start, integer stop returns nothing
    local integer i = start

    loop
        exitwhen i > stop
        set bj_lastCreatedUnit = CreateUnit(Player(11), i, 0, 0, 0)
        call RemoveUnit(bj_lastCreatedUnit)
        set i = i + 1
    endloop
endfunction

function libPreload__init takes nothing returns nothing

    call libPreload__preload('h000' , 'h00Z')
    call libPreload__preload('H000' , 'H00Z')
    call libPreload__preload('o000' , 'o00Z')
    call libPreload__preload('O000' , 'O00Z')

    call libPreload__preload('u000' , 'u00Z')
    call libPreload__preload('U000' , 'U00Z')
    call libPreload__preload('e000' , 'e00Z')
    call libPreload__preload('E000' , 'E00Z')

endfunction
