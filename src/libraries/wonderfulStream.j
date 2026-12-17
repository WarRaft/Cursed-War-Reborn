integer array s__wonderfulStream_BASE_DAMAGE
integer array s__wonderfulStream_DAMAGE_PER_LEVEL
real array s__wonderfulStream_RANGE
string array s__wonderfulStream_EFFECT_PATH
trigger st__wonderfulStream_setSpellStatus
function s__wonderfulStream_onCast takes integer this_, integer data returns nothing

endfunction

function s__wonderfulStream_onPeriodic takes integer this_, integer data returns nothing
    call error("work")
    call sc__wonderfulStream_setSpellStatus(this_, s__spellData_caster[data] , true)
    call AddSpecialEffectTarget(s__wonderfulStream_WEAPON_EFFECT_PATH[this_], s__spellData_caster[data], "weapon")
endfunction

//Generated allocator of wonderfulStream
function s__wonderfulStream__allocate takes nothing returns integer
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
    set si__customSpell_type[this_] = 32

    set s__customSpell_isPeriodic[this_] = true
    set s__customSpell_periodicTime[this_] = 5.
    set s__wonderfulStream_BASE_DAMAGE[this_] = 25
    set s__wonderfulStream_DAMAGE_PER_LEVEL[this_] = 75
    set s__wonderfulStream_RANGE[this_] = 400.
    set s__wonderfulStream_EFFECT_PATH[this_] = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"
    set s__wonderfulStream_WEAPON_EFFECT_PATH[this_] = "Abilities\\Spells\\Orc\\SpiritLink\\SpiritLinkTarget.mdl"
    set si__customSpell_V[this_] = -1
    return this_
endfunction

function s__wonderfulStream_isSpellActive takes integer this_, unit caster returns boolean
    return LoadBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"))
endfunction

function s__wonderfulStream_periodicConditions takes integer this_, unit caster returns boolean
    return not s__wonderfulStream_isSpellActive(this_, caster)
endfunction

function s__wonderfulStream_make takes integer abilityId returns integer
    local integer obj = s__wonderfulStream__allocate()
    set s__customSpell_abilityId[obj] = abilityId
    call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
    set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
    return obj
endfunction

function s__wonderfulStream_onInit takes nothing returns nothing
    call s__wonderfulStream_make('AZ03')
endfunction

function sa__wonderfulStream_onCast takes nothing returns boolean
    return true
endfunction

function sa__wonderfulStream_onPeriodic takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer data = f__arg_integer1
    call error("work")
    call sc__wonderfulStream_setSpellStatus(this_, s__spellData_caster[data] , true)
    call AddSpecialEffectTarget(s__wonderfulStream_WEAPON_EFFECT_PATH[this_], s__spellData_caster[data], "weapon")
    return true
endfunction

function sa__wonderfulStream_setSpellStatus takes nothing returns boolean
    call sc__wonderfulStream_setSpellStatus(f__arg_this, f__arg_unit1, f__arg_boolean1)
    return true
endfunction

function sa__wonderfulStream_periodicConditions takes nothing returns boolean
    set f__result_boolean = s__wonderfulStream_periodicConditions(f__arg_this, f__arg_unit1)
    return true
endfunction

//Generated method caller for wonderfulStream.onCast
function sc__wonderfulStream_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[32])
endfunction

//Generated method caller for wonderfulStream.onPeriodic
function sc__wonderfulStream_onPeriodic takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onPeriodic[32])
endfunction

//Generated method caller for wonderfulStream.periodicConditions
function sc__wonderfulStream_periodicConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerEvaluate(st__customSpell_periodicConditions[32])
    return f__result_boolean
endfunction

//Generated method caller for wonderfulStream.setSpellStatus
function sc__wonderfulStream_setSpellStatus takes integer this_, unit caster, boolean status returns nothing
    call SaveBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"), status)
endfunction
