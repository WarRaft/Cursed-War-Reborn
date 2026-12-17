constant integer Bloodlust__SPELL_ID = 'A01L'
constant real Bloodlust__BASE_HEAL_COEF = 0.15
constant real Bloodlust__HEAL_COEF_PER_SHOT = 0.02
constant real Bloodlust__MAX_HEAL_COEF = 0.5
constant string Bloodlust__HASH_ID = "Bloodlust | Spell"
constant string Bloodlust__EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function Bloodlust__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local integer spell = s__periodicSpell_fromUnit(caster , Bloodlust__HASH_ID)
    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_heal[spell] = Bloodlust__BASE_HEAL_COEF
        call s__Spell_toUnit(spell, caster , Bloodlust__HASH_ID)
    else
        if s__Spell_target[spell] == target then
            set s__Spell_heal[spell] = s__Spell_heal[spell] + Bloodlust__HEAL_COEF_PER_SHOT
        else
            set s__Spell_heal[spell] = Bloodlust__BASE_HEAL_COEF
        endif
    endif

    if s__Spell_heal[spell] > Bloodlust__MAX_HEAL_COEF then
        set s__Spell_heal[spell] = Bloodlust__MAX_HEAL_COEF
    endif

    call healUnit(caster , caster , GetEventDamage() * s__Spell_heal[spell] , false , false , true)
    call instantEffectTarget(Bloodlust__EFFECT_PATH , caster , "origin" , 1.)

endfunction

function Bloodlust__onDeath takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust__HASH_ID)

    call s__Spell_deleteStructWithUnit(spell, s__Spell_caster[spell] , Bloodlust__HASH_ID)
    call s__Spell_destroy(spell)
endfunction

//============================================
function Bloodlust__conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), Bloodlust__SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades___POWER_OF_THE_DAMNED_ID, true) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function Bloodlust__onDeathConditions takes nothing returns boolean
    return s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust__HASH_ID) > 0
endfunction

function Bloodlust__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bloodlust__actions , function Bloodlust__conditions)
    call addDeathTrigger(function Bloodlust__onDeath , function Bloodlust__onDeathConditions)
endfunction
