struct Talent
    string id
    string category
    string name
    string description
    string icon
    boolean isActive = true
    boolean isAlreadyPicked = false
    boolean hasLinkedRace = false

    stub method isResource takes nothing returns boolean
        return false
    endmethod

    stub method isArmy takes nothing returns boolean
        return false
    endmethod

    stub method isHero takes nothing returns boolean
        return false
    endmethod

    stub method is takes string id returns boolean
        return false
    endmethod

    stub method getIcon takes nothing returns string
        return null
    endmethod

    stub method onPick takes integer user returns nothing
    endmethod

    stub method pick takes User user returns nothing
    endmethod

    stub method onGameInit takes nothing returns nothing
    endmethod
endstruct
