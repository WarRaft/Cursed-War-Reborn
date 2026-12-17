constant integer disenchant___SPELL_ID = 'A030'
constant real disenchant___RANGE = 250.
constant real disenchant___TIME = 20.
constant integer disenchant___ARMOR_BUFF = 2
constant string disenchant___EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"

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

function disenchant___actions takes nothing returns nothing
    local boolexpr filter = null
    local group g = CreateGroup()
    local unit dummy = null

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyLifeFilter)
    call GroupEnumUnitsInRange(g, GetSpellTargetX(), GetSpellTargetY(), disenchant___RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null

        call unitAddTimedArmor(dummy , disenchant___ARMOR_BUFF , disenchant___TIME)
        call s__periodicSpell_dispelAll(dummy)
        call timedEffectTarget(disenchant___EFFECT_PATH , dummy , "overhead" , disenchant___TIME , 1.)

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)

endfunction

//===========================================================================
function disenchant___conditions takes nothing returns boolean
    return GetSpellAbilityId() == disenchant___SPELL_ID
endfunction

function disenchant___init takes nothing returns nothing
    call addCastTrigger(function disenchant___actions , function disenchant___conditions)
endfunction
