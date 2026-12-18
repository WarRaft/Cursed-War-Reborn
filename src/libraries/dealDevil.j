constant integer dealDevil_GRADE_LEVEL = 2
constant integer dealDevil_SPELL_ID = 'A04R'
constant real dealDevil_BASE_CHANCE = .07
constant real dealDevil_CHANCE_PER_GOLD = 0.01
constant real dealDevil_REQUIRED_GOLD = 30
constant string dealDevil_EFFECT_PATH = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"

function dealDevil_conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real gold = getPlayerGold(getOwnerId(caster))
    local real chance = gold / dealDevil_REQUIRED_GOLD * dealDevil_CHANCE_PER_GOLD + dealDevil_BASE_CHANCE
    return GetUnitAbilityLevel(caster, dealDevil_SPELL_ID) > 0 and towerHasAbility(caster , dealDevil_GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit()))
endfunction

function dealDevil_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function dealDevil_actions , function dealDevil_conditions)
endfunction

function dealDevil_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(dealDevil_EFFECT_PATH , target , "origin" , 1.)

endfunction
