real array s__monolith_RANGE
function s__monolith_onCast takes integer this_, spellData data returns nothing
    local unit mon = CreateUnit(GetOwningPlayer(data.caster), s__monolith_SUMMON_ID[this_], data.pointPos.getX(), data.pointPos.getY(), 270.)
    local Spell sp = periodicSpell.fromUnit(data.caster, s__monolith_SPELL_HASH[this_])

    if sp > 0 then
        call KillUnit(sp.target)
        call ShowUnit(sp.target, false)
        call sp.deleteStructWithUnit(sp.caster, s__monolith_SPELL_HASH[this_])
        call sp.destroy()
    endif

    set sp = Spell.make()
    set sp.caster = data.caster
    set sp.target = mon
    call sp.toUnit(sp.caster, s__monolith_SPELL_HASH[this_])

    set sp = 0
endfunction

function s__monolith_onDeath takes integer this_, spellData data returns nothing
    local Spell sp = periodicSpell.fromUnit(data.caster, s__monolith_SPELL_HASH[this_])

    call ReviveHero(sp.caster, GetUnitX(sp.target), GetUnitY(sp.target), true)
    call UnitResetCooldown(sp.caster)
    call setUnitHealth(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_LIFE))
    call setUnitMana(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_MANA))
    call setTimedInvul(sp.caster , 1.)
    call KillUnit(sp.target)
    call ShowUnit(sp.target, false)

    call sp.deleteStructWithUnit(sp.caster, s__monolith_SPELL_HASH[this_])
    call sp.destroy()
endfunction

//Generated allocator of monolith
function s__monolith__allocate takes nothing returns integer
    local integer this_ = si__customSpell_F
    if this_ != 0 then
        set si__customSpell_F = si__customSpell_V[this_]
    else
        set si__customSpell_I = si__customSpell_I + 1
        set this_ = si__customSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__customSpell_isPeriodic[this_] = false
    set s__customSpell_needAbilityForDeath[this_] = true
    set s__customSpell_periodicTime[this_] = 0.
    set s__customSpell_currentPeriodicTime[this_] = 0.
    set si__customSpell_type[this_] = 34

    set s__monolith_SUMMON_ID[this_] = 'hZ01'
    set s__monolith_RANGE[this_] = 1500.
    set s__monolith_SPELL_HASH[this_] = "Monolith | Spell"
    set s__customSpell_needAbilityForDeath[this_] = false
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__monolith_deathConditions takes integer this_, unit caster returns boolean
    local Spell sp = periodicSpell.fromUnit(caster, s__monolith_SPELL_HASH[this_])

    if sp <= 0 then
        return false
    endif

    if not UnitAlive(sp.target) then
        call sp.deleteStructWithUnit(sp.caster, s__monolith_SPELL_HASH[this_])
        call sp.destroy()
        return false
    endif

    return true
endfunction

function s__monolith_make takes integer abilityId returns integer
    local integer obj = s__monolith__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__monolith_onInit takes nothing returns nothing
    call s__monolith_make('AZ09')
endfunction

function sa__monolith_onCast takes nothing returns boolean
    local integer this_ = f__arg_this
    local spellData data = f__arg_integer1
    local unit mon = CreateUnit(GetOwningPlayer(data.caster), s__monolith_SUMMON_ID[this_], data.pointPos.getX(), data.pointPos.getY(), 270.)
    local Spell sp = periodicSpell.fromUnit(data.caster, s__monolith_SPELL_HASH[this_])
    if sp > 0 then
        call KillUnit(sp.target)
        call ShowUnit(sp.target, false)
        call sp.deleteStructWithUnit(sp.caster, s__monolith_SPELL_HASH[this_])
        call sp.destroy()
    endif
    set sp = Spell.make()
    set sp.caster = data.caster
    set sp.target = mon
    call sp.toUnit(sp.caster, s__monolith_SPELL_HASH[this_])
    set sp = 0
    return true
endfunction

function sa__monolith_deathConditions takes nothing returns boolean
    set f__result_boolean = s__monolith_deathConditions(f__arg_this, f__arg_unit1)
    return true
endfunction

function sa__monolith_onDeath takes nothing returns boolean
    local integer this_ = f__arg_this
    local spellData data = f__arg_integer1
    local Spell sp = periodicSpell.fromUnit(data.caster, s__monolith_SPELL_HASH[this_])
    call ReviveHero(sp.caster, GetUnitX(sp.target), GetUnitY(sp.target), true)
    call UnitResetCooldown(sp.caster)
    call setUnitHealth(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_LIFE))
    call setUnitMana(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_MANA))
    call setTimedInvul(sp.caster , 1.)
    call KillUnit(sp.target)
    call ShowUnit(sp.target, false)
    call sp.deleteStructWithUnit(sp.caster, s__monolith_SPELL_HASH[this_])
    call sp.destroy()
    return true
endfunction

//Generated method caller for monolith.deathConditions
function sc__monolith_deathConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerEvaluate(st__customSpell_deathConditions[34])
    return f__result_boolean
endfunction

//Generated method caller for monolith.onCast
function sc__monolith_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[34])
endfunction

//Generated method caller for monolith.onDeath
function sc__monolith_onDeath takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onDeath[34])
endfunction
