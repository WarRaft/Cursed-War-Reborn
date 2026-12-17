constant integer crossOfRebirth___ITEM_ID = 'IZ01'
constant integer crossOfRebirth___SPELL_ID = 'AZ07'
constant real crossOfRebirth___HEAL = .15
constant real crossOfRebirth___TIME = 4.

function crossOfRebirth___actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local item titem = GetHeroItemById(target , crossOfRebirth___ITEM_ID)
    local integer charges = GetItemCharges(titem)

    call BlzSetEventDamage(0.)
    call healUnit(target , target , crossOfRebirth___HEAL , true , false , true)
    call StartUnitAbilityCooldown(target , crossOfRebirth___SPELL_ID , 30)
    if charges == 1 then
        call RemoveItem(titem)
    else
        call SetItemCharges(titem, charges - 1)
    endif
    call setTimedInvul(target , crossOfRebirth___TIME)

endfunction

function crossOfRebirth___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetTriggerUnit(), crossOfRebirth___ITEM_ID) and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and not IsUnitAbilityOnCooldown(GetTriggerUnit() , crossOfRebirth___SPELL_ID)
endfunction

function crossOfRebirth___init takes nothing returns nothing
    call addOnAnyDamageTrigger(function crossOfRebirth___actions , function crossOfRebirth___conditions)
endfunction
