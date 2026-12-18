constant integer totemInvisibility_SPELL_ID = 'A052'
constant integer totemInvisibility_BUFF_ID = 'A051'
constant string totemInvisibility_RANGE_EFFECT_PATH = "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl"
constant string totemInvisibility_TARGET_EFFECT_PATH = "Abilities\\Spells\\Human\\Invisibility\\InvisibilityTarget.mdl"
constant string totemInvisibility_EFFECT_PATH = "buildings\\nightelf\\MoonWell\\MoonWell.mdl"
constant real totemInvisibility_TIME = 20.
constant real totemInvisibility_RANGE = 500.
constant real totemInvisibility_PERIODIC = 0.1

function totemInvisibility_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local Spell spell = ps.spellStruct
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = spell.caster
    set lj_casterUnit = spell.caster
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, spell.targetX, spell.targetY, totemInvisibility_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if not UnitHasBuffBJ(dummy, 'Binv') then
            call instantEffectTarget(totemInvisibility_TARGET_EFFECT_PATH , dummy , "origin" , 1.)
            call CastAbilityTargetSelf(totemInvisibility_BUFF_ID , dummy , 1)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function totemInvisibility_actions takes nothing returns nothing
    local Spell spell = Spell.makeFromPointAbilityCast()

    call timedEffect(totemInvisibility_EFFECT_PATH , spell.targetX , spell.targetY , totemInvisibility_TIME , 0.7)
    call timedEffect(totemInvisibility_RANGE_EFFECT_PATH , spell.targetX , spell.targetY , totemInvisibility_TIME , 2)
    call timedAlarm(GetTriggerUnit() , 45 , 45 , 255 , spell.targetX , spell.targetY , totemInvisibility_TIME , 4.3 , "INVIS_SPELL_NAME")

    set spell.time = totemInvisibility_TIME
    set spell.periodic = totemInvisibility_PERIODIC
    set spell.isExpired = true
    set spell.onLoopMethod = "totemInvisibility_onLoop"

    call periodicSpell.newWithStruct(spell)
endfunction

function totemInvisibility_conditions takes nothing returns boolean
    return GetSpellAbilityId() == totemInvisibility_SPELL_ID
endfunction

function totemInvisibility_init takes nothing returns nothing
    call addCastTrigger(function totemInvisibility_actions , function totemInvisibility_conditions)
endfunction
