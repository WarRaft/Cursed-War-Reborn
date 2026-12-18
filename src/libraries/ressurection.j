constant integer ressurection_SPELL_ID = 'A00N'
constant string ressurection_SPELL_NAME = "ressurection"
constant integer ressurection_ARMOR_START_BUFF = 1
constant integer ressurection_ARMOR_PER_LEVEL = 1
constant real ressurection_RANGE = 600.
constant real ressurection_RESPAWN_TIME = 3.
constant string ressurection_RESPAWN_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"
constant string ressurection_RESPAWN_WAIT_EFFECT_PATH = "Abilities\\Spells\\Orc\\Reincarnation\\ReincarnationTarget.mdl"
constant string ressurection_EFFECT_PATH = "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl"

function ressurection_onRespawn takes nothing returns nothing
    local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
    local unit target = CreateUnit(ps.spellStruct.owner, ps.spellStruct.unitId, ps.spellStruct.x, ps.spellStruct.y, 270.)
    local User user = User.get(getOwnerId(ps.spellStruct.caster))

    local integer level = ps.spellStruct.level
    local integer armor = ressurection_ARMOR_START_BUFF + ressurection_ARMOR_PER_LEVEL * level

    call instantEffectTarget(ressurection_RESPAWN_EFFECT_PATH , target , "origin" , 1.)
    call addGodShield(ps.spellStruct.caster , target , armor)

    if user.hasSoloHero() then
        call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + 250.)
        call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_MAX_LIFE))
    endif

    set ps = 0
endfunction

function ressurection_onDeathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local Spell spell = periodicSpell.fromUnit(lj_unit, ressurection_SPELL_NAME)
    local Spell resSpell = Spell.make()

    set resSpell.caster = spell.caster
    set resSpell.level = spell.level
    set resSpell.owner = GetOwningPlayer(target)
    set resSpell.x = GetUnitX(target)
    set resSpell.y = GetUnitY(target)
    set resSpell.unitId = GetUnitTypeId(target)
    set resSpell.time = ressurection_RESPAWN_TIME
    set resSpell.periodic = ressurection_RESPAWN_TIME
    set resSpell.isExpired = true
    set resSpell.onEndMethod = "ressurection_onRespawn"
    set resSpell.eff = AddSpecialEffect(ressurection_RESPAWN_WAIT_EFFECT_PATH, resSpell.x, resSpell.y)

    call periodicSpell.newWithStruct(resSpell)
    call ShowUnit(target, false)

endfunction

function ressurection_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, ressurection_SPELL_ID)
    local Spell spell = Spell.make()

    set spell.caster = caster
    set spell.level = level
    set spell.eff = AddSpecialEffectTarget(ressurection_EFFECT_PATH, caster, "origin")
    call spell.toUnit(caster, ressurection_SPELL_NAME)
    call addGodShield(caster , caster , 3)

endfunction

function ressurection_stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local Spell spell = periodicSpell.fromUnit(caster, ressurection_SPELL_NAME)

    if spell != 0 then
        call spell.deleteStructWithUnit(caster, ressurection_SPELL_NAME)
        call spell.destroy()
    endif

endfunction

//===========================================================================
function ressurection_unitFilter takes nothing returns boolean
    return isUnitAlly(GetFilterUnit() , lj_unit) and GetUnitAbilityLevel(GetFilterUnit(), ressurection_SPELL_ID) > 0 and Spell.isSavedWithUnit(GetFilterUnit(), ressurection_SPELL_NAME)
endfunction

function ressurection_onDeathConditions takes nothing returns boolean
    local boolean result = false
    local unit hero = null

    set lj_unit = GetTriggerUnit()
    set hero = pickFirstUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , ressurection_RANGE , Filter(function ressurection_unitFilter))

    set result = hero != null and not IsUnitType(lj_unit, UNIT_TYPE_HERO) and not IsUnitType(lj_unit, UNIT_TYPE_SUMMONED) and not IsUnitType(lj_unit, UNIT_TYPE_STRUCTURE) and not isUnitElite(GetUnitTypeId(lj_unit))
    set lj_unit = hero

    return result
endfunction

function ressurection_conditions takes nothing returns boolean
    return GetSpellAbilityId() == ressurection_SPELL_ID
endfunction

function ressurection_init takes nothing returns nothing
    call addStartCastTrigger(function ressurection_actions , function ressurection_conditions)
    call addFinishCastTrigger(function ressurection_stopActions , function ressurection_conditions)
    call addCancelCastTrigger(function ressurection_stopActions , function ressurection_conditions)
    call addDeathTrigger(function ressurection_onDeathActions , function ressurection_onDeathConditions)
endfunction
