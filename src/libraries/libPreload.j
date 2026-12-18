function libPreload_preload takes integer start, integer stop returns nothing
    local integer i = start

    loop
        exitwhen i > stop
        set bj_lastCreatedUnit = CreateUnit(Player(11), i, 0, 0, 0)
        call RemoveUnit(bj_lastCreatedUnit)
        set i = i + 1
    endloop
endfunction

function libPreload_init takes nothing returns nothing

    call libPreload_preload('h000' , 'h00Z')
    call libPreload_preload('H000' , 'H00Z')
    call libPreload_preload('o000' , 'o00Z')
    call libPreload_preload('O000' , 'O00Z')

    call libPreload_preload('u000' , 'u00Z')
    call libPreload_preload('U000' , 'U00Z')
    call libPreload_preload('e000' , 'e00Z')
    call libPreload_preload('E000' , 'E00Z')

endfunction
