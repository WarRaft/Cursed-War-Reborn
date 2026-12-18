constant integer sleep_SPELL_ID = 'A041'
constant string sleep_SPELL_NAME = "sleep"
constant real sleep_TIME = 20.
constant real sleep_PERIODIC = 1.
constant real sleep_LIFE_BASE = 0.
constant real sleep_LIFE_PER_LEVEL = 5.
constant real sleep_MANA_BASE = 10.
constant real sleep_MANA_PER_LEVEL = 5.
constant string sleep_EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"

function sleep_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call setUnitHealth(s__Spell_caster[spell] , GetUnitState(s__Spell_caster[spell], UNIT_STATE_LIFE) + s__Spell_heal[spell])
    call addUnitMana(s__Spell_caster[spell] , s__Spell_mana[spell])
endfunction

function sleep_timed takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))
    local integer spell = s__periodicSpell_fromUnit(caster , sleep_SPELL_NAME)

    if spell != 0 then
        call PauseUnit(caster, false)
        call SetUnitAnimation(caster, "stand")
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function sleep_actions takes nothing returns nothing
    local integer spell = s__Spell_make()
    local timer t = CreateTimer()
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_eff[spell] = AddSpecialEffectTarget(sleep_EFFECT_PATH, s__Spell_caster[spell], "origin")
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], sleep_SPELL_ID)
    set s__Spell_mana[spell] = sleep_MANA_BASE + sleep_MANA_PER_LEVEL * s__Spell_level[spell]
    set s__Spell_heal[spell] = sleep_LIFE_BASE + sleep_LIFE_PER_LEVEL * s__Spell_level[spell]

    set s__Spell_time[spell] = sleep_TIME
    set s__Spell_periodic[spell] = sleep_PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "sleep_onLoop"
    call s__Spell_toUnit(spell, s__Spell_caster[spell] , sleep_SPELL_NAME)

    call PauseUnit(s__Spell_caster[spell], true)
    call SetUnitAnimation(s__Spell_caster[spell], "spell channel five")
    call s__periodicSpell_newWithStruct(spell)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), s__Spell_caster[spell])
    call TimerStart(t, sleep_TIME - 0.05, false, function sleep_timed)
endfunction

function sleep_onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , sleep_SPELL_NAME)

    if spell != 0 then
        call DestroyEffect(s__Spell_eff[spell])
        call s__Spell_deleteStructWithUnit(spell, caster , sleep_SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

    call PauseUnit(caster, false)
    call SetUnitAnimation(caster, "stand")

endfunction

function sleep_onDamageConditions takes nothing returns boolean
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , sleep_SPELL_NAME)
    return GetUnitAbilityLevel(GetTriggerUnit(), sleep_SPELL_ID) > 0 and spell != 0
endfunction

//===========================================================================
function sleep_conditions takes nothing returns boolean
    return GetSpellAbilityId() == sleep_SPELL_ID
endfunction

function sleep_onDeathConditions takes nothing returns boolean
    set lj_unit = GetTriggerUnit()
    return GetUnitTypeId(lj_unit) == 'H015'
endfunction

function sleep_init takes nothing returns nothing
    call addCastTrigger(function sleep_actions , function sleep_conditions)
    //call addCancelCastTrigger(function onCancel, function conditions)
    call addOnPhysicDamageTrigger(function sleep_onDamageActions , function sleep_onDamageConditions)
    //call addDeathTrigger(function onCancel, function onDeathConditions)
endfunction
