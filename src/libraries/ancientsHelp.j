constant integer ancientsHelp___SPELL_ID = 'A00Y'
constant real ancientsHelp___RANGE = 450.
constant string ancientsHelp___EFFECT_PATH = "Abilities\\Spells\\Orc\\AncestralSpirit\\AncestralSpiritCaster.mdl"

function ancientsHelp___actions takes nothing returns nothing
    local boolexpr filter

    set lj_unit = GetTriggerUnit()
    set filter = Filter(function allyDeadOrganicNoHeroFilter)
    set lj_unit = pickRandomUnitInRange(GetUnitX(lj_unit) , GetUnitY(lj_unit) , ancientsHelp___RANGE , filter)
    if lj_unit != null then
        set lj_unit = reviveUnit(lj_unit , ancientsHelp___EFFECT_PATH)
        call SetUnitState(lj_unit, UNIT_STATE_MANA, 0.)
        call setUnitHealth(lj_unit , GetUnitState(lj_unit, UNIT_STATE_LIFE) * 0.5)
    else
        call TriggerSleepAction(0.)
        call addUnitMana(GetTriggerUnit() , 100.)
        call SetUnitAbilityCooldown(GetTriggerUnit() , ancientsHelp___SPELL_ID , - 1. , "")
    endif

    call DestroyBoolExpr(filter)
endfunction

//===========================================================================
function ancientsHelp___conditions takes nothing returns boolean
    return GetSpellAbilityId() == ancientsHelp___SPELL_ID
endfunction

function ancientsHelp___init takes nothing returns nothing
    call addCastTrigger(function ancientsHelp___actions , function ancientsHelp___conditions)
endfunction
