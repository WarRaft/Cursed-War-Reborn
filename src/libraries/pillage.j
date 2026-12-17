constant integer pillage___SPELL_ID = 'A035'
constant integer pillage___GOLD = 1
constant string pillage___EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function pillage___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), pillage___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___ORC_POWER_ID, true) > 2 and IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function pillage___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function pillage_actions , function pillage___conditions)
endfunction

function pillage_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if isPlayerHasGold(getOwnerId(target) , pillage___GOLD) then
        call AdjustPlayerStateBJ(- pillage___GOLD, GetOwningPlayer(target), PLAYER_STATE_RESOURCE_GOLD)
        call AdjustPlayerStateBJ(pillage___GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
        call instantEffectTarget(pillage___EFFECT_PATH , caster , "origin" , 1.)
        call createGoldTextTag(GetOwningPlayer(caster) , pillage___GOLD , GetUnitX(target) , GetUnitY(target))
    endif

endfunction
