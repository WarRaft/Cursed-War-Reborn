constant integer dealDevil__GRADE_LEVEL = 2
constant integer dealDevil__SPELL_ID = 'A04R'
constant real dealDevil__BASE_CHANCE = .07
constant real dealDevil__CHANCE_PER_GOLD = 0.01
constant real dealDevil__REQUIRED_GOLD = 30
constant string dealDevil__EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function dealDevil__conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real gold = getPlayerGold(getOwnerId(caster))
    local real chance = gold / dealDevil__REQUIRED_GOLD * dealDevil__CHANCE_PER_GOLD + dealDevil__BASE_CHANCE
    return GetUnitAbilityLevel(caster, dealDevil__SPELL_ID) > 0 and towerHasAbility(caster , dealDevil__GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit()))
endfunction

function dealDevil__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function dealDevil_actions , function dealDevil__conditions)
endfunction

function dealDevil_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(dealDevil__EFFECT_PATH , target , "origin" , 1.)

endfunction
