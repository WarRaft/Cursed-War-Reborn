constant integer pillage_SPELL_ID = 'A035'
constant integer pillage_GOLD = 1
constant string pillage_EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function pillage_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), pillage_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_ORC_POWER_ID, true) > 2 and IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function pillage_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function pillage_actions , function pillage_conditions)
endfunction

function pillage_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if isPlayerHasGold(getOwnerId(target) , pillage_GOLD) then
        call AdjustPlayerStateBJ(- pillage_GOLD, GetOwningPlayer(target), PLAYER_STATE_RESOURCE_GOLD)
        call AdjustPlayerStateBJ(pillage_GOLD, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
        call instantEffectTarget(pillage_EFFECT_PATH , caster , "origin" , 1.)
        call createGoldTextTag(GetOwningPlayer(caster) , pillage_GOLD , GetUnitX(target) , GetUnitY(target))
    endif

endfunction
