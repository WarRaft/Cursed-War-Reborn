constant integer sleep__SPELL_ID = 'A041'
constant string sleep__SPELL_NAME = "sleep"
constant real sleep__TIME = 20.
constant real sleep__PERIODIC = 1.
constant real sleep__LIFE_BASE = 0.
constant real sleep__LIFE_PER_LEVEL = 5.
constant real sleep__MANA_BASE = 10.
constant real sleep__MANA_PER_LEVEL = 5.
constant string sleep__EFFECT_PATH = "Abilities\\Spells\\Human\\Brilliance\\Brilliance.mdl"

function sleep_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]

    call setUnitHealth(s__Spell_caster[spell] , GetUnitState(s__Spell_caster[spell], UNIT_STATE_LIFE) + s__Spell_heal[spell])
    call addUnitMana(s__Spell_caster[spell] , s__Spell_mana[spell])
endfunction

function sleep__timed takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))
    local integer spell = s__periodicSpell_fromUnit(caster , sleep__SPELL_NAME)

    if spell != 0 then
        call PauseUnit(caster, false)
        call SetUnitAnimation(caster, "stand")
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function sleep__actions takes nothing returns nothing
    local integer spell = s__Spell_make()
    local timer t = CreateTimer()
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_eff[spell] = AddSpecialEffectTarget(sleep__EFFECT_PATH, s__Spell_caster[spell], "origin")
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], sleep__SPELL_ID)
    set s__Spell_mana[spell] = sleep__MANA_BASE + sleep__MANA_PER_LEVEL * s__Spell_level[spell]
    set s__Spell_heal[spell] = sleep__LIFE_BASE + sleep__LIFE_PER_LEVEL * s__Spell_level[spell]

    set s__Spell_time[spell] = sleep__TIME
    set s__Spell_periodic[spell] = sleep__PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "sleep_onLoop"
    call s__Spell_toUnit(spell, s__Spell_caster[spell] , sleep__SPELL_NAME)

    call PauseUnit(s__Spell_caster[spell], true)
    call SetUnitAnimation(s__Spell_caster[spell], "spell channel five")
    call s__periodicSpell_newWithStruct(spell)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), s__Spell_caster[spell])
    call TimerStart(t, sleep__TIME - 0.05, false, function sleep__timed)
endfunction

function sleep__onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , sleep__SPELL_NAME)

    if spell != 0 then
        call DestroyEffect(s__Spell_eff[spell])
        call s__Spell_deleteStructWithUnit(spell, caster , sleep__SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

    call PauseUnit(caster, false)
    call SetUnitAnimation(caster, "stand")

endfunction

function sleep__onDamageConditions takes nothing returns boolean
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , sleep__SPELL_NAME)
    return GetUnitAbilityLevel(GetTriggerUnit(), sleep__SPELL_ID) > 0 and spell != 0
endfunction

//===========================================================================
function sleep__conditions takes nothing returns boolean
    return GetSpellAbilityId() == sleep__SPELL_ID
endfunction

function sleep__onDeathConditions takes nothing returns boolean
    set lj_unit = GetTriggerUnit()
    return GetUnitTypeId(lj_unit) == 'H015'
endfunction

function sleep__init takes nothing returns nothing
    call addCastTrigger(function sleep__actions , function sleep__conditions)
    //call addCancelCastTrigger(function onCancel, function conditions)
    call addOnPhysicDamageTrigger(function sleep__onDamageActions , function sleep__onDamageConditions)
    //call addDeathTrigger(function onCancel, function onDeathConditions)
endfunction
