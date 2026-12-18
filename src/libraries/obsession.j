constant integer obsession_GRADE_LEVEL = 2
constant integer obsession_SPELL_ID = 'A04Y'
constant real obsession_BASE_CHANCE = .12
constant real obsession_COOLDOWN_TIME = 3.
constant string obsession_EFFECT_PATH = "Abilities\\Spells\\Other\\Charm\\CharmTarget.mdl"

function obsession_conditions takes nothing returns boolean
    local unit caster = GetEventDamageSource()
    local real chance = obsession_BASE_CHANCE
    return GetUnitAbilityLevel(caster, obsession_SPELL_ID) > 0 and towerHasAbility(caster , obsession_GRADE_LEVEL) and not isUnitAlly(caster , GetTriggerUnit()) and Chance(chance) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_HERO) and not isUnitElite(GetUnitTypeId(GetTriggerUnit())) and not IsUnitAbilityOnCooldown(GetEventDamageSource() , obsession_SPELL_ID)
endfunction

function obsession_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function obsession_actions , function obsession_conditions)
endfunction

function obsession_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    call SetUnitOwner(target, GetOwningPlayer(caster), true)
    call instantEffectTarget(obsession_EFFECT_PATH , target , "origin" , 1.)
    call StartUnitAbilityCooldown(caster , obsession_SPELL_ID , obsession_COOLDOWN_TIME)
    call SetUnitAbilityLevel(target, 'B00N', 0)

endfunction
