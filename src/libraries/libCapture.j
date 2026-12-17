integer libCapture__size = 0
integer libCapture__timedCapturePS = 0
constant string libCapture__EFFECT_PATH = "Abilities\\Weapons\\Mortar\\MortarMissile.mdl"
constant real CENTER_CAPTURE_TIME = 180.
constant real CENTER_CAPTURE_RJ_TIME = 360.
constant real CENTER_CAPTURE_DAMAGE = 0.4
constant real CENTER_CAPTURE_DAMAGE_RANGE = 900.
integer array s__libCapture__registeredBuilds
boolean array s__libCapture__isBuildingTimed

function saveUnitToUnit takes unit caster, string id, unit target returns nothing
    call SaveUnitHandle(hash, GetHandleId(caster), StringHash(id), target)
endfunction

function loadUnitFromUnit takes unit caster, string id returns unit
    return LoadUnitHandle(hash, GetHandleId(caster), StringHash(id))
endfunction

function regCapturableBuilding takes integer unitId, boolean isTimed returns nothing
    set s__libCapture__registeredBuilds[libCapture__size] = unitId
    set s__libCapture__isBuildingTimed[libCapture__size] = isTimed
    set libCapture__size = libCapture__size + 1
endfunction

function libCapture__regBuildings takes nothing returns nothing
    call regCapturableBuilding('n000' , false) // Рудник 1/5
    call regCapturableBuilding('n001' , false) // Рудник 2/5
    call regCapturableBuilding('n002' , false) // Рудник 3/5
    call regCapturableBuilding('n003' , false) // Рудник 4/5
    call regCapturableBuilding('n004' , false) // Рудник 5/5
    call regCapturableBuilding('n006' , true) // Общий рудник
    call regCapturableBuilding('n007' , true) // Чистилище
    call regCapturableBuilding('n00C' , true) // Фонтанчик
    call regCapturableBuilding('n00Q' , false) // Призывной пункт (нет игрока)
    call regCapturableBuilding(christmasTreeId , true) // Новогодняя елка 
endfunction

function libCapture__win takes nothing returns nothing
    if IsPlayerAlly(GetEnumPlayer(), GetOwningPlayer(s__Spell_target[s__periodicSpell_spellStruct[libCapture__timedCapturePS]])) then
        call CustomVictoryBJ(GetEnumPlayer(), true, true)
    else
        call CustomDefeatBJ(GetEnumPlayer(), "Вы проиграли!")
    endif
endfunction

function libCapture_onCaptureEnd takes nothing returns nothing
    local unit dummy = s__Spell_target[s__periodicSpell_spellStruct[libCapture__timedCapturePS]]
    local boolexpr filter = null
    local integer l__lj_int

    if REJIME != "capture" then
        set lj_unit = dummy
        set filter = Filter(function allyAliveFilter)

        call healUnit(null , dummy , 1. , true , false , false)
        call dealSpellDamageAround(dummy , CENTER_CAPTURE_DAMAGE , true , libCapture__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , CENTER_CAPTURE_DAMAGE_RANGE , filter)
        call SetUnitOwner(dummy, Player(PLAYER_NEUTRAL_AGGRESSIVE), true)

        call DestroyBoolExpr(filter)
        set l__lj_int = 0
        loop
            exitwhen l__lj_int > 4
            call KillUnit(loadUnitFromUnit(dummy , "DalaranTower" + I2S(l__lj_int)))
            set l__lj_int = l__lj_int + 1
        endloop
    else
        call ForForce(bj_FORCE_ALL_PLAYERS, function libCapture__win)
    endif

    set libCapture__timedCapturePS = 0
endfunction

function libCapture_onCaptureLoop takes nothing returns nothing
    if REJIME != "capture" then
        call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], 0, 1), 0.030)
    else
        call SetTextTagText(s__Spell_tt[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], R2SW(s__Spell_time[s__periodicSpell_spellStruct[libCapture__timedCapturePS]], 0, 1) + " до победы!", 0.030)
    endif
endfunction

