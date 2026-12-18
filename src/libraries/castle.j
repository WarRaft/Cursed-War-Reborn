function castle_init takes nothing returns nothing
    call s__Signal_connect(castleReceiveDamageAtLowHP, "castle_onLowHpDamage")
endfunction

function castle_onLowHpDamage takes nothing returns nothing
    local User user = User.get(getOwnerId(lj_unit))
    // ping on minimap
    // CastAbilityPosition
    // CastAbilityBasic
    //CastAbilityPosition takes integer aid, unit source, real targX, real targY 

    call PingMinimap(GetUnitX(lj_unit), GetUnitY(lj_unit), 1.)

    if user.isUltimateUsed then
        return
    endif
    set user.isUltimateUsed = true

    if user.raceId == ALLIANCE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif user.raceId == HORDE_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif user.raceId == UNDEAD_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif user.raceId == NIGHTELF_ID then
        call IssueImmediateOrder(lj_unit, "cloudoffog")
    elseif user.raceId == DEMON_ID then
        call CastAbilityTargetGround('A03N' , lj_unit , 1 , GetUnitX(lj_unit) , GetUnitY(lj_unit) , true)
        call StartUnitAbilityCooldown(lj_unit , 'A03N' , 30)
    endif
endfunction
