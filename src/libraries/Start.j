location array TOWER_POINT
unit array TOWER_UNIT

function Trig_start_Actions takes nothing returns nothing
    local integer i = 0
    set TOWER_POINT[1] = GetRectCenter(gg_rct_Tower1)
    set TOWER_POINT[2] = GetRectCenter(gg_rct_Tower2)
    set TOWER_POINT[3] = GetRectCenter(gg_rct_Tower3)
    set TOWER_POINT[4] = GetRectCenter(gg_rct_Tower4)
    set TOWER_POINT[5] = GetRectCenter(gg_rct_Tower5)
    set TOWER_POINT[6] = GetRectCenter(gg_rct_Tower6)
    set TOWER_POINT[7] = GetRectCenter(gg_rct_Tower7)
    set TOWER_POINT[8] = GetRectCenter(gg_rct_Tower8)

    loop
        exitwhen i > 11
        call CreateFogModifierRectBJ(true, Player(i), FOG_OF_WAR_VISIBLE, gg_rct_CenterVision)
        call SetPlayerHandicapXP(Player(i), 0)
        set i = i + 1
    endloop

    set i = 1
    loop
        exitwhen i > 8
        set TOWER_UNIT[i] = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'n005', GetLocationX(TOWER_POINT[i]), GetLocationY(TOWER_POINT[i]), 0)
        set i = i + 1
    endloop




endfunction

function Start___init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterTimerEvent(t, 0.1, false)
    call TriggerAddAction(t, function Trig_start_Actions)
endfunction
