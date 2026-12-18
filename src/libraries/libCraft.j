integer array libCraft_CRAFTS
integer libCraft_CRAFT_COUNTER = 0
integer array libCraft_ITEMS

function libCraft_setCraft takes integer craftId, integer ing1, integer ing2, integer ing3, integer ing4, integer ing5, integer ing6 returns nothing
    set libCraft_CRAFTS[libCraft_CRAFT_COUNTER] = craftId
    set libCraft_CRAFT_COUNTER = libCraft_CRAFT_COUNTER + 1
    call SaveInteger(hash, craftId, StringHash("Craft_ing1"), ing1)
    call SaveInteger(hash, craftId, StringHash("Craft_ing2"), ing2)
    call SaveInteger(hash, craftId, StringHash("Craft_ing3"), ing3)
    call SaveInteger(hash, craftId, StringHash("Craft_ing4"), ing4)
    call SaveInteger(hash, craftId, StringHash("Craft_ing5"), ing5)
    call SaveInteger(hash, craftId, StringHash("Craft_ing6"), ing6)
endfunction

function libCraft_initCraft takes integer craftId, integer ing1, integer ing2, integer ing3, integer ing4, integer ing5, integer ing6 returns nothing
    call libCraft_setCraft(craftId , ing1 , ing2 , ing3 , ing4 , ing5 , ing6)
endfunction

// ==================== ПРЕДМЕТЫ ==================
function libCraft_initItems takes nothing returns nothing
    // крафт итема: 1 - скрафченный итем, 2,3,4,5,6,7 - ингредиенты
    call libCraft_setCraft('I00D' , 'I005' , 'I00B' , 0 , 0 , 0 , 0) // Таларии
    call libCraft_setCraft('I00E' , 'I00C' , 'I009' , 0 , 0 , 0 , 0) // Плащ очищения
    call libCraft_setCraft('I00J' , 'I00I' , 'I00H' , 'I00G' , 0 , 0 , 0) // Ключ Трех Лун
endfunction

function libCraft_setHeroCrafting takes unit target, boolean value returns nothing
    call SaveBoolean(hash, GetHandleId(target), StringHash("libBuy_isCrafting"), value)
endfunction

function libCraft_isHeroCrafting takes unit target returns boolean
    return LoadBoolean(hash, GetHandleId(target), StringHash("libBuy_isCrafting"))
endfunction

function libCraft_getCraftIngredient takes integer craftId, integer index returns integer
    return LoadInteger(hash, craftId, StringHash("Craft_ing" + I2S(index)))
endfunction

function heroHasItemById takes unit target, integer itemId returns boolean
    return GetHeroItemById(target , itemId) != null
endfunction

function removeHeroItemById takes unit target, integer itemId returns nothing
    local item slotItem = GetHeroItemById(target , itemId)
    call RemoveItem(slotItem)
endfunction

function libCraft_craftItem takes unit target, integer craftIndex returns nothing
    call UnitAddItemById(target, libCraft_CRAFTS[craftIndex])
endfunction

function libCraft_clearCollectedItems takes nothing returns nothing
    local integer i = 1

    loop
        exitwhen i > 6
        set libCraft_ITEMS[i] = 0
        set i = i + 1
    endloop
endfunction

function libCraft_returnHeroItems takes unit target returns nothing
    local integer index = 1

    loop
        exitwhen index > 6
        call UnitAddItemById(target, libCraft_ITEMS[index])
        set index = index + 1
    endloop
endfunction

function libCraft_hasCraftIngredients takes unit target, integer craftId returns boolean
    local integer index = 1
    local integer ingId = 0

    loop
        exitwhen index > 6
        set ingId = libCraft_getCraftIngredient(craftId , index)

        if ingId != 0 then
            if heroHasItemById(target , ingId) then
                call removeHeroItemById(target , ingId)
                set libCraft_ITEMS[index] = ingId
            else
                set libCraft_ITEMS[index] = 0
                call libCraft_returnHeroItems(target)
                call libCraft_clearCollectedItems()
                return false
            endif
        endif

        set index = index + 1
    endloop

    call libCraft_clearCollectedItems()

    return true
endfunction

function libCraft_craftItemConditions takes nothing returns boolean
    return not libCraft_isHeroCrafting(GetTriggerUnit())
endfunction

function libCraft_craftItemActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local integer craftIndex = 0

    call libCraft_setHeroCrafting(target , true)

    loop
        exitwhen craftIndex > libCraft_CRAFT_COUNTER

        if libCraft_hasCraftIngredients(target , libCraft_CRAFTS[craftIndex]) then
            call libCraft_craftItem(target , craftIndex)
            set craftIndex = libCraft_CRAFT_COUNTER * 2
        endif

        set craftIndex = craftIndex + 1
    endloop

    call libCraft_setHeroCrafting(target , false)

endfunction

function libCraft_init takes nothing returns nothing
    local trigger craftTrig = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(craftTrig, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    call TriggerAddCondition(craftTrig, Condition(function libCraft_craftItemConditions))
    call TriggerAddAction(craftTrig, function libCraft_craftItemActions)

    call libCraft_initItems()
endfunction

function GetHeroItemById takes unit target, integer itemId returns item
    local integer index = 0
    local item slotItem = null

    loop
        exitwhen index > 5
        set slotItem = UnitItemInSlot(target, index)
        if slotItem != null and GetItemTypeId(slotItem) == itemId then
            return slotItem
        endif
        set index = index + 1
    endloop

    return null
endfunction

function dropHeroItemById takes unit target, integer itemId returns item
    local item slotItem = GetHeroItemById(target , itemId)
    call UnitDropItemPoint(target, slotItem, GetUnitX(target), GetUnitY(target))
    return slotItem
endfunction
