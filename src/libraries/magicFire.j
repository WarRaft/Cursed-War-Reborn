constant integer magicFire_SPELL_ID = 'A04E'
constant real magicFire_DAMAGE_BASE = 35.
constant real magicFire_CHANCE = .3
constant real magicFire_MANA_COEF = .5
constant string magicFire_LIGHTNING_PATH = "MBUR"
constant string magicFire_EFFECT_PATH = "Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl"

function magicFire_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if Chance(magicFire_CHANCE) then
        call timedLightningTarget(magicFire_LIGHTNING_PATH , true , caster , target , .25)
        call instantEffectTarget(magicFire_EFFECT_PATH , target , "origin" , 1.)

        if GetUnitState(target, UNIT_STATE_MANA) < magicFire_DAMAGE_BASE then
            call dealSpellDamage(caster , target , GetUnitState(target, UNIT_STATE_MANA))
            call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1 * magicFire_MANA_COEF)
        else
            call dealSpellDamage(caster , target , magicFire_DAMAGE_BASE)
            call addUnitMana(target , magicFire_DAMAGE_BASE * - 1 * magicFire_MANA_COEF)
        endif


    endif

endfunction

//============================================
function magicFire_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), magicFire_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_HELLDOG_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function magicFire_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function magicFire_actions , function magicFire_conditions)
endfunction
