//Generated method executor for Talent.isResource
function sx__Talent_isResource takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isResource[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.isArmy
function sx__Talent_isArmy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isArmy[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.isHero
function sx__Talent_isHero takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_isHero[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.is
function sx__Talent_is takes integer this_, string id returns nothing
    set f__arg_this = this_
    set f__arg_string1 = id
    call TriggerExecute(st__Talent_is[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.getIcon
function sx__Talent_getIcon takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_getIcon[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.onPick
function sx__Talent_onPick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerExecute(st__Talent_onPick[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.pick
function sx__Talent_pick takes integer this_, integer user returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = user
    call TriggerExecute(st__Talent_pick[si__Talent_type[this_]])
endfunction

//Generated method executor for Talent.onGameInit
function sx__Talent_onGameInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__Talent_onGameInit[si__Talent_type[this_]])
endfunction

//Generated method executor for uiElement.isHovered
function sx__uiElement_isHovered takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_isHovered[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onHover
function sx__uiElement_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onHover[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onUnhover
function sx__uiElement_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onUnhover[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onClick
function sx__uiElement_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onClick[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.hide
function sx__uiElement_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_hide[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.show
function sx__uiElement_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_show[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onUIInit
function sx__uiElement_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__uiElement_onUIInit[si__uiElement_type[this_]])
endfunction

//Generated method executor for uiElement.onPeriodic
function sx__uiElement_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerExecute(st__uiElement_onPeriodic[si__uiElement_type[this_]])
endfunction

//Generated method executor for customSpell.onCast
function sx__customSpell_onCast takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onCast[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onEndCast
function sx__customSpell_onEndCast takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__customSpell_onEndCast[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.conditions
function sx__customSpell_conditions takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerExecute(st__customSpell_conditions[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.periodicConditions
function sx__customSpell_periodicConditions takes integer this_, unit caster returns nothing
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerExecute(st__customSpell_periodicConditions[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onPeriodic
function sx__customSpell_onPeriodic takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onPeriodic[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.deathConditions
function sx__customSpell_deathConditions takes integer this_, unit caster returns nothing
    set f__arg_this = this_
    set f__arg_unit1 = caster
    call TriggerExecute(st__customSpell_deathConditions[si__customSpell_type[this_]])
endfunction

//Generated method executor for customSpell.onDeath
function sx__customSpell_onDeath takes integer this_, integer data returns nothing
    set f__arg_this = this_
    set f__arg_integer1 = data
    call TriggerExecute(st__customSpell_onDeath[si__customSpell_type[this_]])
endfunction
