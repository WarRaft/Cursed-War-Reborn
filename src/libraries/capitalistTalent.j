constant integer capitalistTalent__GOLD_START = 300
constant integer capitalistTalent__GOLD_MEDIUM = 1000
constant integer capitalistTalent__GOLD_END = 2000
constant real capitalistTalent__WAIT_TIME_END = 1800
constant real capitalistTalent__WAIT_TIME_MEDIUM = 900

function s__capitalist_onPick takes integer this_, integer user returns nothing
    call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_START)
endfunction

function s__capitalist_pick takes integer this_, integer user returns nothing
    call setPlayerTalentIcon(s__User_id[user] , sc__capitalist_getIcon(this_))
    set s__Talent_isAlreadyPicked[this_] = true
    set s__User_talent[user] = this_
    call s__capitalist_onPick(this_, user)
endfunction

//Generated allocator of capitalist
function s__capitalist__allocate takes nothing returns integer
    local integer this_ = si__Talent_F
    if this_ != 0 then
        set si__Talent_F = si__Talent_V[this_]
    else
        set si__Talent_I = si__Talent_I + 1
        set this_ = si__Talent_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__Talent_isActive[this_] = true
    set s__Talent_isAlreadyPicked[this_] = false
    set s__Talent_hasLinkedRace[this_] = false
    set si__Talent_type[this_] = 33

    set s__Talent_id[this_] = CAPITALIST_ID
    set s__Talent_category[this_] = TALENT_CAT_RESOURCES
    set s__Talent_name[this_] = "Капиталист"
    set s__Talent_description[this_] = "|c00FFFFFFВ начале игры вы получаете " + I2S(capitalistTalent__GOLD_START) + " ед. золота и " + I2S(capitalistTalent__GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(capitalistTalent__GOLD_END) + " ед. золота на 30 минуте игры.|r"
    set s__Talent_icon[this_] = "BTNChestOfGold.blp"
    set s__Talent_isActive[this_] = false
    set si__Talent_V[this_] = -1
    return this_
endfunction

function s__capitalist_onEndTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_END)
        endif
        set i = i + 1
    endloop
endfunction 

function s__capitalist_onMediumTimeAction takes nothing returns nothing
    local integer user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = sc__User_get(i)
        if s__User_hasCapitalist(user) then
            call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_MEDIUM)
        endif
        set i = i + 1
    endloop
endfunction

function s__capitalist_onGameInit takes integer this_ returns nothing
    call addTimeTrigger(function s__capitalist_onEndTimeAction , null , capitalistTalent__WAIT_TIME_END)
    call addTimeTrigger(function s__capitalist_onMediumTimeAction , null , capitalistTalent__WAIT_TIME_MEDIUM)
endfunction 

function s__capitalist_make takes nothing returns integer
    local integer obj = s__capitalist__allocate()

    set TALENTS_COUNT = TALENTS_COUNT + 1
    call SaveInteger(hash, StringHash(TALENTS_HASH), TALENTS_COUNT, obj)
    call SaveInteger(hash, StringHash(TALENTS_HASH), StringHash(s__Talent_id[obj]), obj)

    return obj
endfunction

function s__capitalist_onInit takes nothing returns nothing
    local integer obj = s__capitalist_make()
    if s__Talent_isActive[obj] then
        call s__capitalist_onGameInit(obj)
    endif
endfunction 

function sa__capitalist_onPick takes nothing returns boolean
    local integer user = f__arg_integer1
    call playerAddGold(s__User_playerObj[user] , capitalistTalent__GOLD_START)
    return true
endfunction

function sa__capitalist_onGameInit takes nothing returns boolean
    call addTimeTrigger(function s__capitalist_onEndTimeAction , null , capitalistTalent__WAIT_TIME_END)
    call addTimeTrigger(function s__capitalist_onMediumTimeAction , null , capitalistTalent__WAIT_TIME_MEDIUM)
    return true
endfunction

function sa__capitalist_isArmy takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_ARMY
    return true
endfunction

function sa__capitalist_isResource takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_RESOURCES
    return true
endfunction

function sa__capitalist_isHero takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_boolean = s__Talent_category[this_] == TALENT_CAT_HERO
    return true
endfunction

function sa__capitalist_is takes nothing returns boolean
    local integer this_ = f__arg_this
    local string id = f__arg_string1
    set f__result_boolean = s__Talent_id[this_] == id
    return true
endfunction

function sa__capitalist_getIcon takes nothing returns boolean
    local integer this_ = f__arg_this
    set f__result_string = "ReplaceableTextures\\CommandButtons\\" + s__Talent_icon[this_]
    return true
endfunction

function sa__capitalist_pick takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer user = f__arg_integer1
    call setPlayerTalentIcon(s__User_id[user] , sc__capitalist_getIcon(this_))
    set s__Talent_isAlreadyPicked[this_] = true
    set s__User_talent[user] = this_
    call s__capitalist_onPick(this_, user)
    return true
endfunction

//Generated method caller for capitalist.getIcon
function sc__capitalist_getIcon takes integer this_ returns string
    return "ReplaceableTextures\\CommandButtons\\" + s__Talent_icon[this_]
endfunction

//Generated method caller for capitalist.is
function sc__capitalist_is takes integer this_, string id returns boolean
    return s__Talent_id[this_] == id
endfunction

//Generated method caller for capitalist.isArmy
function sc__capitalist_isArmy takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_ARMY
endfunction

//Generated method caller for capitalist.isHero
function sc__capitalist_isHero takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_HERO
endfunction

//Generated method caller for capitalist.isResource
function sc__capitalist_isResource takes integer this_ returns boolean
    return s__Talent_category[this_] == TALENT_CAT_RESOURCES
endfunction

//Generated method caller for capitalist.onGameInit
function sc__capitalist_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onGameInit[33])
endfunction

//Generated method caller for capitalist.onPick
function sc__capitalist_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_onPick[33])
endfunction

//Generated method caller for capitalist.pick
function sc__capitalist_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_pick[33])
endfunction
