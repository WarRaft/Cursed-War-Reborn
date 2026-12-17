constant integer ressurection___SPELL_ID = 'A00N'
constant string ressurection___SPELL_NAME = "ressurection"
constant integer ressurection___ARMOR_START_BUFF = 1
constant integer ressurection___ARMOR_PER_LEVEL = 1
constant real ressurection___RANGE = 600.
constant real ressurection___RESPAWN_TIME = 3.
constant string ressurection___RESPAWN_EFFECT_PATH = "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl"
constant string ressurection___RESPAWN_WAIT_EFFECT_PATH = "Abilities\\Spells\\Orc\\Reincarnation\\ReincarnationTarget.mdl"
constant string ressurection___EFFECT_PATH = "Abilities\\Spells\\Orc\\Voodoo\\VoodooAura.mdl"

function ressurection_onRespawn takes nothing returns nothing
    local integer ps = s__periodicSpell_structFromTimer(bj_timer)
    local unit target = CreateUnit(s__Spell_owner[s__periodicSpell_spellStruct[ps]], s__Spell_unitId[s__periodicSpell_spellStruct[ps]], s__Spell_x[s__periodicSpell_spellStruct[ps]], s__Spell_y[s__periodicSpell_spellStruct[ps]], 270.)
    local integer user = sc__User_get(getOwnerId(s__Spell_caster[s__periodicSpell_spellStruct[ps]]))

    local integer level = s__Spell_level[s__periodicSpell_spellStruct[ps]]
    local integer armor = ressurection___ARMOR_START_BUFF + ressurection___ARMOR_PER_LEVEL * level

    call instantEffectTarget(ressurection___RESPAWN_EFFECT_PATH , target , "origin" , 1.)
    call addGodShield(s__Spell_caster[s__periodicSpell_spellStruct[ps]] , target , armor)

    if s__User_hasSoloHero(user) then
        call SetUnitMaxLife(target , GetUnitState(target, UNIT_STATE_MAX_LIFE) + 250.)
        call SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_MAX_LIFE))
    endif

    set ps = 0
endfunction

function ressurection___onDeathActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(lj_unit , ressurection___SPELL_NAME)
    local integer resSpell = s__Spell_make()

    set s__Spell_caster[resSpell] = s__Spell_caster[spell]
    set s__Spell_level[resSpell] = s__Spell_level[spell]
    set s__Spell_owner[resSpell] = GetOwningPlayer(target)
    set s__Spell_x[resSpell] = GetUnitX(target)
    set s__Spell_y[resSpell] = GetUnitY(target)
    set s__Spell_unitId[resSpell] = GetUnitTypeId(target)
    set s__Spell_time[resSpell] = ressurection___RESPAWN_TIME
    set s__Spell_periodic[resSpell] = ressurection___RESPAWN_TIME
    set s__Spell_isExpired[resSpell] = true
    set s__Spell_onEndMethod[resSpell] = "ressurection_onRespawn"
    set s__Spell_eff[resSpell] = AddSpecialEffect(ressurection___RESPAWN_WAIT_EFFECT_PATH, s__Spell_x[resSpell], s__Spell_y[resSpell])

    call s__periodicSpell_newWithStruct(resSpell)
    call ShowUnit(target, false)

endfunction

function ressurection___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer level = GetUnitAbilityLevel(caster, ressurection___SPELL_ID)
    local integer spell = s__Spell_make()

    set s__Spell_caster[spell] = caster
    set s__Spell_level[spell] = level
    set s__Spell_eff[spell] = AddSpecialEffectTarget(ressurection___EFFECT_PATH, caster, "origin")
    call s__Spell_toUnit(spell, caster , ressurection___SPELL_NAME)
    call addGodShield(caster , caster , 3)

endfunction

function ressurection___stopActions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(caster , ressurection___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, caster , ressurection___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

endfunction

//===========================================================================
function ressurection___unitFilter takes nothing returns boolean
    return isUnitAlly(GetFilterUnit() , lj_unit) and GetUnitAbilityLevel(GetFilterUnit(), ressurection___SPELL_ID) > 0 and s__Spell_isSavedWithUnit(GetFilterUnit() , ressurection___SPELL_NAME)
endfunction

function ressurection___onDeathConditions takes nothing returns boolean
    local boolean result = false
    local unit hero = null

    set lj_unit = GetTriggerUnit()
    set hero = pickFirstUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , ressurection___RANGE , Filter(function ressurection___unitFilter))

    set result = hero != null and not IsUnitType(lj_unit, UNIT_TYPE_HERO) and not IsUnitType(lj_unit, UNIT_TYPE_SUMMONED) and not IsUnitType(lj_unit, UNIT_TYPE_STRUCTURE) and not isUnitElite(GetUnitTypeId(lj_unit))
    set lj_unit = hero

    return result
endfunction

function ressurection___conditions takes nothing returns boolean
    return GetSpellAbilityId() == ressurection___SPELL_ID
endfunction

function ressurection___init takes nothing returns nothing
    call addStartCastTrigger(function ressurection___actions , function ressurection___conditions)
    call addFinishCastTrigger(function ressurection___stopActions , function ressurection___conditions)
    call addCancelCastTrigger(function ressurection___stopActions , function ressurection___conditions)
    call addDeathTrigger(function ressurection___onDeathActions , function ressurection___onDeathConditions)
endfunction
