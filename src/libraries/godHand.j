constant integer godHand___SPELL_ID = 'A02X'
constant string godHand___EFFECT_PATH = "Abilities\\Spells\\NightElf\\FaerieDragonInvis\\FaerieDragon_Invis.mdl"

function godHand___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), godHand___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HEALER_INITIATION_ID, true) > 2 and enemyLifeFilter() and IsUnitType(GetFilterUnit(), UNIT_TYPE_UNDEAD)
endfunction

function godHand___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function godHand_actions , function godHand___conditions)
endfunction

function godHand_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real coef = GetUnitState(caster, UNIT_STATE_MANA) / GetUnitState(caster, UNIT_STATE_MAX_MANA)

    local real damage = GetEventDamage() * coef

    call dealSpellDamage(caster , target , damage)
    call timedEffectTarget(godHand___EFFECT_PATH , target , "origin" , 1. , 1.)

endfunction
