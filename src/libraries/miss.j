constant integer miss_SPELL_ID = 'A03F'
constant integer miss_DEMON_ID = 'E005'
constant integer miss_SPELL_DEMON_ID = 'A023'
constant integer miss_BUFF_ID = 'A01X'
constant real miss_BUFF_PER_LEVEL = 0.04
constant real miss_BUFF_DEMON_BASE = 0.1
constant real miss_BUFF_DEMON_PER_LEVEL = 0.05
constant real miss_BASE_CHANCE = 0.1

function createMissTextTag takes unit whichUnit returns texttag
    return createTextTag("Промах!" , 0.02 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 75 , 255 , 0 , 0 , 25 , 1.0)
endfunction

function miss_actions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    call CastAbilityTargetWidget(miss_BUFF_ID , u , u , GetUnitAbilityLevel(u, miss_SPELL_ID) , true)
endfunction

function miss_onDamageActions takes nothing returns nothing
    local unit u = GetTriggerUnit()
    local real koks = miss_BASE_CHANCE + miss_BUFF_PER_LEVEL * GetUnitAbilityLevel(u, miss_SPELL_ID)
    local real buffmiss = koks * ( miss_BUFF_DEMON_BASE + miss_BUFF_DEMON_PER_LEVEL * GetUnitAbilityLevel(u, miss_SPELL_DEMON_ID) ) + koks
    if GetUnitTypeId(u) == miss_DEMON_ID then
        if Chance(buffmiss) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
            call createMissTextTag(u)
            call BlzSetEventDamage(0)
        endif
    elseif Chance(koks) or UnitHasBuffBJ(u, 'B002') and IsUnitEnemy(u, GetOwningPlayer(GetEventDamageSource())) then
        call createMissTextTag(u)
        call BlzSetEventDamage(0)
    endif
endfunction

function miss_onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetTriggerUnit(), miss_SPELL_ID) > 0
endfunction

function miss_conditions takes nothing returns boolean
    return GetSpellAbilityId() == miss_SPELL_ID
endfunction

function miss_init takes nothing returns nothing
    call addCastTrigger(function miss_actions , function miss_conditions)
    call addOnPhysicDamageTrigger(function miss_onDamageActions , function miss_onDamageConditions)
endfunction
