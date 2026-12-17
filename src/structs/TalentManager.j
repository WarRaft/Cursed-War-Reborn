integer si__TalentManager_F = 0
integer si__TalentManager_I = 0
integer array si__TalentManager_V

//Generated allocator of TalentManager
function s__TalentManager__allocate takes nothing returns integer
    local integer this_ = si__TalentManager_F
    if this_ != 0 then
        set si__TalentManager_F = si__TalentManager_V[this_]
    else
        set si__TalentManager_I = si__TalentManager_I + 1
        set this_ = si__TalentManager_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__TalentManager_V[this_] = -1
    return this_
endfunction

//Generated destructor of TalentManager
function s__TalentManager_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__TalentManager_V[this_] != -1 then
        return
    endif
    set si__TalentManager_V[this_] = si__TalentManager_F
    set si__TalentManager_F = this_
endfunction

function s__TalentManager_get takes integer id returns integer
    return LoadInteger(hash, StringHash(TALENTS_HASH), id)
endfunction

function s__TalentManager_getByStrId takes string id returns integer
    return LoadInteger(hash, StringHash(TALENTS_HASH), StringHash(id))
endfunction

function s__TalentManager_getRandom takes nothing returns integer
    local integer array availableTalents
    local integer index = 0
    local integer i = 0
    local integer talent

    loop
        set talent = s__TalentManager_get(i)
        exitwhen i > TALENTS_COUNT

        if s__Talent_isActive[talent] then
            set availableTalents[index] = talent
            set index = index + 1
        endif

        set i = i + 1
    endloop

    return availableTalents[GetRandomInt(0, index - 1)]
endfunction

function s__TalentManager_pick takes integer userId, string talentId returns nothing
    local integer user = sc__User_get(userId)
    local integer talent = 0

    if sc__User_isTalentPicked(user) then
        return
    endif

    if talentId == RANDOM_TALENT_ID then
        set talent = s__TalentManager_getRandom()
        call playerAddGold(s__User_playerObj[user] , RANDOM_TALENT_GOLD)
    else
        set talent = s__TalentManager_getByStrId(talentId)
    endif

    if talentId == AQUA_ID and s__User_defaultName[user] == "Sinamaru" then
        call SetPlayerName(s__User_playerObj[user], "Фута-демон")
    endif

    call sc__Talent_pick(talent, user)
endfunction
