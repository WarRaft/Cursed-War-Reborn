constant integer hordeUltimate_SPELL_ID = 'A00X'
constant integer hordeUltimate_SUMMON_ID = 'o005'
constant real hordeUltimate_RANGE = 350.
constant real hordeUltimate_TIME = 15.
constant integer hordeUltimate_COUNT = 12

function hordeUltimate_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    local integer i = 0

    local real x = GetUnitX(GetTriggerUnit())
    local real y = GetUnitY(GetTriggerUnit())

    local real angle = 360 / hordeUltimate_COUNT

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), hordeUltimate_SPELL_ID)

    loop
        exitwhen i == hordeUltimate_COUNT
        call summonUnit(GetOwningPlayer(GetTriggerUnit()) , hordeUltimate_SUMMON_ID , polarX(x , hordeUltimate_RANGE , angle * i) , polarY(y , hordeUltimate_RANGE , angle * i) , angle , hordeUltimate_TIME)
        set i = i + 1
    endloop


endfunction

function hordeUltimate_conditions takes nothing returns boolean
    return GetSpellAbilityId() == hordeUltimate_SPELL_ID
endfunction

function hordeUltimate_init takes nothing returns nothing
    call addCastTrigger(function hordeUltimate_actions , function hordeUltimate_conditions)
endfunction
