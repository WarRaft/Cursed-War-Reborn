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
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local unit target = CreateUnit(s__Spell_owner[s__periodicSpell_spellStruct[ps]], s__Spell_unitId[s__periodicSpell_spellStruct[ps]], s__Spell_x[s__periodicSpell_spellStruct[ps]], s__Spell_y[s__periodicSpell_spellStruct[ps]], 270.)
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))

    local integer level = s__Spell_level[s__periodicSpell_spellStruct[ps]]
    local integer armor = ressurection_ARMOR_START_BUFF + ressurection_ARMOR_PER_LEVEL * level

    call instantEffectTarget(ressurection_RESPAWN_EFFECT_PATH , target , "origin" , 1.)
    call addGodShield(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , target , armor)

    if s__User_hasSoloHero(user) then
        call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + 250.)
        call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_MAX_LIFE))
    endif

    set ps = 0
endfunction

function ressurection_onDeathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(lj_unit , ressurection_SPELL_NAME)
    local integer resSpell = s__Spell_make()

    set s__Spell_caster[resSpell] = s__Spell_caster[spell]
    set s__Spell_level[resSpell] = s__Spell_level[spell]
    set s__Spell_owner[resSpell] = GetOwningPlayer(target)
    set s__Spell_x[resSpell] = GetUnitX(target)
    set s__Spell_y[resSpell] = GetUnitY(target)
    set s__Spell_unitId[resSpell] = GetUnitTypeId(target)
    set s__Spell_time[resSpell] = ressurection_RESPAWN_TIME
    set s__Spell_periodic[resSpell] = ressurection_RESPAWN_TIME
    set s__Spell_isExpired[resSpell] = true
    set s__Spell_onEndMethod[resSpell] = "ressurection_onRespawn"
    set s__Spell_eff[resSpell] = AddSpecialEffect(ressurection_RESPAWN_WAIT_EFFECT_PATH, s__Spell_x[resSpell], s__Spell_y[resSpell])

    call s__periodicSpell_newWithStruct(resSpell)
    call ShowUnit(target, false)

endfunction

function ressurection_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, ressurection_SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = caster
    set s__Spell_level[spell] = level
    set s__Spell_eff[spell] = AddSpecialEffectTarget(ressurection_EFFECT_PATH, caster, "origin")
    call s__Spell_toUnit(spell, caster , ressurection_SPELL_NAME)
    call addGodShield(caster , caster , 3)

endfunction

function ressurection_stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , ressurection_SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , ressurection_SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function ressurection_unitFilter takes nothing returns boolean
    return isUnitAlly(GetFilterUnit() , lj_unit) and GetUnitAbilityLevel(GetFilterUnit(), ressurection_SPELL_ID) > 0 and s__Spell_isSavedWithUnit(GetFilterUnit() , ressurection_SPELL_NAME)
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
