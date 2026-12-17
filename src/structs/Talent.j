integer si__Talent_F = 0
integer si__Talent_I = 0
integer array si__Talent_V
integer array si__Talent_type
trigger array st__Talent_onDestroy
string array s__Talent_id
string array s__Talent_category
string array s__Talent_name
string array s__Talent_description
string array s__Talent_icon
boolean array s__Talent_isActive
boolean array s__Talent_isAlreadyPicked
boolean array s__Talent_hasLinkedRace
trigger array st__Talent_isResource
trigger array st__Talent_isArmy
trigger array st__Talent_isHero
trigger array st__Talent_is
trigger array st__Talent_getIcon
trigger array st__Talent_onPick
trigger array st__Talent_pick
trigger array st__Talent_onGameInit

//Generated method caller for Talent.isResource
function sc__Talent_isResource takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isResource[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for Talent.isArmy
function sc__Talent_isArmy takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isArmy[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for Talent.isHero
function sc__Talent_isHero takes integer this_ returns boolean
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_isHero[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for Talent.is
function sc__Talent_is takes integer this_, string id returns boolean
    set f__arg_this = this_
    set f__arg_string1 = id
    call TriggerEvaluate(st__Talent_is[si__Talent_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for Talent.getIcon
function sc__Talent_getIcon takes integer this_ returns string
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_getIcon[si__Talent_type[this_]])
    return f__result_string
endfunction

//Generated method caller for Talent.onPick
function sc__Talent_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_onPick[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.pick
function sc__Talent_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerEvaluate(st__Talent_pick[si__Talent_type[this_]])
endfunction

//Generated method caller for Talent.onGameInit
function sc__Talent_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onGameInit[si__Talent_type[this_]])
endfunction

//Generated destructor of Talent
function sc__Talent_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__Talent_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__Talent_onDestroy[si__Talent_type[this_]])
    set si__Talent_V[this_] = si__Talent_F
    set si__Talent_F = this_
endfunction
