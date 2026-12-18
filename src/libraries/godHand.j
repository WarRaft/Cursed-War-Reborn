constant integer godHand_SPELL_ID = 'A02X'
constant string godHand_EFFECT_PATH = "Abilities\\Spells\\NightElf\\FaerieDragonInvis\\FaerieDragon_Invis.mdl"

function godHand_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), godHand_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_HEALER_INITIATION_ID, true) > 2 and enemyLifeFilter() and IsUnitType(GetFilterUnit(), UNIT_TYPE_UNDEAD)
endfunction

function godHand_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHand_actions , function godHand_conditions)
endfunction

function godHand_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real coef = GetUnitState(caster, UNIT_STATE_MANA) / GetUnitState(caster, UNIT_STATE_MAX_MANA)

    local real damage = GetEventDamage() * coef

    call dealSpellDamage(caster , target , damage)
    call timedEffectTarget(godHand_EFFECT_PATH , target , "origin" , 1. , 1.)

endfunction
