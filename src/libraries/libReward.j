constant real GOLD_AURA_GOLD_COEF = 0.55
constant integer libReward_SUMMON_GOLD_REWARD = 2
constant integer libReward_SUMMON_XP_REWARD = 6
constant integer libReward_UNIT_GOLD_REWARD = 7
constant integer libReward_UNIT_XP_REWARD = 18
constant integer libReward_BUILD_GOLD_REWARD = 25
constant integer libReward_BUILD_XP_REWARD = 80
constant integer libReward_HERO_GOLD_REWARD_PER_LEVEL = 10
constant integer libReward_HERO_XP_REWARD_PER_LEVEL = 30
constant integer libReward_ELITE_GOLD_REWARD = 14
constant integer libReward_ELITE_XP_REWARD = 36
constant real libReward_TEAM_XP_RANGE = 1200
constant real libReward_TEAM_XP_COEF = 0.3
constant real libReward_BUILD_KILLER_GOLD_COEF = 1.1
constant real libReward_BUILD_KILLER_XP_COEF = 1.1
constant real libReward_GOLD_DIGGER_LEVEL_BUFF = 0.2
constant real libReward_SOLO_HERO_XP_BUFF = 1.
constant real libReward_SOLO_HERO_GOLD_BUFF = 0.5
constant real libReward_TEAMPLAY_COEF = 1.
constant real libReward_TEAMPLAY_RANGE = 999999999.
constant real libReward_BOOKWORM_BUFF = 1.4
constant real libReward_HEROIZM_XP_BUFF = 1.15

function goldAuraOwnerFilter takes nothing returns boolean
    local integer level = GetUnitAbilityLevel(GetFilterUnit(), goldAura_SPELL_ID)
    local boolean result = level > lj_int and not isUnitAlly(lj_unit , GetFilterUnit())
    set lj_int = level
    return result
endfunction

function getGoldAuraBuffOwner takes unit target returns unit
    local boolexpr filter

    set lj_int = 0
    set lj_unit = target
    set filter = Filter(function goldAuraOwnerFilter)
    set lj_unit = pickFirstUnitInRange(GetUnitX(target) , GetUnitY(target) , 600. , filter)

    call DestroyBoolExpr(filter)

    return lj_unit
endfunction

function getGoldAuraBuffLevel takes unit target returns integer
    if GetUnitAbilityLevel(target, goldAura_BUFF_ID) == 0 then
        return 0
    endif

    return GetUnitAbilityLevel(getGoldAuraBuffOwner(target), goldAura_SPELL_ID)
endfunction

function hasGoldAuraBuff takes unit target returns boolean
    return getGoldAuraBuffLevel(target) > 0
endfunction

function hasHeroizm takes player target returns boolean
    return GetPlayerTechCount(target, libGrades_HEROIZM_ID, true) > 0
endfunction

function libReward_teamShareXp takes player owner, real xp, real x, real y returns nothing
    local integer user = sc__User_get(GetPlayerId(owner))
    local real range = libReward_TEAM_XP_RANGE
    local real coef = libReward_TEAM_XP_COEF
    local integer i = 0

    if s__User_hasTeamPlay(user) then
        set range = libReward_TEAMPLAY_RANGE
        set coef = libReward_TEAMPLAY_COEF
    endif

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if owner != Player(i) and isAlly(owner , Player(i)) then
            if distanceBetweenPoints(x , y , GetUnitX(s__User_hero[user]) , GetUnitY(s__User_hero[user])) <= range then
                call AddHeroXP(s__User_hero[user], R2I(xp * coef), true)
                call createXpTextTag(s__User_playerObj[user] , R2I(xp * coef) , GetUnitX(s__User_hero[user]) , GetUnitY(s__User_hero[user]))
            endif
        endif
        set i = i + 1
    endloop
endfunction

function libReward_onUnitDie takes nothing returns nothing
    local unit killer = GetKillingUnit()
    local unit target = GetTriggerUnit()
    local integer user = sc__User_get(getOwnerId(killer))
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local integer gold = 0
    local integer xp = 0

    if IsUnitType(target, UNIT_TYPE_SUMMONED) then
        set gold = libReward_SUMMON_GOLD_REWARD
        set xp = libReward_SUMMON_XP_REWARD
    elseif isUnitElite(GetUnitTypeId(target)) then
        set gold = libReward_ELITE_GOLD_REWARD
        set xp = libReward_ELITE_XP_REWARD
    elseif IsUnitType(target, UNIT_TYPE_STRUCTURE) then
        set gold = libReward_BUILD_GOLD_REWARD
        set xp = libReward_BUILD_XP_REWARD
    elseif IsUnitType(target, UNIT_TYPE_HERO) then
        set gold = libReward_HERO_GOLD_REWARD_PER_LEVEL * GetHeroLevel(target)
        set xp = libReward_HERO_XP_REWARD_PER_LEVEL * GetHeroLevel(target)
    else
        set gold = libReward_UNIT_GOLD_REWARD
        set xp = libReward_UNIT_XP_REWARD
    endif

    if IsUnitType(killer, UNIT_TYPE_STRUCTURE) then
        set gold = R2I(gold * libReward_BUILD_KILLER_GOLD_COEF)
        set xp = R2I(xp * libReward_BUILD_KILLER_XP_COEF)
    endif

    if hasGoldAuraBuff(killer) then
        set gold = R2I(gold * GOLD_AURA_GOLD_COEF)
    endif

    set gold = gold + R2I(gold * ( GetPlayerTechCount(s__User_playerObj[user], libGrades_GOLD_DIGGER_ID, true) * libReward_GOLD_DIGGER_LEVEL_BUFF ))

    if s__User_hasSoloHero(user) then
        set gold = gold + R2I(gold * libReward_SOLO_HERO_GOLD_BUFF)
        set xp = xp + R2I(xp * libReward_SOLO_HERO_XP_BUFF)
    endif

    if s__User_hasBookWorm(user) then
        set xp = xp + R2I(xp * libReward_BOOKWORM_BUFF)
    endif

    if hasHeroizm(s__User_playerObj[user]) then
        set xp = R2I(xp * libReward_HEROIZM_XP_BUFF)
    endif

    call createGoldTextTag(s__User_playerObj[user] , gold , x , y)
    call createXpTextTag(s__User_playerObj[user] , xp , x + 75 , y)
    call AdjustPlayerStateBJ(gold, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
    call AddHeroXP(s__User_hero[user], xp, true)
    call libReward_teamShareXp(s__User_playerObj[user] , xp , x , y)

endfunction

function libReward_checkUnit takes nothing returns boolean
    return GetKillingUnit() != null and GetTriggerUnit() != null and IsUnitEnemy(GetTriggerUnit(), GetOwningPlayer(GetKillingUnit()))
endfunction

function libReward_init takes nothing returns nothing
    local trigger t = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_UNIT_DEATH)
    call TriggerAddCondition(t, Condition(function libReward_checkUnit))
    call TriggerAddAction(t, function libReward_onUnitDie)
endfunction
