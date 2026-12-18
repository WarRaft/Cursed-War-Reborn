constant integer giftItem_ITEM_ID = 'I00O'
constant integer giftItem_GHOST_ID = 'h00I'
constant integer giftItem_STAFF_ID = 'I00P'
integer array giftItem_ITEM_RANDOM
string array giftItem_EFFECT_PATHS
integer giftItem_MAX_ITEM
constant integer giftItem_MAX_GOLD = 100
constant integer giftItem_MIN_GOLD = 40
constant integer giftItem_MAX_EXP = 400
constant integer giftItem_MIN_EXP = 100
constant integer giftItem_DAMAGE_UP = 3
constant real giftItem_HP_UP = 35

function giftItem_ItemsForRandom takes nothing returns nothing
    local integer n = 0

    set giftItem_ITEM_RANDOM[1] = 'I00G'
    set giftItem_ITEM_RANDOM[2] = 'I00H'
    set giftItem_ITEM_RANDOM[3] = 'I00I'
    set giftItem_ITEM_RANDOM[4] = 'I00M'
    set giftItem_ITEM_RANDOM[5] = 'I007'
    set giftItem_ITEM_RANDOM[6] = 'I00L'
    set giftItem_ITEM_RANDOM[7] = 'I006'
    set giftItem_ITEM_RANDOM[8] = 'I008'
    set giftItem_ITEM_RANDOM[9] = 'I009'
    set giftItem_ITEM_RANDOM[10] = 'I00N'
    set giftItem_ITEM_RANDOM[11] = 'I005'

    loop
        exitwhen giftItem_ITEM_RANDOM[n] == null
        set giftItem_MAX_ITEM = giftItem_MAX_ITEM + 1
        set n = n + 1
    endloop
endfunction

