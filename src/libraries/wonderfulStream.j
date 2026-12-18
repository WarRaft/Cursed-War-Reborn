struct wonderfulStream extends customSpell
    string WEAPON_EFFECT_PATH = "Abilities\\Spells\\Orc\\SpiritLink\\SpiritLinkTarget.mdl"
    integer BASE_DAMAGE = 25
    integer DAMAGE_PER_LEVEL = 75
    real RANGE = 400.
    string EFFECT_PATH = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"

    // customSpell's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.isPeriodic = true
        set this.periodicTime = 5.
        return this
    endmethod

    method onCast takes integer data returns nothing

    endmethod

    method onPeriodic takes spellData data returns nothing
        call error("work")
        call this.setSpellStatus(data.caster, true)
        call AddSpecialEffectTarget(this.WEAPON_EFFECT_PATH, data.caster, "weapon")
    endmethod

    method isSpellActive takes unit caster returns boolean
        return LoadBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"))
    endmethod

    method periodicConditions takes unit caster returns boolean
        return not this.isSpellActive(caster)
    endmethod

    static method make takes integer abilityId returns wonderfulStream
        local wonderfulStream obj = wonderfulStream.allocateWithDefaults()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call wonderfulStream.make('AZ03')
    endmethod

    method setSpellStatus takes unit caster, boolean status returns nothing
        call SaveBoolean(hash, StringHash("wonderfulStream|" + I2S(GetHandleId(caster))), StringHash("isActive"), status)
    endmethod
endstruct
