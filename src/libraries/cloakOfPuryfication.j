constant integer cloakOfPuryfication_ITEM_ID = 'I00E'
constant real cloakOfPuryfication_DAMAGE = 30.
constant real cloakOfPuryfication_DAMAGE_RANGE = 300.
constant real cloakOfPuryfication_AURA_EFFECT_SCALE = 5.925
constant string cloakOfPuryfication_EFFECT_PATH = "Abilities\\Spells\\Human\\Feedback\\SpellBreakerAttack.mdl"
constant string cloakOfPuryfication_AURA_PATH = "Ambition_Aura_standardBlue.mdx"

function enemySummonFilter takes nothing returns boolean
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and UnitAlive(GetFilterUnit()) and not isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function addItemDropTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DROP_ITEM)
endfunction

function cloakOfPuryfication_heroFilter takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetFilterUnit(), cloakOfPuryfication_ITEM_ID) and UnitAlive(GetFilterUnit())
endfunction

function cloakOfPuryfication_actions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set filter = Filter(function cloakOfPuryfication_heroFilter)
    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call DestroyBoolExpr(filter)
        set lj_unit = dummy
        set filter = Filter(function enemySummonFilter)
        call dealSpellDamageAround(dummy , cloakOfPuryfication_DAMAGE , false , cloakOfPuryfication_EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , cloakOfPuryfication_DAMAGE_RANGE , filter)
        call DestroyBoolExpr(filter)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cloakOfPuryfication_onLoop takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)

    if UnitAlive(ps.spellStruct.caster) then
        call ShowEffect(ps.spellStruct.eff , true)
        call SetEffectX(ps.spellStruct.eff , GetUnitX(ps.spellStruct.caster))
        call SetEffectY(ps.spellStruct.eff , GetUnitY(ps.spellStruct.caster))
    else
        call ShowEffect(ps.spellStruct.eff , false)
    endif

    set ps = 0
endfunction

function cloakOfPuryfication_onPickup takes nothing returns nothing
    local Spell spell = Spell.make()
    local periodicSpell ps = 0

    set spell.eff = AddSpecialEffect(cloakOfPuryfication_AURA_PATH, GetUnitX(GetTriggerUnit()), GetUnitY(GetTriggerUnit()))
    call SetEffectScale(spell.eff , cloakOfPuryfication_AURA_EFFECT_SCALE)
    call SetEffectZ(spell.eff , 10)

    set spell.name = "CloakOfPuryfication"
    set spell.caster = GetTriggerUnit()
    set spell.time = 1.
    set spell.periodic = 0.03
    set spell.isExpired = false
    set spell.onLoopMethod = "cloakOfPuryfication_onLoop"

    set ps = periodicSpell.newWithStruct(spell)
    call ps.toUnit(GetTriggerUnit(), "cloakOfPuryfication")

    set spell = 0
endfunction

function cloakOfPuryfication_onDrop takes nothing returns nothing
    local integer ps = periodicSpell.fromUnit(GetTriggerUnit(), "cloakOfPuryfication")

    if ps != 0 then
        call periodicSpell(ps).destroy()
    endif

    set ps = 0
endfunction

function cloakOfPuryfication_checkItem takes nothing returns boolean
    return GetItemTypeId(GetManipulatedItem()) == cloakOfPuryfication_ITEM_ID
endfunction

function cloakOfPuryfication_init takes nothing returns nothing
    call addPeriodicTrigger(function cloakOfPuryfication_actions , null , 1.)
    call addItemPickupTrigger(function cloakOfPuryfication_onPickup , function cloakOfPuryfication_checkItem)
    call addItemDropTrigger(function cloakOfPuryfication_onDrop , function cloakOfPuryfication_checkItem)
endfunction
