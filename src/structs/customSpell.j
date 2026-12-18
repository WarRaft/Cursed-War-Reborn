struct customSpell
    integer abilityId
    boolean isPeriodic = false
    boolean needAbilityForDeath = true
    real periodicTime = 0.
    real currentPeriodicTime = 0.

    stub method onCast takes spellData data returns nothing
    endmethod

    stub method onEndCast takes nothing returns nothing
    endmethod

    stub method conditions takes nothing returns boolean
        return true
    endmethod

    stub method periodicConditions takes unit caster returns boolean
        return true
    endmethod

    stub method onPeriodic takes spellData data returns nothing
    endmethod

    stub method deathConditions takes unit caster returns boolean
        return true
    endmethod

    stub method onDeath takes spellData data returns nothing
    endmethod
endstruct
