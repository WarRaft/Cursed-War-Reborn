constant integer obsession__GRADE_LEVEL = 2
constant integer obsession__SPELL_ID = 'A04Y'
constant real obsession__BASE_CHANCE = .12
constant real obsession__COOLDOWN_TIME = 3.
constant string obsession__EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"

function obsession__conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real chance = obsession__BASE_CHANCE
    return GetUnitAbilityLevel(caster, obsession__SPELL_ID) > 0 and towerHasAbility(caster , obsession__GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit())) and not IsUnitAbilityOnCooldown(GetEventDamageSource() , obsession__SPELL_ID)
endfunction

function obsession__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function obsession_actions , function obsession__conditions)
endfunction

function obsession_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(obsession__EFFECT_PATH , target , "origin" , 1.)
    call StartUnitAbilityCooldown(caster , obsession__SPELL_ID , obsession__COOLDOWN_TIME)
    call SetUnitAbilityLevel(target, 'B00N', 0)

endfunction
