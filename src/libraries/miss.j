constant integer miss___SPELL_ID = 'A03F'
constant integer miss___DEMON_ID = 'E005'
constant integer miss___SPELL_DEMON_ID = 'A023'
constant integer miss___BUFF_ID = 'A01X'
constant real miss___BUFF_PER_LEVEL = 0.04
constant real miss___BUFF_DEMON_BASE = 0.1
constant real miss___BUFF_DEMON_PER_LEVEL = 0.05
constant real miss___BASE_CHANCE = 0.1

function createMissTextTag takes unit whichUnit returns texttag
    return createTextTag("Промах!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 255 , 0 , 0 , 25 , 1.0)
endfunction

function miss___actions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    call CastAbilityTargetWidget(miss___BUFF_ID , u , u , GetUnitAbilityLevel(u, miss___SPELL_ID) , true)
endfunction

function miss___onDamageActions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    local real koks = miss___BASE_CHANCE + miss___BUFF_PER_LEVEL * GetUnitAbilityLevel(u, miss___SPELL_ID)
    local real buffmiss = koks * ( miss___BUFF_DEMON_BASE + miss___BUFF_DEMON_PER_LEVEL * GetUnitAbilityLevel(u, miss___SPELL_DEMON_ID) ) + koks
    if GetUnitTypeId(u) == miss___DEMON_ID then
        if Chance(buffmiss) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
            call createMissTextTag(u)
            call BlzSetEventDamage(0)
        endif
    elseif Chance(koks) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
        call createMissTextTag(u)
        call BlzSetEventDamage(0)
    endif
endfunction

function miss___onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), miss___SPELL_ID) > 0
endfunction

function miss___conditions takes nothing returns boolean
    return GetSpellAbilityId() == miss___SPELL_ID
endfunction

function miss___init takes nothing returns nothing
    call addCastTrigger(function miss___actions , function miss___conditions)
    call addOnPhysicDamageTrigger(function miss___onDamageActions , function miss___onDamageConditions)
endfunction