function libCapture__makeCaptureTimed takes unit target returns nothing
    local integer spell = 0
    local real time = CENTER_CAPTURE_TIME
    local location loc
    if REJIME == "capture" then
        set time = CENTER_CAPTURE_RJ_TIME
    endif

    if libCapture__timedCapturePS == 0 then
        if REJIME == "capture" then
            call DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "|c0000FF00Центр был захвачен!|r")
            set loc = GetRectCenter(gg_rct_Center)
            call PingMinimapLocForForceEx(bj_FORCE_ALL_PLAYERS, loc, 2.00, bj_MINIMAPPINGSTYLE_ATTACK, 100, 0.00, 0.00)
            call RemoveLocation(loc)
        endif
        set spell = s__Spell_make()
        set s__Spell_name[spell] = "TimedCapture"
        set s__Spell_tt[spell] = createCaptureTextTag(GetOwningPlayer(target) , time , GetUnitX(target) , GetUnitY(target))
        set s__Spell_target[spell] = target
        set s__Spell_time[spell] = time
        set s__Spell_periodic[spell] = 0.1
        set s__Spell_isExpired[spell] = true
        set s__Spell_onLoopMethod[spell] = "libCapture_onCaptureLoop"
        set s__Spell_onEndMethod[spell] = "libCapture_onCaptureEnd"

        set libCapture__timedCapturePS = s__periodicSpell_newWithStruct(spell)
    else
        call s__periodicSpell_reload(libCapture__timedCapturePS, time , 0.1 , true)
    endif

    set spell = 0
endfunction

function libCapture__isBuildingCaptureTimed takes unit target returns boolean
    local integer unitId = GetUnitTypeId(target)
    local integer index = 0

    loop
        exitwhen s__libCapture__registeredBuilds[index] == 0
        if unitId == s__libCapture__registeredBuilds[index] then
            if s__libCapture__isBuildingTimed[index] then
                return true
            else
                return false
            endif
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libCapture__onBuildingDestroyed takes nothing returns nothing
    local unit dummy = GetTriggerUnit()
    local integer unitId = GetUnitTypeId(dummy)
    local integer user = sc__User_get(getOwnerId(GetEventDamageSource()))
    local real x = 0
    local real y = 0

    local boolean isTargetAlly = isUnitAlly(dummy , GetEventDamageSource())

    call BlzSetEventDamage(0.)
    call healUnit(null , dummy , 1. , true , false , false)
    call SetUnitOwner(dummy, s__User_playerObj[user], true)
    call setTimedInvul(dummy , 3.)
    call createTextTag(GetPlayerName(s__User_playerObj[user]) , 0.023 , GetUnitX(dummy) , GetUnitY(dummy) , 0 , 150 , 255 , 150 , 255 , 3.0)

    if unitId == 'n00Q' and s__User_canSpawnUnits[user] then
        call startSpawn(dummy , dummy)
    endif

    if not isTargetAlly and libCapture__isBuildingCaptureTimed(dummy) then
        call libCapture__makeCaptureTimed(dummy)
    endif

    set lj_int = 0
    loop
        exitwhen lj_int > 4
        call KillUnit(loadUnitFromUnit(dummy , "DalaranTower" + I2S(lj_int)))
        set lj_int = lj_int + 1
    endloop

    if s__User_hasDalaranTowers(user) then
        set lj_int = 0
        loop
            exitwhen lj_int >= 4
            set x = polarX(GetUnitX(dummy) , 450. , 45. * ( lj_int + 1 ) + lj_int * 45.)
            set y = polarY(GetUnitY(dummy) , 450. , 45. * ( lj_int + 1 ) + lj_int * 45.)
            set lj_unit = summonUnit(s__User_playerObj[user] , 'n00G' , x , y , 270. , 999999999.)
            call saveUnitToUnit(dummy , "DalaranTower" + I2S(lj_int) , lj_unit)
            set lj_int = lj_int + 1
        endloop
    endif

endfunction

function libCapture__onDeath takes nothing returns nothing
    local integer unitId = GetUnitTypeId(GetTriggerUnit())
    local real posX = GetUnitX(GetTriggerUnit())
    local real posY = GetUnitY(GetTriggerUnit())

    set lj_int = 0
    loop
        exitwhen lj_int > 4
        call KillUnit(loadUnitFromUnit(GetTriggerUnit() , "DalaranTower" + I2S(lj_int)))
        set lj_int = lj_int + 1
    endloop

    call RemoveUnit(GetTriggerUnit())
    call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), unitId, posX, posY, 270.)

    if libCapture__timedCapturePS != 0 then
        call s__periodicSpell_destroy(libCapture__timedCapturePS)
        set libCapture__timedCapturePS = 0
    endif
endfunction

function libCapture__checkBuilding takes nothing returns boolean
    local integer unitId = GetUnitTypeId(GetTriggerUnit())
    local integer index = 0

    if not isDamageCritical(GetTriggerUnit() , GetEventDamage()) then
        return false
    endif

    loop
        exitwhen s__libCapture__registeredBuilds[index] == 0
        if unitId == s__libCapture__registeredBuilds[index] then
            return true
        endif
        set index = index + 1
    endloop

    return false
endfunction

function libCapture__init takes nothing returns nothing
    call libCapture__regBuildings()
    call addOnAnyDamageTrigger(function libCapture__onBuildingDestroyed , function libCapture__checkBuilding)
    call addDeathTrigger(function libCapture__onDeath , function libCapture__checkBuilding)
endfunction
