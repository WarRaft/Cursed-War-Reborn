constant integer pillageTower_GRADE_LEVEL = 1
constant integer pillageTower_SPELL_ID = 'A04Q'
constant string pillageTower_EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function pillageTower_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), pillageTower_SPELL_ID) > 0 and towerHasAbility(GetEventDamageSource() , pillageTower_GRADE_LEVEL) and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function pillageTower_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function pillageTower_actions , function pillageTower_conditions)
endfunction

function pillageTower_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local integer gold = GetRandomInt(1, 3)

    if isPlayerHasGold(getOwnerId(target) , gold) then
        call AdjustPlayerStateBJ(- gold, GetOwningPlayer(target), PLAYER_STATE_RESOURCE_GOLD)
        call AdjustPlayerStateBJ(gold, GetOwningPlayer(caster), PLAYER_STATE_RESOURCE_GOLD)
        call instantEffectTarget(pillageTower_EFFECT_PATH , caster , "origin" , 1.)
        call createGoldTextTag(GetOwningPlayer(caster) , gold , GetUnitX(target) , GetUnitY(target))
    endif

endfunction
