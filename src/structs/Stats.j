integer si__Stats_F = 0
integer si__Stats_I = 0
integer array si__Stats_V
integer array s__Stats_id
integer array s__Stats_heroDeaths
integer array s__Stats_heroKills
integer array s__Stats_unitsSpawned
integer array s__Stats_unitsKilled
integer array s__Stats_unitsDead
integer array s__Stats_buildingsCaptured
real array s__Stats_damageTaken
real array s__Stats_damageDealed
real array s__Stats_healTaken
real array s__Stats_healDealed

//Generated allocator of Stats
function s__Stats__allocate takes nothing returns integer
    local integer this_ = si__Stats_F
    if this_ != 0 then
        set si__Stats_F = si__Stats_V[this_]
    else
        set si__Stats_I = si__Stats_I + 1
        set this_ = si__Stats_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set si__Stats_V[this_] = -1
    return this_
endfunction

//Generated destructor of Stats
function s__Stats_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Stats_V[this_] != -1 then
        return
    endif
    set si__Stats_V[this_] = si__Stats_F
    set si__Stats_F = this_
endfunction

function s__Stats_get takes integer id returns integer
    return LoadInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"))
endfunction

function s__Stats_make takes integer id returns integer
    local integer user = s__Stats__allocate()

    set s__Stats_id[user] = id

    set s__Stats_heroDeaths[user] = 0
    set s__Stats_heroKills[user] = 0
    set s__Stats_unitsSpawned[user] = 0
    set s__Stats_unitsKilled[user] = 0
    set s__Stats_unitsDead[user] = 0
    set s__Stats_buildingsCaptured[user] = 0

    set s__Stats_damageTaken[user] = 0
    set s__Stats_damageDealed[user] = 0
    set s__Stats_healTaken[user] = 0
    set s__Stats_healDealed[user] = 0

    call SaveInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"), user)
    return user
endfunction
