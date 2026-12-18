constant integer godShield_SPELL_ID = 'A00I'
constant integer godShield_TARGETS_PER_LEVEL = 3
constant integer godShield_ARMOR = 5
constant real godShield_RANGE = 350.
constant string godShield_EFFECT_PATH = "Alliance\\Effect\\RighteousGuard.mdx"
constant string godShield_SPELL_NAME = "godShield"

function godShield_onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local Spell spell = periodicSpell.fromUnit(target, godShield_SPELL_NAME)

    set spell.armor = spell.armor - 1
    call BlzSetEventDamage(0.)
    if spell.armor <= 0 then
        call spell.deleteStructWithUnit(spell.target, godShield_SPELL_NAME)
        call spell.destroy()
    endif

    set spell = 0
endfunction

function godShield_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()
    local User user = User.get(getOwnerId(caster))
    local integer level = GetUnitAbilityLevel(caster, godShield_SPELL_ID)
    local group g = CreateGroup()
    local integer counter = 0
    local boolexpr filter
    local unit dummy

    local integer maxCount = level * godShield_TARGETS_PER_LEVEL
    local integer armor = godShield_ARMOR
    local real range = godShield_RANGE

    if user.hasSoloHero() then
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

function godShield_onDeathActions takes nothing returns nothing
    local Spell spell = periodicSpell.fromUnit(GetTriggerUnit(), godShield_SPELL_NAME)

    call spell.deleteStructWithUnit(GetTriggerUnit(), godShield_SPELL_NAME)
    call spell.destroy()

    set spell = 0
endfunction

//===========================================================================
function godShield_onDeathConditions takes nothing returns boolean
    return isUnitHasGodShield(GetTriggerUnit())
endfunction

function godShield_onDamageConditions takes nothing returns boolean
    return Spell.isSavedWithUnit(GetTriggerUnit(), godShield_SPELL_NAME) and GetEventDamage() >= 5.
endfunction

function godShield_conditions takes nothing returns boolean
    return GetSpellAbilityId() == godShield_SPELL_ID
endfunction

function godShield_init takes nothing returns nothing
    call addCastTrigger(function godShield_actions , function godShield_conditions)
    call addOnAnyDamageTrigger(function godShield_onDamageActions , function godShield_onDamageConditions)
    call addDeathTrigger(function godShield_onDeathActions , function godShield_onDeathConditions)
endfunction

function addGodShield takes unit caster, unit target, integer armor returns nothing
    local Spell spell = periodicSpell.fromUnit(target, godShield_SPELL_NAME)

    if spell == 0 then
        set spell = Spell.make()
        set spell.caster = caster
        set spell.target = target
        set spell.armor = armor
        set spell.eff = AddSpecialEffectTarget(godShield_EFFECT_PATH, target, "origin")
        call spell.toUnit(target, godShield_SPELL_NAME)
    else
        set spell.armor = spell.armor + armor
    endif

    set spell = 0
endfunction

function destroyGodShield takes unit target returns nothing
    local Spell spell = periodicSpell.fromUnit(target, godShield_SPELL_NAME)

    if spell != 0 then
        call spell.deleteStructWithUnit(spell.target, godShield_SPELL_NAME)
        call spell.destroy()
    endif
endfunction

function isUnitHasGodShield takes unit target returns boolean
    local Spell spell = periodicSpell.fromUnit(target, godShield_SPELL_NAME)

    if spell != 0 and spell.armor > 0 then
        return true
    endif
    return false
endfunction
