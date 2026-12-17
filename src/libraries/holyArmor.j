constant real holyArmor___CHANCE_PER_LEVEL = 0.05
constant real holyArmor___MIN_CHANCE = 0.05
constant real holyArmor___SPELL_TIME = 5.
constant real holyArmor___HEAL_COEF = 0.2
constant trigger HOLY_ARMOR_ON_DAMAGE_TRIGGER = CreateTrigger()

function holyArmor_actions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    call sc__User_get(getOwnerId(getHolyArmorBuffOwner(target)))



    call healUnit(target , target , holyArmor___HEAL_COEF , true , false , true)
    call setTimedInvul(target , holyArmor___SPELL_TIME)

endfunction

function holyArmor___conditions takes nothing returns boolean
    local integer level = getHolyArmorBuffLevel(GetTriggerUnit())
    local integer user = sc__User_get(getOwnerId(getHolyArmorBuffOwner(GetTriggerUnit())))
    local real chance = holyArmor___MIN_CHANCE + holyArmor___CHANCE_PER_LEVEL * level

    if s__User_hasSoloHero(user) then
        set chance = chance * 1.5
    endif

    return level > 0 and isDamageCritical(GetTriggerUnit() , GetEventDamage()) and Chance(chance) and not isUnitElite(GetUnitTypeId(GetTriggerUnit()))
endfunction

function holyArmor___init takes nothing returns nothing
    call TriggerAddCondition(HOLY_ARMOR_ON_DAMAGE_TRIGGER, Condition(function holyArmor___conditions))
    call TriggerAddAction(HOLY_ARMOR_ON_DAMAGE_TRIGGER, function holyArmor_actions)
    call onAnyDamageEvent(HOLY_ARMOR_ON_DAMAGE_TRIGGER)
endfunction
