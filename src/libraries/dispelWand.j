constant integer dispelWand__SPELL_ID = 'A019'
constant integer dispelWand__SPELL_ID_2 = 'A03C'
constant integer dispelWand__SPELL_ID_3 = 'A03D'
constant real dispelWand__RANGE = 250.
constant real dispelWand__RANGE_2 = 500.
constant real dispelWand__RANGE_3 = 350.

function dispelWand__actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()

    local group g = CreateGroup()
    local unit dummy

    if GetSpellAbilityId() == dispelWand__SPELL_ID then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE, null)
    elseif GetSpellAbilityId() == dispelWand__SPELL_ID_2 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE_2, null)
    elseif GetSpellAbilityId() == dispelWand__SPELL_ID_3 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand__RANGE_3, null)
    endif

    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call s__periodicSpell_dispelAll(dummy)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function dispelWand__conditions takes nothing returns boolean
    return GetSpellAbilityId() == dispelWand__SPELL_ID or GetSpellAbilityId() == dispelWand__SPELL_ID_2 or GetSpellAbilityId() == dispelWand__SPELL_ID_3
endfunction

function dispelWand__init takes nothing returns nothing
    call addCastTrigger(function dispelWand__actions , function dispelWand__conditions)
endfunction
