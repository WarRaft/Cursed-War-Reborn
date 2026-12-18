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
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct

    call setUnitHealth(spell.caster , GetUnitState(spell.caster, UNIT_STATE_LIFE) + spell.heal)
    call addUnitMana(spell.caster , spell.mana)
endfunction

function sleep_timed takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("Megumin"))
    local Spell spell = periodicSpell.fromUnit(caster, sleep_SPELL_NAME)

    if spell != 0 then
        call PauseUnit(caster, false)
        call SetUnitAnimation(caster, "stand")
    endif

    call FlushChildHashtable(hash, GetHandleId(t))
    call PauseTimer(t)
    call DestroyTimer(t)
endfunction

function sleep_actions takes nothing returns nothing
    local Spell spell = Spell.make()
    local timer t = CreateTimer()
    set spell.caster = GetTriggerUnit()
    set spell.eff = AddSpecialEffectTarget(sleep_EFFECT_PATH, spell.caster, "origin")
    set spell.level = GetUnitAbilityLevel(spell.caster, sleep_SPELL_ID)
    set spell.mana = sleep_MANA_BASE + sleep_MANA_PER_LEVEL * spell.level
    set spell.heal = sleep_LIFE_BASE + sleep_LIFE_PER_LEVEL * spell.level

    set spell.time = sleep_TIME
    set spell.periodic = sleep_PERIODIC
    set spell.isExpired = true
    set spell.onLoopMethod = "sleep_onLoop"
    call spell.toUnit(spell.caster, sleep_SPELL_NAME)

    call PauseUnit(spell.caster, true)
    call SetUnitAnimation(spell.caster, "spell channel five")
    call periodicSpell.newWithStruct(spell)
    call SaveUnitHandle(hash, GetHandleId(t), StringHash("Megumin"), spell.caster)
    call TimerStart(t, sleep_TIME - 0.05, false, function sleep_timed)
endfunction

function sleep_onDamageActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local Spell spell = periodicSpell.fromUnit(caster, sleep_SPELL_NAME)

    if spell != 0 then
        call DestroyEffect(spell.eff)
        call spell.deleteStructWithUnit(caster, sleep_SPELL_NAME)
        call spell.destroy()
    endif

    call PauseUnit(caster, false)
    call SetUnitAnimation(caster, "stand")

endfunction

function sleep_onDamageConditions takes nothing returns boolean
    local Spell spell = periodicSpell.fromUnit(GetTriggerUnit(), sleep_SPELL_NAME)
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
