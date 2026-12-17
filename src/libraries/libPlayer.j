function getOwner takes unit target returns player
    return GetOwningPlayer(target)
endfunction

function getOwnerId takes unit target returns integer
    return GetPlayerId(GetOwningPlayer(target))
endfunction

function getPlayerGold takes integer targetId returns integer
    return GetPlayerState(Player(targetId), PLAYER_STATE_RESOURCE_GOLD)
endfunction

function getStartLocX takes player target returns real
    return GetStartLocationX(GetPlayerStartLocation(target))
endfunction

function getStartLocY takes player target returns real
    return GetStartLocationY(GetPlayerStartLocation(target))
endfunction

function getTriggerUnitOwner takes nothing returns player
    return GetOwningPlayer(GetTriggerUnit())
endfunction

function isNeutral takes player target returns boolean
    return target == Player(PLAYER_NEUTRAL_PASSIVE)
endfunction

function isAlly takes player caster, player target returns boolean
    return IsPlayerAlly(caster, target) and not isNeutral(caster) and not isNeutral(target)
endfunction

function isPlayerHasGold takes integer targetId, integer value returns boolean
    return GetPlayerState(Player(targetId), PLAYER_STATE_RESOURCE_GOLD) >= value
endfunction

function playerAddGold takes player target, integer value returns nothing
    call AdjustPlayerStateBJ(value, target, PLAYER_STATE_RESOURCE_GOLD)
endfunction
