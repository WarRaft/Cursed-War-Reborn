real UI_PERIODIC_TIME = .1
boolean KeySpan

function libCustomUi__onPeriodicActions takes nothing returns nothing
    local integer el = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI" + "|" + I2S(i)), StringHash("customUIObj"))
        if s__uiElement_isPeriodic[el] then
            call sc__uiElement_onPeriodic(el, UI_PERIODIC_TIME)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomUi__makeSyncUnits takes nothing returns nothing
    local real x = 4948
    local real y = 2898
    local integer i = 0

    loop
        exitwhen i == 8
        set s__Bit[i] = CreateUnit(Player(13), 'hfoo', x, y, 0)
        set i = i + 1
    endloop
    set EndTrans = CreateUnit(Player(13), 'hfoo', x, y, 0)
    set EndTransT = CreateUnit(Player(13), 'hfoo', x, y, 0)
endfunction

function libCustomUi__onInitUI takes nothing returns nothing
    local integer el = 0
    local integer i = 0

    call LoadTOCFile("uitoc.toc")
    call libCustomUi__makeSyncUnits()

    loop
        exitwhen i >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI" + "|" + I2S(i)), StringHash("customUIObj"))
        call sc__uiElement_onUIInit(el)
        set i = i + 1
    endloop
endfunction

function libCustomUi__mouseActions takes nothing returns nothing
    //.36 
    local integer el = 0
    local integer pid = 0
    local integer eid = 0

    loop
        exitwhen eid >= CUSTOM_UI_ELEMENTS_COUNT
        set el = LoadInteger(hash, StringHash("customUI|" + I2S(eid)), StringHash("customUIObj"))
        set pid = 0
        loop
            exitwhen pid == 6
            if GetLocalPlayer() == Player(pid) then
                if sc__uiElement_isHovered(el) then
                    set lj_int3 = pid
                    set s__uiElement_isPreviousHovered[el] = true
                    call sc__uiElement_onHover(el)

                    if IsKeyPressed(0x01) and KeySpan then
                        set lj_int3 = pid
                        call sc__uiElement_onClick(el)
                        set KeySpan = false
                    endif

                elseif s__uiElement_isPreviousHovered[el] then
                    set s__uiElement_isPreviousHovered[el] = false
                    call sc__uiElement_onUnhover(el)
                endif
            endif
            set pid = pid + 1
        endloop

        set eid = eid + 1
    endloop

    set pid = 0
    loop
        exitwhen pid == 6
        if GetLocalPlayer() == Player(pid) then
            if IsKeyPressed(0x01) then
                set KeySpan = false
            else
                set KeySpan = true
            endif
        endif
        set pid = pid + 1
    endloop

endfunction

function libCustomUi__init takes nothing returns nothing
    call addPeriodicTrigger(function libCustomUi__onPeriodicActions , null , UI_PERIODIC_TIME)
    call addTimeTrigger(function libCustomUi__onInitUI , null , 0.1)
    call addPeriodicTrigger(function libCustomUi__mouseActions , null , .065)
endfunction
