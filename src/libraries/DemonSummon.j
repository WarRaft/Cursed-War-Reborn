constant integer DemonSummon___SUMMON_ID = 'n00O'
constant real DemonSummon___TIME = 7.5
constant integer DemonSummon___SPELL_ID = 'A03J'
constant real DemonSummon___RANGE = 140.
constant string DemonSummon___EFFECT_PATH = "Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl"

function DemonSummon_onEnd takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    call SetUnitOwner(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_owner[s__periodicSpell_spellStruct[ps]], true)
    call SetUnitState(s__Spell_target[s__periodicSpell_spellStruct[ps]], UNIT_STATE_MANA, s__Spell_mana[s__periodicSpell_spellStruct[ps]])
    call s__periodicSpell_clearUnit(ps, s__Spell_target[s__periodicSpell_spellStruct[ps]] , "DemonSummon | Spell")

    call ReplaceUnitBJ(s__Spell_target[s__periodicSpell_spellStruct[ps]], s__Spell_unitId[s__periodicSpell_spellStruct[ps]], bj_UNIT_STATE_METHOD_RELATIVE)
    if UnitAlive(bj_lastReplacedUnit) then
        call instantEffectTarget(DemonSummon___EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
    endif

    set ps = 0
endfunction

function DemonSummon___spellFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitAlly(lj_unit , GetFilterUnit()) and not isUnitInvul(GetFilterUnit()) and s__periodicSpell_fromUnit(GetFilterUnit() , "DemonSummon | Spell") == 0 and not isUnitElite(GetUnitTypeId(GetFilterUnit())) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL)
endfunction

function DemonSummon___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local integer ps = 0
    local integer spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function DemonSummon___spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), DemonSummon___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(DemonSummon___EFFECT_PATH , dummy , "origin" , 1.)

        set spell = s__Spell_make()

        set s__Spell_caster[spell] = caster
        set s__Spell_owner[spell] = GetOwningPlayer(dummy)

        set s__Spell_mana[spell] = GetUnitState(dummy, UNIT_STATE_MANA)
        set s__Spell_time[spell] = DemonSummon___TIME
        set s__Spell_periodic[spell] = s__Spell_time[spell]
        set s__Spell_isExpired[spell] = true
        set s__Spell_isDispersible[spell] = true
        set s__Spell_onEndMethod[spell] = "DemonSummon_onEnd"
        set s__Spell_unitId[spell] = GetUnitTypeId(dummy)

        call SetUnitOwner(dummy, GetOwningPlayer(caster), true)
        call GroupRemoveUnit(g, dummy)
        call ReplaceUnitBJ(dummy, DemonSummon___SUMMON_ID, bj_UNIT_STATE_METHOD_RELATIVE)
        call instantEffectTarget(DemonSummon___EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
        set s__Spell_target[spell] = bj_lastReplacedUnit
        set s__Spell_handleId[spell] = GetHandleId(s__Spell_target[spell])
        call UnitAddType(s__Spell_target[spell], UNIT_TYPE_SUMMONED)

        set ps = s__periodicSpell_newWithStruct(spell)
        call s__periodicSpell_toUnit(ps, bj_lastReplacedUnit , "DemonSummon | Spell")

    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set spell = 0
endfunction

function DemonSummon___conditions takes nothing returns boolean
    return GetSpellAbilityId() == DemonSummon___SPELL_ID
endfunction

function DemonSummon___init takes nothing returns nothing
    call addCastTrigger(function DemonSummon___actions , function DemonSummon___conditions)
endfunction
