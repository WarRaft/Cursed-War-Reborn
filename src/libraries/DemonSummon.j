constant integer DemonSummon_SUMMON_ID = 'n00O'
constant real DemonSummon_TIME = 7.5
constant integer DemonSummon_SPELL_ID = 'A03J'
constant real DemonSummon_RANGE = 140.
constant string DemonSummon_EFFECT_PATH = "Abilities\\Spells\\Other\\Doom\\DoomTarget.mdl"

function DemonSummon_onEnd takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    call SetUnitOwner(ps.spellStruct.target, ps.spellStruct.owner, true)
    call SetUnitState(ps.spellStruct.target, UNIT_STATE_MANA, ps.spellStruct.mana)
    call ps.clearUnit(ps.spellStruct.target, "DemonSummon | Spell")

    call ReplaceUnitBJ(ps.spellStruct.target, ps.spellStruct.unitId, bj_UNIT_STATE_METHOD_RELATIVE)
    if UnitAlive(bj_lastReplacedUnit) then
        call instantEffectTarget(DemonSummon_EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
    endif

    set ps = 0
endfunction

function DemonSummon_spellFilter takes nothing returns boolean
    return not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE) and UnitAlive(GetFilterUnit()) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_HERO) and not isUnitAlly(lj_unit , GetFilterUnit()) and not isUnitInvul(GetFilterUnit()) and periodicSpell.fromUnit(GetFilterUnit(), "DemonSummon | Spell") == 0 and not isUnitElite(GetUnitTypeId(GetFilterUnit())) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL)
endfunction

function DemonSummon_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local group g = CreateGroup()
    local periodicSpell ps = 0
    local Spell spell = 0
    local boolexpr filter
    local unit dummy

    set lj_unit = caster
    set filter = Filter(function DemonSummon_spellFilter)

    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), DemonSummon_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call instantEffectTarget(DemonSummon_EFFECT_PATH , dummy , "origin" , 1.)

        set spell = Spell.make()

        set spell.caster = caster
        set spell.owner = GetOwningPlayer(dummy)

        set spell.mana = GetUnitState(dummy, UNIT_STATE_MANA)
        set spell.time = DemonSummon_TIME
        set spell.periodic = spell.time
        set spell.isExpired = true
        set spell.isDispersible = true
        set spell.onEndMethod = "DemonSummon_onEnd"
        set spell.unitId = GetUnitTypeId(dummy)

        call SetUnitOwner(dummy, GetOwningPlayer(caster), true)
        call GroupRemoveUnit(g, dummy)
        call ReplaceUnitBJ(dummy, DemonSummon_SUMMON_ID, bj_UNIT_STATE_METHOD_RELATIVE)
        call instantEffectTarget(DemonSummon_EFFECT_PATH , bj_lastReplacedUnit , "origin" , 1.)
        set spell.target = bj_lastReplacedUnit
        set spell.handleId = GetHandleId(spell.target)
        call UnitAddType(spell.target, UNIT_TYPE_SUMMONED)

        set ps = periodicSpell.newWithStruct(spell)
        call ps.toUnit(bj_lastReplacedUnit, "DemonSummon | Spell")

    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

    set spell = 0
endfunction

function DemonSummon_conditions takes nothing returns boolean
    return GetSpellAbilityId() == DemonSummon_SPELL_ID
endfunction

function DemonSummon_init takes nothing returns nothing
    call addCastTrigger(function DemonSummon_actions , function DemonSummon_conditions)
endfunction
