integer si__Spell_F = 0
integer si__Spell_I = 0
integer array si__Spell_V
string array s__Spell_name
unit array s__Spell_caster
unit array s__Spell_target
unit array s__Spell_dummy
effect array s__Spell_missle
integer array s__Spell_unitId
integer array s__Spell_summonId
player array s__Spell_owner
integer array s__Spell_ownerId
integer array s__Spell_handleId
real array s__Spell_chance
real array s__Spell_heal
real array s__Spell_mana
real array s__Spell_damage
real array s__Spell_stunTime
integer array s__Spell_armor
integer array s__Spell_level
integer array s__Spell_count
real array s__Spell_defaultTime
real array s__Spell_periodic
real array s__Spell_time
boolean array s__Spell_isExpired
boolean array s__Spell_isOnce
boolean array s__Spell_isPercent
boolean array s__Spell_isDispersible
integer array s__Spell_dispersibleId
group array s__Spell_excludedGroup
real array s__Spell_distance
real array s__Spell_maxDistance
real array s__Spell_angle
real array s__Spell_speed
real array s__Spell_range
real array s__Spell_startX
real array s__Spell_startY
real array s__Spell_targetX
real array s__Spell_targetY
real array s__Spell_x
real array s__Spell_y
integer array s__Spell_vector
timer array s__Spell_t
group array s__Spell_g
effect array s__Spell_eff
lightning array s__Spell_light
texttag array s__Spell_tt
string array s__Spell_effectPath
string array s__Spell_orderId
string array s__Spell_spellId
integer array s__Spell_effectId
boolexpr array s__Spell_filter
string array s__Spell_onCastMethod
string array s__Spell_onLoopMethod
string array s__Spell_onDamageMethod
string array s__Spell_onEndMethod
string array s__Spell_onDoActionMethod
trigger st__Spell_make
trigger st__Spell_destroy

//Generated method caller for Spell.make
function sc__Spell_make takes nothing returns integer
    call TriggerEvaluate(st__Spell_make)
    return f__result_integer
endfunction

//Generated method caller for Spell.destroy
function sc__Spell_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Spell_destroy)
endfunction

//Generated allocator of Spell
function s__Spell__allocate takes nothing returns integer
    local integer this_ = si__Spell_F
    if this_ != 0 then
        set si__Spell_F = si__Spell_V[this_]
    else
        set si__Spell_I = si__Spell_I + 1
        set this_ = si__Spell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__Spell_name[this_] = "DefaultName"
    set s__Spell_isOnce[this_] = true
    set si__Spell_V[this_] = -1
    return this_
endfunction

//Generated destructor of Spell
function s__Spell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Spell_V[this_] != -1 then
        return
    endif
    set si__Spell_V[this_] = si__Spell_F
    set si__Spell_F = this_
endfunction

function s__Spell_makeFromPointAbilityCast takes nothing returns integer
    local integer spell = sc__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_targetX[spell] = GetSpellTargetX()
    set s__Spell_targetY[spell] = GetSpellTargetY()
    set s__Spell_owner[spell] = GetOwningPlayer(s__Spell_caster[spell])

    return spell
endfunction

function s__Spell_makeFromTargetAbilityCast takes nothing returns integer
    local integer spell = sc__Spell_make()

    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_target[spell] = GetSpellTargetUnit()
    set s__Spell_targetX[spell] = GetUnitX(s__Spell_target[spell])
    set s__Spell_targetY[spell] = GetUnitY(s__Spell_target[spell])
    set s__Spell_owner[spell] = GetOwningPlayer(s__Spell_caster[spell])

    return spell
endfunction

function s__Spell_isSavedWithUnit takes unit u, string name returns boolean
    return LoadInteger(hash, GetHandleId(u), StringHash(name)) > 0
endfunction

function s__Spell_toUnit takes integer this_, unit u, string name returns nothing
    local integer old = s__periodicSpell_fromUnit(u , name)
    if old > 0 then
        call sc__Spell_destroy(old)
    endif
    call SaveInteger(hash, GetHandleId(u), StringHash(name), this_)
endfunction

function s__Spell_deleteStructWithUnit takes integer this_, unit u, string name returns nothing
    call SaveInteger(hash, GetHandleId(u), StringHash(name), 0)
endfunction

function s__Spell_make takes nothing returns integer
    local integer spell = s__Spell__allocate()
    set SPELLS_COUNT = SPELLS_COUNT + 1
    return spell
endfunction

