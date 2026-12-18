constant integer Bloodlust_SPELL_ID = 'A01L'
constant real Bloodlust_BASE_HEAL_COEF = 0.15
constant real Bloodlust_HEAL_COEF_PER_SHOT = 0.02
constant real Bloodlust_MAX_HEAL_COEF = 0.5
constant string Bloodlust_HASH_ID = "Bloodlust | Spell"
constant string Bloodlust_EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function Bloodlust_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local integer spell = s__periodicSpell_fromUnit(caster , Bloodlust_HASH_ID)
    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_heal[spell] = Bloodlust_BASE_HEAL_COEF
        call s__Spell_toUnit(spell, caster , Bloodlust_HASH_ID)
    else
        if s__Spell_target[spell] == target then
            set s__Spell_heal[spell] = s__Spell_heal[spell] + Bloodlust_HEAL_COEF_PER_SHOT
        else
            set s__Spell_heal[spell] = Bloodlust_BASE_HEAL_COEF
        endif
    endif

    if s__Spell_heal[spell] > Bloodlust_MAX_HEAL_COEF then
        set s__Spell_heal[spell] = Bloodlust_MAX_HEAL_COEF
    endif

    call healUnit(caster , caster , GetEventDamage() * s__Spell_heal[spell] , false , false , true)
    call instantEffectTarget(Bloodlust_EFFECT_PATH , caster , "origin" , 1.)

endfunction

function Bloodlust_onDeath takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust_HASH_ID)

    call s__Spell_deleteStructWithUnit(spell, s__Spell_caster[spell] , Bloodlust_HASH_ID)
    call s__Spell_destroy(spell)
endfunction

//============================================
function Bloodlust_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), Bloodlust_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_POWER_OF_THE_DAMNED_ID, true) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function Bloodlust_onDeathConditions takes nothing returns boolean
    return s__periodicSpell_fromUnit(GetTriggerUnit() , Bloodlust_HASH_ID) > 0
endfunction

function Bloodlust_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bloodlust_actions , function Bloodlust_conditions)
    call addDeathTrigger(function Bloodlust_onDeath , function Bloodlust_onDeathConditions)
endfunction
