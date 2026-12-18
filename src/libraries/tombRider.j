constant integer tombRider_SPELL_ID = 'A037'

function getHeroItemBySlotId takes unit target, integer slotId returns item
    local integer index = 0
    local item slotItem = null

    loop
        exitwhen index > 5
        set slotItem = UnitItemInSlot(target, index)
        if slotItem != null and index == slotId then
            return slotItem
        endif
        set index = index + 1
    endloop

    return null
endfunction

function tombRider_spellActions takes nothing returns nothing
    call UnitAddItemById(GetTriggerUnit(), GetItemTypeId(getHeroItemBySlotId(GetSpellTargetUnit() , 0)))
endfunction

function tombRider_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == tombRider_SPELL_ID
endfunction

function tombRider_init takes nothing returns nothing
    call addCastTrigger(function tombRider_spellActions , function tombRider_spellConditions)
endfunction
