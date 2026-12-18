constant integer Storm_SPELL_ID = 'A00Q'
constant string Storm_ORDER_ID = "invisibility"
constant real Storm_MIN_DAMAGE = 50.
constant real Storm_DAMAGE_PER_LEVEL = 70.
constant real Storm_RANGE_DAMAGE_COEF = 0.4
constant real Storm_RANGE_DAMAGE_BUFF_PER_LEVEL = 0.1
constant real Storm_BUILD_DAMAGE_COEF = 0.25
constant real Storm_PERIODIC = 1.
constant real Storm_RANGE = 750.
constant real Storm_AROUND_DAMAGE_RANGE = 200.
constant string Storm_EFFECT_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonBoltTarget.mdl"
constant string Storm_STOMP_PATH = "Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl"
constant string Storm_RAIN_PATH = "Abilities\\Spells\\Other\\Monsoon\\MonsoonRain.mdl"

function info takes string text returns nothing
    if LOG_LEVEL == "all" or LOG_LEVEL == "info" then
        call BJDebugMsg("[INFO] " + text)
    endif
endfunction

function Storm_makeThunder takes unit caster, integer level returns nothing
    local integer user = sc__User_get(getOwnerId(caster))
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter
    local unit dummy

    local real damage = Storm_MIN_DAMAGE + Storm_DAMAGE_PER_LEVEL * level
    local real rangeDamage = damage * ( Storm_RANGE_DAMAGE_COEF + Storm_RANGE_DAMAGE_BUFF_PER_LEVEL * level )

    if s__User_hasSoloHero(user) then
        set rangeDamage = damage
    endif

    set lj_unit = caster
    set filter = Filter(function enemyFilter)

    set dummy = pickRandomUnitInRange(x , y , Storm_RANGE , filter)
    call instantEffectTarget(Storm_EFFECT_PATH , dummy , "origin" , 1.)
    call instantEffectTarget(Storm_STOMP_PATH , dummy , "origin" , 1.)
    call DestroyBoolExpr(filter)

    if not IsUnitType(dummy, UNIT_TYPE_STRUCTURE) then
        call dealSpellDamage(caster , dummy , damage)
    else
        call dealSpellDamage(caster , dummy , damage * Storm_BUILD_DAMAGE_COEF)
    endif

    set lj_unit = caster
    set filter = Filter(function enemyFilter)
    call dealSpellDamageAround(caster , rangeDamage , false , "" , GetUnitX(dummy) , GetUnitY(dummy) , Storm_AROUND_DAMAGE_RANGE , filter)
    call DestroyBoolExpr(filter)

endfunction

function Storm_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if ps == 0 then
        call error("Storm.onLoop struct is empty")
        return
    endif

    if s__Spell_periodic[s__periodicSpell_spellStruct[ps]] != Storm_PERIODIC then
        call error("Storm.onLoop struct has incorrect periodic: " + R2S(s__Spell_periodic[s__periodicSpell_spellStruct[ps]]))
        set s__Spell_periodic[s__periodicSpell_spellStruct[ps]] = Storm_PERIODIC
    endif

    if OrderId(Storm_ORDER_ID) == GetUnitCurrentOrder(s__Spell_caster[s__periodicSpell_spellStruct[ps]]) then
        call Storm_makeThunder(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , s__Spell_level[s__periodicSpell_spellStruct[ps]])
    else
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function Storm_actions takes nothing returns nothing
    local integer spell = s__Spell_make()

    set s__Spell_name[spell] = "Storm"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_level[spell] = GetUnitAbilityLevel(s__Spell_caster[spell], Storm_SPELL_ID)
    set s__Spell_eff[spell] = AddSpecialEffect(Storm_RAIN_PATH, GetUnitX(s__Spell_caster[spell]), GetUnitY(s__Spell_caster[spell]))

    set s__Spell_time[spell] = Storm_PERIODIC
    set s__Spell_periodic[spell] = Storm_PERIODIC
    set s__Spell_isExpired[spell] = false
    set s__Spell_onLoopMethod[spell] = "Storm_onLoop"

    call info("Storm.actions: start spell with " + I2S(GetHandleId(s__Spell_caster[spell])) + " caster id")

    call s__periodicSpell_newWithStruct(spell)

    set spell = 0
endfunction

function Storm_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Storm_SPELL_ID
endfunction

function Storm_init takes nothing returns nothing
    call addCastTrigger(function Storm_actions , function Storm_conditions)
endfunction
