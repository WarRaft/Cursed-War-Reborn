constant integer hordeUltimate__SPELL_ID = 'A00X'
constant integer hordeUltimate__SUMMON_ID = 'o005'
constant real hordeUltimate__RANGE = 350.
constant real hordeUltimate__TIME = 15.
constant integer hordeUltimate__COUNT = 12

function hordeUltimate__actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))

    local integer i = 0

    local real x = GetUnitX(GetTriggerUnit())
    local real y = GetUnitY(GetTriggerUnit())

    local real angle = 360 / hordeUltimate__COUNT

    set s__User_isUltimateUsed[user] = true
    call UnitRemoveAbility(GetTriggerUnit(), hordeUltimate__SPELL_ID)

    loop
        exitwhen i == hordeUltimate__COUNT
        call summonUnit(GetOwningPlayer(GetTriggerUnit()) , hordeUltimate__SUMMON_ID , polarX(x , hordeUltimate__RANGE , angle * i) , polarY(y , hordeUltimate__RANGE , angle * i) , angle , hordeUltimate__TIME)
        set i = i + 1
    endloop


endfunction

function hordeUltimate__conditions takes nothing returns boolean
    return GetSpellAbilityId() == hordeUltimate__SPELL_ID
endfunction

function hordeUltimate__init takes nothing returns nothing
    call addCastTrigger(function hordeUltimate__actions , function hordeUltimate__conditions)
endfunction
