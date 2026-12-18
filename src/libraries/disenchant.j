constant integer disenchant_SPELL_ID = 'A030'
constant real disenchant_RANGE = 250.
constant real disenchant_TIME = 20.
constant integer disenchant_ARMOR_BUFF = 2
constant string disenchant_EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"

function onUnitTimedArmorEnd takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(bj_timer)
    call AddUnitArmour(s__Spell_target[s__periodicSpell_spellStruct[spell]] , - s__Spell_armor[s__periodicSpell_spellStruct[spell]])
endfunction

function unitAddTimedArmor takes unit target, integer armor, real time returns nothing
    local integer spellStruct = s__Spell_make()

    set s__Spell_target[spellStruct] = target
    set s__Spell_time[spellStruct] = time
    set s__Spell_periodic[spellStruct] = time
    set s__Spell_isExpired[spellStruct] = true
    set s__Spell_armor[spellStruct] = armor
    set s__Spell_onEndMethod[spellStruct] = "onUnitTimedArmorEnd"

    call AddUnitArmour(target , armor)

    call s__periodicSpell_newWithStruct(spellStruct)
endfunction

function disenchant_actions takes nothing returns nothing
    local boolexpr filter = null
    local group g = CreateGroup()
    local unit dummy = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), disenchant_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call unitAddTimedArmor(dummy , disenchant_ARMOR_BUFF , disenchant_TIME)
        call s__periodicSpell_dispelAll(dummy)
        call timedEffectTarget(disenchant_EFFECT_PATH , dummy , "overhead" , disenchant_TIME , 1.)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)

endfunction

//===========================================================================
function disenchant_conditions takes nothing returns boolean
    return GetSpellAbilityId() == disenchant_SPELL_ID
endfunction

function disenchant_init takes nothing returns nothing
    call addCastTrigger(function disenchant_actions , function disenchant_conditions)
endfunction
