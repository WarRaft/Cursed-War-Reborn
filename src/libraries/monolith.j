struct monolith extends customSpell
    integer SUMMON_ID = 'hZ01'
    string SPELL_HASH = "Monolith | Spell"
    real RANGE = 1500.

    // customSpell's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.needAbilityForDeath = false
        return this
    endmethod

    method onCast takes spellData data returns nothing
        local unit mon = CreateUnit(GetOwningPlayer(data.caster), this.SUMMON_ID, data.pointPos.getX(), data.pointPos.getY(), 270.)
        local Spell sp = periodicSpell.fromUnit(data.caster, this.SPELL_HASH)

        if sp > 0 then
            call KillUnit(sp.target)
            call ShowUnit(sp.target, false)
            call sp.deleteStructWithUnit(sp.caster, this.SPELL_HASH)
            call sp.destroy()
        endif

        set sp = Spell.make()
        set sp.caster = data.caster
        set sp.target = mon
        call sp.toUnit(sp.caster, this.SPELL_HASH)

        set sp = 0
    endmethod

    method onDeath takes spellData data returns nothing
        local Spell sp = periodicSpell.fromUnit(data.caster, this.SPELL_HASH)

        call ReviveHero(sp.caster, GetUnitX(sp.target), GetUnitY(sp.target), true)
        call UnitResetCooldown(sp.caster)
        call setUnitHealth(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_LIFE))
        call setUnitMana(sp.caster , GetUnitState(sp.caster, UNIT_STATE_MAX_MANA))
        call setTimedInvul(sp.caster , 1.)
        call KillUnit(sp.target)
        call ShowUnit(sp.target, false)

        call sp.deleteStructWithUnit(sp.caster, this.SPELL_HASH)
        call sp.destroy()
    endmethod

    method deathConditions takes unit caster returns boolean
        local Spell sp = periodicSpell.fromUnit(caster, this.SPELL_HASH)

        if sp <= 0 then
            return false
        endif

        if not UnitAlive(sp.target) then
            call sp.deleteStructWithUnit(sp.caster, this.SPELL_HASH)
            call sp.destroy()
            return false
        endif

        return true
    endmethod

    static method make takes integer abilityId returns monolith
        local monolith obj = monolith.allocateWithDefaults()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call monolith.make('AZ09')
    endmethod
endstruct
