struct uiElement
    string id
    integer parent = 0
    boolean isHovering = false
    boolean isPreviousHovered = false
    boolean isPeriodic = false

    stub method isHovered takes nothing returns boolean
        return false
    endmethod

    stub method onHover takes nothing returns nothing
    endmethod

    stub method onUnhover takes nothing returns nothing
    endmethod

    stub method onClick takes nothing returns nothing
    endmethod

    stub method hide takes nothing returns nothing
    endmethod

    stub method show takes nothing returns nothing
    endmethod

    stub method onUIInit takes nothing returns nothing
    endmethod

    stub method onPeriodic takes real period returns nothing
    endmethod
endstruct
