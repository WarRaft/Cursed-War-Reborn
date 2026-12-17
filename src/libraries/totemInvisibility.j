constant integer totemInvisibility___SPELL_ID = 'A052'
constant integer totemInvisibility___BUFF_ID = 'A051'
constant string totemInvisibility___RANGE_EFFECT_PATH = "Abilities\\Spells\\Human\\CloudOfFog\\CloudOfFog.mdl"
constant string totemInvisibility___TARGET_EFFECT_PATH = "Abilities\\Spells\\Human\\Invisibility\\InvisibilityTarget.mdl"
constant string totemInvisibility___EFFECT_PATH = "buildings\\nightelf\\MoonWell\\MoonWell.mdl"
constant real totemInvisibility___TIME = 20.
constant real totemInvisibility___RANGE = 500.
constant real totemInvisibility___PERIODIC = 0.1

function totemInvisibility_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local integer spell = s__periodicSpell_spellStruct[ps]
    local group g = CreateGroup()
    local boolexpr filter = null
    local unit dummy

    set lj_unit = s__Spell_caster[spell]
    set lj_casterUnit = s__Spell_caster[spell]
    set filter = Filter(function allyLifeFilterWithCaster)

    call GroupEnumUnitsInRange(g, s__Spell_targetX[spell], s__Spell_targetY[spell], totemInvisibility___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        if not UnitHasBuffBJ(dummy, 'Binv') then
            call instantEffectTarget(totemInvisibility___TARGET_EFFECT_PATH , dummy , "origin" , 1.)
            call CastAbilityTargetSelf(totemInvisibility___BUFF_ID , dummy , 1)
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function totemInvisibility___actions takes nothing returns nothing
    local integer spell = s__Spell_makeFromPointAbilityCast()

    call timedEffect(totemInvisibility___EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 0.7)
    call timedEffect(totemInvisibility___RANGE_EFFECT_PATH , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 2)
    call timedAlarm(GetTriggerUnit() , 45 , 45 , 255 , s__Spell_targetX[spell] , s__Spell_targetY[spell] , totemInvisibility___TIME , 4.3 , "INVIS_SPELL_NAME")

    set s__Spell_time[spell] = totemInvisibility___TIME
    set s__Spell_periodic[spell] = totemInvisibility___PERIODIC
    set s__Spell_isExpired[spell] = true
    set s__Spell_onLoopMethod[spell] = "totemInvisibility_onLoop"

    call s__periodicSpell_newWithStruct(spell)
endfunction

function totemInvisibility___conditions takes nothing returns boolean
    return GetSpellAbilityId() == totemInvisibility___SPELL_ID
endfunction

function totemInvisibility___init takes nothing returns nothing
    call addCastTrigger(function totemInvisibility___actions , function totemInvisibility___conditions)
endfunction
