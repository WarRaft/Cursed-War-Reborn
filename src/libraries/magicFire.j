constant integer magicFire___SPELL_ID = 'A04E'
constant real magicFire___DAMAGE_BASE = 35.
constant real magicFire___CHANCE = .3
constant real magicFire___MANA_COEF = .5
constant string magicFire___LIGHTNING_PATH = "MBUR"
constant string magicFire___EFFECT_PATH = "Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl"

function magicFire___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    if Chance(magicFire___CHANCE) then
        call timedLightningTarget(magicFire___LIGHTNING_PATH , true , caster , target , .25)
        call instantEffectTarget(magicFire___EFFECT_PATH , target , "origin" , 1.)

        if GetUnitState(target, UNIT_STATE_MANA) < magicFire___DAMAGE_BASE then
            call dealSpellDamage(caster , target , GetUnitState(target, UNIT_STATE_MANA))
            call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1 * magicFire___MANA_COEF)
        else
            call dealSpellDamage(caster , target , magicFire___DAMAGE_BASE)
            call addUnitMana(target , magicFire___DAMAGE_BASE * - 1 * magicFire___MANA_COEF)
        endif


    endif

endfunction

//============================================
function magicFire___conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), magicFire___SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___HELLDOG_GRADE_ID, true) > 0 and not isUnitAlly(GetTriggerUnit() , GetEventDamageSource()) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function magicFire___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function magicFire___actions , function magicFire___conditions)
endfunction