function giftItem_onPickup takes nothing returns nothing
    local integer r = GetRandomInt(0, 9)
    local unit u = GetTriggerUnit()
    local player p = GetOwningPlayer(u)
    local integer intRandom
    local integer l = 0
    local item i = GetManipulatedItem()

    if r == 0 then
        set intRandom = GetRandomInt(giftItem_MIN_GOLD, giftItem_MAX_GOLD)
        call createGoldTextTag(p , intRandom , GetUnitX(u) , GetUnitY(u))
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало "+I2S(intRandom)+" золота!")
        call AdjustPlayerStateBJ(intRandom, p, PLAYER_STATE_RESOURCE_GOLD)
    elseif r == 1 then
        set intRandom = GetRandomInt(giftItem_MIN_EXP, giftItem_MAX_EXP)
        call createXpTextTag(p , intRandom , GetUnitX(u) , GetUnitY(u))
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало "+I2S(intRandom)+" опыта!")
        call AddHeroXP(u, intRandom, true)
    elseif r == 2 then
        set intRandom = GetRandomInt(1, 3)
        call createLocalTextTag(p , "Духи старого нового года приветствуют тебя!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! С подарка выпало "+I2S(intRandom)+" призраков старого нового года!")
        loop
            exitwhen l >= intRandom
            call CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), giftItem_GHOST_ID, GetItemX(i), GetItemY(i), GetRandomReal(0., 360.))
            set l = l + 1
        endloop
    elseif r == 3 then
        call createLocalTextTag(p , "Вот невезуха! В подарке один лишь уголь!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! В подарке ничего не было!")
    elseif r == 4 then
        call createLocalTextTag(p , "Вот невезуха! Да у тебя же остался 1% здоровья!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "Вот невезуха! С подарка выпало 1% здоровья у героя!")
        call SetUnitLifePercentBJ(u, 1)
    elseif r == 5 then
        set intRandom = GetRandomInt(1, giftItem_MAX_ITEM)
        call createLocalTextTag(p , "Клондайк какой-то!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпал предмет!")
        call UnitAddItemById(u, giftItem_ITEM_RANDOM[intRandom])
    elseif r == 6 then
        call createLocalTextTag(p , "А ты стал сильнее!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало вечное повышение здоровья на "+I2S(R2I(HP_UP))+" ед. и урона на "+I2S(DAMAGE_UP)+" ед.!")
        call AddUnitMaxLife(u , giftItem_HP_UP)
        call AddUnitBaseDamage(u , giftItem_DAMAGE_UP)
    elseif r == 7 then
        call createLocalTextTag(p , "Кажется какой-то дед обронил!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпал посох Деда Мороза!")
        call UnitAddItemById(u, giftItem_STAFF_ID)
    elseif r == 8 then
        call createLocalTextTag(p , "Теперь и ко врачу не надо!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало полное востанновление здоровья и маны!")
        call SetUnitLifePercentBJ(u, 100)
        call SetUnitManaPercentBJ(u, 100)
    elseif r == 9 then
        set intRandom = GetRandomInt(1, 3)
        call createLocalTextTag(p , "Что за матрешка!" , 0.023 , GetUnitX(u) , GetUnitY(u) , 0 , 150 , 255 , 150 , 255 , 3.0)
        //call DisplayTextToPlayer(p, 0, 0, "С подарка выпало ещё "+I2S(intRandom)+" подарка!")
        loop
            exitwhen l >= intRandom
            call CreateItem(giftItem_ITEM_ID, GetUnitX(u), GetUnitY(u))
            set l = l + 1
        endloop
    endif

    call instantEffectTarget(giftItem_EFFECT_PATHS[r] , u , "origin" , 1.)

endfunction

function giftItem_checkItem takes nothing returns boolean
    return GetItemTypeId(GetManipulatedItem()) == giftItem_ITEM_ID
endfunction

function giftItem_init takes nothing returns nothing
    local integer n = 0

    call addItemPickupTrigger(function giftItem_onPickup , function giftItem_checkItem)

    set giftItem_ITEM_RANDOM[1] = 'I00G'
    set giftItem_ITEM_RANDOM[2] = 'I00H'
    set giftItem_ITEM_RANDOM[3] = 'I00I'
    set giftItem_ITEM_RANDOM[4] = 'I00M'
    set giftItem_ITEM_RANDOM[5] = 'I007'
    set giftItem_ITEM_RANDOM[6] = 'I00L'
    set giftItem_ITEM_RANDOM[7] = 'I006'
    set giftItem_ITEM_RANDOM[8] = 'I008'
    set giftItem_ITEM_RANDOM[9] = 'I009'
    set giftItem_ITEM_RANDOM[10] = 'I00N'
    set giftItem_ITEM_RANDOM[11] = 'I005'

    set giftItem_EFFECT_PATHS[0] = "UI\\Feedback\\GoldCredit\\GoldCredit.mdl"
    set giftItem_EFFECT_PATHS[1] = "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl"
    set giftItem_EFFECT_PATHS[2] = "Objects\\Spawnmodels\\Undead\\UndeadDissipate\\UndeadDissipate.mdl"
    set giftItem_EFFECT_PATHS[3] = "Abilities\\Spells\\Other\\Silence\\SilenceAreaBirth.mdl"
    set giftItem_EFFECT_PATHS[4] = "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl"
    set giftItem_EFFECT_PATHS[5] = "Abilities\\Spells\\Items\\AIem\\AIemTarget.mdl"
    set giftItem_EFFECT_PATHS[6] = "Abilities\\Spells\\Items\\AIlm\\AIlmTarget.mdl"
    set giftItem_EFFECT_PATHS[7] = "Abilities\\Spells\\Human\\Polymorph\\PolyMorphDoneGround.mdl"
    set giftItem_EFFECT_PATHS[8] = "Abilities\\Spells\\Items\\AIre\\AIreTarget.mdl"
    set giftItem_EFFECT_PATHS[9] = "Abilities\\Spells\\Human\\FlakCannons\\FlakTarget.mdl"

    loop
        exitwhen giftItem_ITEM_RANDOM[n] == null
        set giftItem_MAX_ITEM = giftItem_MAX_ITEM + 1
        set n = n + 1
    endloop
endfunction
