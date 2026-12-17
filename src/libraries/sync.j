trigger SYNC_TRIGGER = CreateTrigger()
string array s__TempTrans

function PowI takes integer x, integer power returns integer
    local integer y = x

    if power == 0 then
        set x = 1
    elseif power > 1 then
        loop
            set power = power - 1
            exitwhen power == 0
            set x = x * y
        endloop
    endif

    return x
endfunction

function ToDec takes string n returns integer
    local integer temp = 0
    local integer sum = 0
    local integer i = 0
    local integer j = StringLength(n) - 1

    loop
        exitwhen i == StringLength(n)
        set temp = S2I(SubString(n, i, i + 1)) * PowI(2 , j)
        set sum = sum + temp
        set j = j - 1
        set i = i + 1
    endloop

    return sum
endfunction

function checkIsAllUsersPicked takes nothing returns nothing
    local integer i = 0
    local integer u

    loop
        exitwhen i == 6
        set u = sc__User_get(i)
        if s__User_isActive(u) and not s__User_isReady(u) then
            return
        endif
        set i = i + 1
    endloop

    call onPickTimerTimeout()
endfunction

function CreateRace takes integer n, player p returns nothing
    local integer u = sc__User_get(GetPlayerId(p))

    set s__User_prePickedRaceId[u] = s__RaceId[n]
    call checkIsAllUsersPicked()
    //call pickRace(GetPlayerId(p), RaceId[n])
endfunction

function CreateTalent takes integer n, player p returns nothing
    local integer u = sc__User_get(GetPlayerId(p))
    set s__User_prePickedTalentId[u] = s__TalentsId[n]
    //call pickTalent(GetPlayerId(p), TalentsId[n])
endfunction

function Trig_Sync_Actions takes nothing returns nothing
    local integer pid = GetPlayerId(GetTriggerPlayer())
    local unit target = GetTriggerUnit()
    local string num = ""
    local integer i = 0
    local string s = ""

    loop
        exitwhen i == 8
        if target == s__Bit[i] then
            set s__TempTrans[pid * 7 + i] = "1"
        endif
        set i = i + 1
    endloop

    if target == EndTrans then
        set i = 0
        loop
            exitwhen i == 8
            set num = num + s__TempTrans[pid * 7 + i]
            set s__TempTrans[pid * 7 + i] = "0"
            set i = i + 1
        endloop

        if REJIME == "capture" then
            call DisplayTextToPlayer(GetTriggerPlayer(), 0, 0, "|c0000FF00Режим: Захват центра|r")
            call DisplayTextToPlayer(GetTriggerPlayer(), 0, 0, "|c0000FF00В этом режиме вам придётся захватить и удерживать центр 6 минут.|r")
        endif

        call CreateRace(ToDec(num) , GetTriggerPlayer())
    endif

    if target == EndTransT then
        set i = 0
        loop
            exitwhen i == 8

            set s = s__TempTrans[pid * 7 + i]
            if s == "" or s == " " or s == null then
                set s = "0"
            endif

            set num = num + s
            set s__TempTrans[pid * 7 + i] = "0"

            set i = i + 1
        endloop

        call CreateTalent(ToDec(num) , GetTriggerPlayer())
    endif

endfunction

//===========================================================================
function sync__init takes nothing returns nothing
    local integer i = 0
    local integer j = 0
    loop
        exitwhen i == 2
        set j = 0
        loop
            exitwhen j == 8
            set s__TempTrans[i * 7 + j] = "0"
            set j = j + 1
        endloop
        set i = i + 1
    endloop
    set SYNC_TRIGGER = CreateTrigger()
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(0), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(1), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(2), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(3), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(4), true)
    call TriggerRegisterPlayerSelectionEventBJ(SYNC_TRIGGER, Player(5), true)
    call TriggerAddAction(SYNC_TRIGGER, function Trig_Sync_Actions)
endfunction

function Mod2 takes integer n returns integer
    local real num = I2R(n) / I2R(2)
    local integer i = 0

    loop
        exitwhen i > StringLength(R2S(num)) - 2
        if SubString(R2S(num), i, i + 2) == ".0" then
            return 0
        endif
        set i = i + 1
    endloop

    return 1
endfunction

function ToBin takes integer n returns string
    local integer bin = 0
    local integer i = 0
    local string s = ""
    local string ts = ""

    if n == 0 then
        return "0"
    endif

    loop
        exitwhen not ( n > 0 )
        set bin = Mod2(n)
        set n = n / 2
        set s = s + I2S(bin)
        set i = i + 1
    endloop

    // Переворот
    set i = StringLength(s)
    loop
        exitwhen StringLength(ts) == StringLength(s)
        set ts = ts + SubString(s, i - 1, i)
        set i = i - 1
    endloop

    return ts
endfunction

function SyncChoose takes integer n, unit target returns nothing
    local string bin = ToBin(n)
    local integer i = 0

    loop
        exitwhen StringLength(bin) == 8
        set bin = "0" + bin
    endloop

    set i = 0
    loop
        exitwhen i == 8
        if SubString(bin, i, i + 1) == "1" then
            call SelectUnit(s__Bit[i], true)
            call ClearSelection()
        endif
        set i = i + 1
    endloop
    call SelectUnit(target, true)
    call ClearSelection()
endfunction
