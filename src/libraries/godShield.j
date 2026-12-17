constant integer godShield___SPELL_ID = 'A00I'
constant integer godShield___TARGETS_PER_LEVEL = 3
constant integer godShield___ARMOR = 5
constant real godShield___RANGE = 350.
constant string godShield___EFFECT_PATH = "Alliance\\Effect\\RighteousGuard.mdx"
constant string godShield___SPELL_NAME = "godShield"

function godShield___onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    set s__Spell_armor[spell] = s__Spell_armor[spell] - 1
    call BlzSetEventDamage(0.)
    if s__Spell_armor[spell] <= 0 then
        call s__Spell_deleteStructWithUnit(spell, s__Spell_target[spell] , godShield___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif

    set spell = 0
endfunction

function godShield___actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, godShield___SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    local integer maxCount = level * godShield___TARGETS_PER_LEVEL
    local integer armor = godShield___ARMOR
    local real range = godShield___RANGE

    if s__User_hasSoloHero(user) then
        set maxCount = maxCount + 3
        set range = range + 200.
    endif

    set lj_unit = caster
    set filter = Filter(function allyLifeFilter)
    call addGodShield(caster , caster , armor)

    call GroupEnumUnitsInRange(g, GetUnitX(caster), GetUnitY(caster), range, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or counter >= maxCount

        call addGodShield(caster , dummy , armor)
        set counter = counter + 1

        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function godShield___onDeathActions takes nothing returns nothing
    local integer spell = s__periodicSpell_fromUnit(GetTriggerUnit() , godShield___SPELL_NAME)

    call s__Spell_deleteStructWithUnit(spell, GetTriggerUnit() , godShield___SPELL_NAME)
    call s__Spell_destroy(spell)

    set spell = 0
endfunction

//===========================================================================
function godShield___onDeathConditions takes nothing returns boolean
    return isUnitHasGodShield(GetTriggerUnit())
endfunction

function godShield___onDamageConditions takes nothing returns boolean
    return s__Spell_isSavedWithUnit(GetTriggerUnit() , godShield___SPELL_NAME) and GetEventDamage() >= 5.
endfunction

function godShield___conditions takes nothing returns boolean
    return GetSpellAbilityId() == godShield___SPELL_ID
endfunction

function godShield___init takes nothing returns nothing
    call addCastTrigger(function godShield___actions , function godShield___conditions)
    call addOnAnyDamageTrigger(function godShield___onDamageActions , function godShield___onDamageConditions)
    call addDeathTrigger(function godShield___onDeathActions , function godShield___onDeathConditions)
endfunction

function addGodShield takes unit caster, unit target, integer armor returns nothing
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell == 0 then
        set spell = s__Spell_make()
        set s__Spell_caster[spell] = caster
        set s__Spell_target[spell] = target
        set s__Spell_armor[spell] = armor
        set s__Spell_eff[spell] = AddSpecialEffectTarget(godShield___EFFECT_PATH, target, "origin")
        call s__Spell_toUnit(spell, target , godShield___SPELL_NAME)
    else
        set s__Spell_armor[spell] = s__Spell_armor[spell] + armor
    endif

    set spell = 0
endfunction

function destroyGodShield takes unit target returns nothing
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell != 0 then
        call s__Spell_deleteStructWithUnit(spell, s__Spell_target[spell] , godShield___SPELL_NAME)
        call s__Spell_destroy(spell)
    endif
endfunction

function isUnitHasGodShield takes unit target returns boolean
    local integer spell = s__periodicSpell_fromUnit(target , godShield___SPELL_NAME)

    if spell != 0 and s__Spell_armor[spell] > 0 then
        return true
    endif
    return false
endfunction
