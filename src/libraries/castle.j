function castle___init takes nothing returns nothing
    call s__Signal_connect(castleReceiveDamageAtLowHP, "castle_onLowHpDamage")
endfunction

function castle_onLowHpDamage takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(lj_unit))
    // ping on minimap
    // CastAbilityPosition
    // CastAbilityBasic
    //CastAbilityPosition takes integer aid, unit source, real targX, real targY 

    call PingMinimap(GetUnitX(lj_unit), GetUnitY(lj_unit), 1.)

    if s__User_isUltimateUsed[user] then
        return
    endif
    set s__User_isUltimateUsed[user] = true

    if s__User_raceId[user] == ALLIANCE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == HORDE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == UNDEAD_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == NIGHTELF_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif s__User_raceId[user] == DEMON_ID then
        call CastAbilityTargetGround('A03N' , lj_unit , 1 , GetUnitX(lj_unit) , GetUnitY(lj_unit) , true)
        call StartUnitAbilityCooldown(lj_unit , 'A03N' , 30)
    endif
endfunction
