constant integer disenchant_SPELL_ID = 'A030'
constant real disenchant_RANGE = 250.
constant real disenchant_TIME = 20.
constant integer disenchant_ARMOR_BUFF = 2
constant string disenchant_EFFECT_PATH = "Abilities\\Spells\\Human\\ManaFlare\\ManaFlareTarget.mdl"

function onUnitTimedArmorEnd takes nothing returns nothing
    local periodicSpell spell = periodicSpell.structFromTimer(bj_timer)
    call AddUnitArmour(spell.spellStruct.target , - spell.spellStruct.armor)
endfunction

function unitAddTimedArmor takes unit target, integer armor, real time returns nothing
    local Spell spellStruct = Spell.make()

    set spellStruct.target = target
    set spellStruct.time = time
    set spellStruct.periodic = time
    set spellStruct.isExpired = true
    set spellStruct.armor = armor
    set spellStruct.onEndMethod = "onUnitTimedArmorEnd"

    call AddUnitArmour(target , armor)

    call periodicSpell.newWithStruct(spellStruct)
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
        call periodicSpell.dispelAll(dummy)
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
