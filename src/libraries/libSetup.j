constant integer TOWERS_LIMIT = 4

function libSetup__actions takes nothing returns nothing

    local integer i = 0
    loop
        exitwhen i > 11
        call CreateFogModifierRectBJ(true, Player(i), FOG_OF_WAR_VISIBLE, gg_rct_CenterVision)
        call SetPlayerAbilityAvailable(Player(i), 'A014', false) // Угловая база КЗ
        call SetPlayerAbilityAvailable(Player(i), 'A01B', false) // Голодомор КЗ
        set i = i + 1
    endloop
    set i = 0

    loop
        exitwhen i > 5
        if GetPlayerSlotState(Player(i)) == PLAYER_SLOT_STATE_EMPTY then
            call CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), 'n00Q', GetPlayerStartLocationX(Player(i)), GetPlayerStartLocationY(Player(i)), 270.)
        endif
        call s__User_make(i)

        if GetPlayerName(Player(i)) == "Tarkow" then
            call CustomDefeatBJ(Player(i), "Вы изгнаны из игры!")
        endif

        call SetPlayerTechMaxAllowed(Player(i), 'n00F', TOWERS_LIMIT - 2) // Даларанская Башня
        call SetPlayerTechMaxAllowed(Player(i), 'e000', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h011', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h00P', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h004', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'h009', TOWERS_LIMIT)
        call SetPlayerTechMaxAllowed(Player(i), 'n010', TOWERS_LIMIT + 2) // Башня Ростовщиков

        set i = i + 1
    endloop

endfunction

//===========================================================================
function libSetup__init takes nothing returns nothing

    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.01, false)
    call TriggerAddAction(t, function libSetup__actions)

endfunction
