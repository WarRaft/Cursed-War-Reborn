constant integer Troya_SPELL_ID = 'A02G'
constant integer Troya_UNIT_COUNT = 3

function Troya_deathActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local User user = User.get(getOwnerId(caster))
    local integer target = user.currentUnit
    local Race raceObj = Race.get(user.raceId)
    local integer count = 0

    if isUnitElite(user.currentUnit) or not user.canBuildUnits() then
        set target = raceObj.unitId
    endif

    loop
        exitwhen count >= Troya_UNIT_COUNT
        call CreateUnit(user.playerObj, target, GetUnitX(caster), GetUnitY(caster), GetUnitFacing(caster))
        set count = count + 1
    endloop

endfunction

function Troya_deathConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), Troya_SPELL_ID) > 0
endfunction

function Troya_init takes nothing returns nothing
    call addDeathTrigger(function Troya_deathActions , function Troya_deathConditions)
endfunction
