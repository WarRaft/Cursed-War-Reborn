constant integer totemInvisibility_SPELL_ID = 'A052'
constant integer totemInvisibility_BUFF_ID = 'A051'
constant string totemInvisibility_RANGE_EFFECT_PATH = "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl"
constant string totemInvisibility_TARGET_EFFECT_PATH = "Abilities\\Spells\\Human\\Invisibility\\InvisibilityTarget.mdl"
constant string totemInvisibility_EFFECT_PATH = "buildings\\nightelf\\MoonWell\\MoonWell.mdl"
constant real totemInvisibility_TIME = 20.
constant real totemInvisibility_RANGE = 500.
constant real totemInvisibility_PERIODIC = 0.1

function totemInvisibility_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], totemInvisibility_RANGE, filter)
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
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(totemInvisibility_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility_TIME , 0.7)
    call timedEffect(totemInvisibility_RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility_TIME , 2)
    call timedAlarm(GetTriggerUnit() , 45 , 45 , 255 , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility_TIME , 4.3 , "INVIS_SPELL_NAME")

    set s__Spell_time[spell] = totemInvisibility_TIME
    set s__Spell_periodic[spell] = totemInvisibility_PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "totemInvisibility_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function totemInvisibility_conditions takes nothing returns boolean
    return GetSpellAbilityId() == totemInvisibility_SPELL_ID
endfunction

function totemInvisibility_init takes nothing returns nothing
    call addCastTrigger(function totemInvisibility_actions , function totemInvisibility_conditions)
endfunction
