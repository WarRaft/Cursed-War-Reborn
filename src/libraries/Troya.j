constant integer Troya___SPELL_ID = 'A02G'
constant integer Troya___UNIT_COUNT = 3

function Troya___deathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer target = s__User_currentUnit[user]
    local integer raceObj = s__Race_get(s__User_raceId[user])
    local integer count = 0

    if isUnitElite(s__User_currentUnit[user]) or not s__User_canBuildUnits(user) then
        set target = s__Race_unitId[raceObj]
    endif

    loop
        exitwhen count >= Troya___UNIT_COUNT
        call CreateUnit(s__User_playerObj[user], target, GetUnitX(caster), GetUnitY(caster), GetUnitFacing(caster))
        set count = count + 1
    endloop

endfunction

function Troya___deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Troya___SPELL_ID) > 0
endfunction

function Troya___init takes nothing returns nothing
    call addDeathTrigger(function Troya___deathActions , function Troya___deathConditions)
endfunction
