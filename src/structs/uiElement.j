integer si__uiElement_F = 0
integer si__uiElement_I = 0
integer array si__uiElement_V
integer array si__uiElement_type
trigger array st__uiElement_onDestroy
string array s__uiElement_id
integer array s__uiElement_parent
boolean array s__uiElement_isHovering
boolean array s__uiElement_isPreviousHovered
boolean array s__uiElement_isPeriodic
trigger array st__uiElement_isHovered
trigger array st__uiElement_onHover
trigger array st__uiElement_onUnhover
trigger array st__uiElement_onClick
trigger array st__uiElement_hide
trigger array st__uiElement_show
trigger array st__uiElement_onUIInit
trigger array st__uiElement_onPeriodic

//Generated method caller for uiElement.isHovered
function sc__uiElement_isHovered takes integer this_ returns boolean
    set f__arg_this = this_
    //An error in the next line would mean declaration for uiElement.isHovered had a wrong default (false)
    set f__result_boolean = false
    call TriggerEvaluate(st__uiElement_isHovered[si__uiElement_type[this_]])
    return f__result_boolean
endfunction

//Generated method caller for uiElement.onHover
function sc__uiElement_onHover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onHover[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onUnhover
function sc__uiElement_onUnhover takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUnhover[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onClick
function sc__uiElement_onClick takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onClick[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.hide
function sc__uiElement_hide takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_hide[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.show
function sc__uiElement_show takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_show[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onUIInit
function sc__uiElement_onUIInit takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onUIInit[si__uiElement_type[this_]])
endfunction

//Generated method caller for uiElement.onPeriodic
function sc__uiElement_onPeriodic takes integer this_, real period returns nothing
    set f__arg_this = this_
    set f__arg_real1 = period
    call TriggerEvaluate(st__uiElement_onPeriodic[si__uiElement_type[this_]])
endfunction

//Generated destructor of uiElement
function sc__uiElement_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__uiElement_V[this_] != -1 then
        return
    endif
    set f__arg_this = this_
    call TriggerEvaluate(st__uiElement_onDestroy[si__uiElement_type[this_]])
    set si__uiElement_V[this_] = si__uiElement_F
    set si__uiElement_F = this_
endfunction
