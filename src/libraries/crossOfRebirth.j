constant integer crossOfRebirth_ITEM_ID = 'IZ01'
constant integer crossOfRebirth_SPELL_ID = 'AZ07'
constant real crossOfRebirth_HEAL = .15
constant real crossOfRebirth_TIME = 4.

function crossOfRebirth_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local item titem = GetHeroItemById(target , crossOfRebirth_ITEM_ID)
    local integer charges = GetItemCharges(titem)

    call BlzSetEventDamage(0.)
    call healUnit(target , target , crossOfRebirth_HEAL , true , false , true)
    call StartUnitAbilityCooldown(target , crossOfRebirth_SPELL_ID , 30)
    if charges == 1 then
        call RemoveItem(titem)
    else
        call SetItemCharges(titem, charges - 1)
    endif
    call setTimedInvul(target , crossOfRebirth_TIME)

endfunction

function crossOfRebirth_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetTriggerUnit(), crossOfRebirth_ITEM_ID) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitAbilityOnCooldown(GetTriggerUnit() , crossOfRebirth_SPELL_ID)
endfunction

function crossOfRebirth_init takes nothing returns nothing
    call addOnAnyDamageTrigger(function crossOfRebirth_actions , function crossOfRebirth_conditions)
endfunction
