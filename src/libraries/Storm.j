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
    local User user = User.get(getOwnerId(caster))
    local real x = GetUnitX(caster)
    local real y = GetUnitY(caster)
    local boolexpr filter
    local unit dummy

    local real damage = Storm_MIN_DAMAGE + Storm_DAMAGE_PER_LEVEL * level
    local real rangeDamage = damage * ( Storm_RANGE_DAMAGE_COEF + Storm_RANGE_DAMAGE_BUFF_PER_LEVEL * level )

    if user.hasSoloHero() then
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
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    if ps == 0 then
        call error("Storm.onLoop struct is empty")
        return
    endif

    if ps.spellStruct.periodic != Storm_PERIODIC then
        call error("Storm.onLoop struct has incorrect periodic: " + R2S(ps.spellStruct.periodic))
        set ps.spellStruct.periodic = Storm_PERIODIC
    endif

    if OrderId(Storm_ORDER_ID) == GetUnitCurrentOrder(ps.spellStruct.caster) then
        call Storm_makeThunder(ps.spellStruct.caster , ps.spellStruct.level)
    else
        call ps.destroy()
    endif

    set ps = 0
endfunction

function Storm_actions takes nothing returns nothing
    local Spell spell = Spell.make()

    set spell.name = "Storm"
    set spell.caster = GetTriggerUnit()
    set spell.level = GetUnitAbilityLevel(spell.caster, Storm_SPELL_ID)
    set spell.eff = AddSpecialEffect(Storm_RAIN_PATH, GetUnitX(spell.caster), GetUnitY(spell.caster))

    set spell.time = Storm_PERIODIC
    set spell.periodic = Storm_PERIODIC
    set spell.isExpired = false
    set spell.onLoopMethod = "Storm_onLoop"

    call info("Storm.actions: start spell with " + I2S(GetHandleId(spell.caster)) + " caster id")

    call periodicSpell.newWithStruct(spell)

    set spell = 0
endfunction

function Storm_conditions takes nothing returns boolean
    return GetSpellAbilityId() == Storm_SPELL_ID
endfunction

function Storm_init takes nothing returns nothing
    call addCastTrigger(function Storm_actions , function Storm_conditions)
endfunction