function s__Spell_destroy takes integer this_ returns nothing
    call ExecuteFunc(s__Spell_onEndMethod[this_])

    set SPELLS_COUNT = SPELLS_COUNT - 1

    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[this_]))

    if s__Spell_vector[this_] != 0 then
        call sc__Vector2_destroy(s__Spell_vector[this_])
    endif

    call KillUnit(s__Spell_dummy[this_])
    call DestroyTimer(s__Spell_t[this_])
    call DestroyGroup(s__Spell_g[this_])
    call DestroyEffect(s__Spell_eff[this_])
    call DestroyEffect(s__Spell_missle[this_])
    call DestroyTextTag(s__Spell_tt[this_])
    call DestroyLightning(s__Spell_light[this_])
    call DestroyBoolExpr(s__Spell_filter[this_])
    call DestroyGroup(s__Spell_excludedGroup[this_])

    set s__Spell_name[this_] = ""
    set s__Spell_armor[this_] = 0
    set s__Spell_level[this_] = 0
    set s__Spell_unitId[this_] = 0
    set s__Spell_ownerId[this_] = 0
    set s__Spell_summonId[this_] = 0
    set s__Spell_handleId[this_] = 0
    set s__Spell_effectPath[this_] = ""
    set s__Spell_orderId[this_] = ""
    set s__Spell_spellId[this_] = ""
    set s__Spell_effectId[this_] = 0
    set s__Spell_distance[this_] = 0.
    set s__Spell_defaultTime[this_] = 0.
    set s__Spell_maxDistance[this_] = 0.
    set s__Spell_heal[this_] = 0.
    set s__Spell_mana[this_] = 0.
    set s__Spell_angle[this_] = 0.
    set s__Spell_speed[this_] = 0.
    set s__Spell_range[this_] = 0.
    set s__Spell_count[this_] = 0
    set s__Spell_startX[this_] = 0.
    set s__Spell_startY[this_] = 0.
    set s__Spell_targetX[this_] = 0.
    set s__Spell_targetY[this_] = 0.
    set s__Spell_x[this_] = 0.
    set s__Spell_y[this_] = 0.
    set s__Spell_vector[this_] = 0
    set s__Spell_onCastMethod[this_] = ""
    set s__Spell_onLoopMethod[this_] = ""
    set s__Spell_onDamageMethod[this_] = ""
    set s__Spell_onEndMethod[this_] = ""
    set s__Spell_onDoActionMethod[this_] = ""

    set s__Spell_isOnce[this_] = true
    set s__Spell_isDispersible[this_] = false
    set s__Spell_dispersibleId[this_] = 0

    set s__Spell_t[this_] = null
    set s__Spell_g[this_] = null
    set s__Spell_tt[this_] = null
    set s__Spell_eff[this_] = null
    set s__Spell_dummy[this_] = null
    set s__Spell_owner[this_] = null
    set s__Spell_light[this_] = null
    set s__Spell_filter[this_] = null
    set s__Spell_target[this_] = null
    set s__Spell_missle[this_] = null
    set s__Spell_caster[this_] = null
    set s__Spell_excludedGroup[this_] = null

    call s__Spell_deallocate(this_)
endfunction

function sa__Spell_make takes nothing returns boolean

    local integer spell = s__Spell__allocate()
    set SPELLS_COUNT = SPELLS_COUNT + 1
    set f__result_integer = spell
    return true
endfunction

function sa__Spell_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    call ExecuteFunc(s__Spell_onEndMethod[this_])
    set SPELLS_COUNT = SPELLS_COUNT - 1
    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[this_]))
    if s__Spell_vector[this_] != 0 then
        call sc__Vector2_destroy(s__Spell_vector[this_])
    endif
    call KillUnit(s__Spell_dummy[this_])
    call DestroyTimer(s__Spell_t[this_])
    call DestroyGroup(s__Spell_g[this_])
    call DestroyEffect(s__Spell_eff[this_])
    call DestroyEffect(s__Spell_missle[this_])
    call DestroyTextTag(s__Spell_tt[this_])
    call DestroyLightning(s__Spell_light[this_])
    call DestroyBoolExpr(s__Spell_filter[this_])
    call DestroyGroup(s__Spell_excludedGroup[this_])
    set s__Spell_name[this_] = ""
    set s__Spell_armor[this_] = 0
    set s__Spell_level[this_] = 0
    set s__Spell_unitId[this_] = 0
    set s__Spell_ownerId[this_] = 0
    set s__Spell_summonId[this_] = 0
    set s__Spell_handleId[this_] = 0
    set s__Spell_effectPath[this_] = ""
    set s__Spell_orderId[this_] = ""
    set s__Spell_spellId[this_] = ""
    set s__Spell_effectId[this_] = 0
    set s__Spell_distance[this_] = 0.
    set s__Spell_defaultTime[this_] = 0.
    set s__Spell_maxDistance[this_] = 0.
    set s__Spell_heal[this_] = 0.
    set s__Spell_mana[this_] = 0.
    set s__Spell_angle[this_] = 0.
    set s__Spell_speed[this_] = 0.
    set s__Spell_range[this_] = 0.
    set s__Spell_count[this_] = 0
    set s__Spell_startX[this_] = 0.
    set s__Spell_startY[this_] = 0.
    set s__Spell_targetX[this_] = 0.
    set s__Spell_targetY[this_] = 0.
    set s__Spell_x[this_] = 0.
    set s__Spell_y[this_] = 0.
    set s__Spell_vector[this_] = 0
    set s__Spell_onCastMethod[this_] = ""
    set s__Spell_onLoopMethod[this_] = ""
    set s__Spell_onDamageMethod[this_] = ""
    set s__Spell_onEndMethod[this_] = ""
    set s__Spell_onDoActionMethod[this_] = ""
    set s__Spell_isOnce[this_] = true
    set s__Spell_isDispersible[this_] = false
    set s__Spell_dispersibleId[this_] = 0
    set s__Spell_t[this_] = null
    set s__Spell_g[this_] = null
    set s__Spell_tt[this_] = null
    set s__Spell_eff[this_] = null
    set s__Spell_dummy[this_] = null
    set s__Spell_owner[this_] = null
    set s__Spell_light[this_] = null
    set s__Spell_filter[this_] = null
    set s__Spell_target[this_] = null
    set s__Spell_missle[this_] = null
    set s__Spell_caster[this_] = null
    set s__Spell_excludedGroup[this_] = null
    call s__Spell_deallocate(this_)
    return true
endfunction
