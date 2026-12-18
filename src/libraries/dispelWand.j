constant integer dispelWand_SPELL_ID = 'A019'
constant integer dispelWand_SPELL_ID_2 = 'A03C'
constant integer dispelWand_SPELL_ID_3 = 'A03D'
constant real dispelWand_RANGE = 250.
constant real dispelWand_RANGE_2 = 500.
constant real dispelWand_RANGE_3 = 350.

function dispelWand_actions takes nothing returns nothing
    local real x = GetSpellTargetX()
    local real y = GetSpellTargetY()

    local group g = CreateGroup()
    local unit dummy

    if GetSpellAbilityId() == dispelWand_SPELL_ID then
        call GroupEnumUnitsInRange(g, x, y, dispelWand_RANGE, null)
    elseif GetSpellAbilityId() == dispelWand_SPELL_ID_2 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand_RANGE_2, null)
    elseif GetSpellAbilityId() == dispelWand_SPELL_ID_3 then
        call GroupEnumUnitsInRange(g, x, y, dispelWand_RANGE_3, null)
    endif

    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null
        call s__periodicSpell_dispelAll(dummy)
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)

endfunction

function dispelWand_conditions takes nothing returns boolean
    return GetSpellAbilityId() == dispelWand_SPELL_ID or GetSpellAbilityId() == dispelWand_SPELL_ID_2 or GetSpellAbilityId() == dispelWand_SPELL_ID_3
endfunction

function dispelWand_init takes nothing returns nothing
    call addCastTrigger(function dispelWand_actions , function dispelWand_conditions)
endfunction
