constant integer cloakOfPuryfication__ITEM_ID = 'I00E'
constant real cloakOfPuryfication__DAMAGE = 30.
constant real cloakOfPuryfication__DAMAGE_RANGE = 300.
constant real cloakOfPuryfication__AURA_EFFECT_SCALE = 5.925
constant string cloakOfPuryfication__EFFECT_PATH = "Abilities\\Spells\\Human\\Feedback\\SpellBreakerAttack.mdl"
constant string cloakOfPuryfication__AURA_PATH = "Ambition_Aura_standardBlue.mdx"

function enemySummonFilter takes nothing returns boolean
    return IsUnitType(GetFilterUnit(), UNIT_TYPE_SUMMONED) and UnitAlive(GetFilterUnit()) and not isUnitAlly(lj_unit , GetFilterUnit())
endfunction

function addItemDropTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DROP_ITEM)
endfunction

function cloakOfPuryfication__heroFilter takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetFilterUnit(), cloakOfPuryfication__ITEM_ID) and UnitAlive(GetFilterUnit())
endfunction

function cloakOfPuryfication__actions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter
    local unit dummy

    set filter = Filter(function cloakOfPuryfication__heroFilter)
    call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call DestroyBoolExpr(filter)
        set lj_unit = dummy
        set filter = Filter(function enemySummonFilter)
        call dealSpellDamageAround(dummy , cloakOfPuryfication__DAMAGE , false , cloakOfPuryfication__EFFECT_PATH , GetUnitX(dummy) , GetUnitY(dummy) , cloakOfPuryfication__DAMAGE_RANGE , filter)
        call DestroyBoolExpr(filter)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function cloakOfPuryfication_onLoop takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)

    if UnitAlive(s__Spell_caster[s__periodicSpell_spellStruct[ps]]) then
        call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , true)
        call SetEffectX(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , GetUnitX(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
        call SetEffectY(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , GetUnitY(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))
    else
        call ShowEffect(s__Spell_eff[s__periodicSpell_spellStruct[ps]] , false)
    endif

    set ps = 0
endfunction

function cloakOfPuryfication__onPickup takes nothing returns nothing
    local integer spell = s__Spell_make()
    local integer ps = 0

    set s__Spell_eff[spell] = AddSpecialEffect(cloakOfPuryfication__AURA_PATH, GetUnitX(GetTriggerUnit()), GetUnitY(GetTriggerUnit()))
    call SetEffectScale(s__Spell_eff[spell] , cloakOfPuryfication__AURA_EFFECT_SCALE)
    call SetEffectZ(s__Spell_eff[spell] , 10)

    set s__Spell_name[spell] = "CloakOfPuryfication"
    set s__Spell_caster[spell] = GetTriggerUnit()
    set s__Spell_time[spell] = 1.
    set s__Spell_periodic[spell] = 0.03
    set s__Spell_isExpired[spell] = false
    set s__Spell_onLoopMethod[spell] = "cloakOfPuryfication_onLoop"

    set ps = s__periodicSpell_newWithStruct(spell)
    call s__periodicSpell_toUnit(ps, GetTriggerUnit() , "cloakOfPuryfication")

    set spell = 0
endfunction

function cloakOfPuryfication__onDrop takes nothing returns nothing
    local integer ps = s__periodicSpell_fromUnit(GetTriggerUnit() , "cloakOfPuryfication")

    if ps != 0 then
        call s__periodicSpell_destroy(ps)
    endif

    set ps = 0
endfunction

function cloakOfPuryfication__checkItem takes nothing returns boolean
    return GetItemTypeId(GetManipulatedItem()) == cloakOfPuryfication__ITEM_ID
endfunction

function cloakOfPuryfication__init takes nothing returns nothing
    call addPeriodicTrigger(function cloakOfPuryfication__actions , null , 1.)
    call addItemPickupTrigger(function cloakOfPuryfication__onPickup , function cloakOfPuryfication__checkItem)
    call addItemDropTrigger(function cloakOfPuryfication__onDrop , function cloakOfPuryfication__checkItem)
endfunction
