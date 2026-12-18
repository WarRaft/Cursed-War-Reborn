constant integer Bloodlust_SPELL_ID = 'A01L'
constant real Bloodlust_BASE_HEAL_COEF = 0.15
constant real Bloodlust_HEAL_COEF_PER_SHOT = 0.02
constant real Bloodlust_MAX_HEAL_COEF = 0.5
constant string Bloodlust_HASH_ID = "Bloodlust | Spell"
constant string Bloodlust_EFFECT_PATH = "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl"

function Bloodlust_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()

    local Spell spell = periodicSpell.fromUnit(caster, Bloodlust_HASH_ID)
    if spell == 0 then
        set spell = Spell.make()
        set spell.caster = caster
        set spell.target = target
        set spell.heal = Bloodlust_BASE_HEAL_COEF
        call spell.toUnit(caster, Bloodlust_HASH_ID)
    else
        if spell.target == target then
            set spell.heal = spell.heal + Bloodlust_HEAL_COEF_PER_SHOT
        else
            set spell.heal = Bloodlust_BASE_HEAL_COEF
        endif
    endif

    if spell.heal > Bloodlust_MAX_HEAL_COEF then
        set spell.heal = Bloodlust_MAX_HEAL_COEF
    endif

    call healUnit(caster , caster , GetEventDamage() * spell.heal , false , false , true)
    call instantEffectTarget(Bloodlust_EFFECT_PATH , caster , "origin" , 1.)

endfunction

function Bloodlust_onDeath takes nothing returns nothing
    local Spell spell = periodicSpell.fromUnit(GetTriggerUnit(), Bloodlust_HASH_ID)

    call spell.deleteStructWithUnit(spell.caster, Bloodlust_HASH_ID)
    call spell.destroy()
endfunction

//============================================
function Bloodlust_conditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), Bloodlust_SPELL_ID) > 0 and GetPlayerTechCount(GetOwningPlayer(GetEventDamageSource()), libGrades_POWER_OF_THE_DAMNED_ID, true) > 0 and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function Bloodlust_onDeathConditions takes nothing returns boolean
    return periodicSpell.fromUnit(GetTriggerUnit(), Bloodlust_HASH_ID) > 0
endfunction

function Bloodlust_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function Bloodlust_actions , function Bloodlust_conditions)
    call addDeathTrigger(function Bloodlust_onDeath , function Bloodlust_onDeathConditions)
endfunction
