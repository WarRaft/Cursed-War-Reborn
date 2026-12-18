integer si__customSpell_F = 0
integer si__customSpell_I = 0
integer array si__customSpell_V
integer array si__customSpell_type
trigger array st__customSpell_onDestroy
integer array s__customSpell_abilityId
boolean array s__customSpell_isPeriodic
boolean array s__customSpell_needAbilityForDeath
real array s__customSpell_periodicTime
real array s__customSpell_currentPeriodicTime
trigger array st__customSpell_onCast
trigger array st__customSpell_onEndCast
trigger array st__customSpell_conditions
trigger array st__customSpell_periodicConditions
trigger array st__customSpell_onPeriodic
trigger array st__customSpell_deathConditions
trigger array st__customSpell_onDeath

//Generated method caller for customSpell.onCast
function sc__customSpell_onCast takes integer this_, spellData data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onCast[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.onEndCast
function sc__customSpell_onEndCast takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__customSpell_onEndCast[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.conditions
function sc__customSpell_conditions takes integer this_ returns boolean
    set f__arg_this = this_
    //An error in the next line would mean declaration for customSpell.conditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_conditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for customSpell.periodicConditions
function sc__customSpell_periodicConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    //An error in the next line would mean declaration for customSpell.periodicConditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_periodicConditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for customSpell.onPeriodic
function sc__customSpell_onPeriodic takes integer this_, spellData data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onPeriodic[si__customSpell_type[this_]])
endfunction

//Generated method caller for customSpell.deathConditions
function sc__customSpell_deathConditions takes integer this_, unit caster returns boolean
    set f__arg_this = this_
    set f__arg_unit1 = caster
    //An error in the next line would mean declaration for customSpell.deathConditions had a wrong default (true)
    set f__result_boolean = true
    call TriggerEvaluate(st__customSpell_deathConditions[si__customSpell_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for customSpell.onDeath
function sc__customSpell_onDeath takes integer this_, spellData data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerEvaluate(st__customSpell_onDeath[si__customSpell_type[this_]])
endfunction

//Generated destructor of customSpell
function sc__customSpell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__customSpell_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__customSpell_onDestroy[si__customSpell_type[this_]])
    set si__customSpell_V[this_] = si__customSpell_F
    set si__customSpell_F = this_
endfunction
