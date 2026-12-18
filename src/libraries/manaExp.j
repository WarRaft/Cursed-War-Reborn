struct manaExp extends customSpell
    integer BASE_DAMAGE = 25
    integer DAMAGE_PER_LEVEL = 75
    real RANGE = 400.
    string EFFECT_PATH = "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCaster.mdl"
    string TARGET_EFFECT_PATH = "Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl"

    method onCast takes spellData data returns nothing
        local real damage = this.BASE_DAMAGE + this.DAMAGE_PER_LEVEL * data.level

        local group g = CreateGroup()
        local boolexpr filter
        local unit dummy

        call timedEffectTarget(this.EFFECT_PATH , data.caster , "overhead" , 1. , 1.)

        set lj_unit = data.caster
        set filter = Filter(function enemyLifeFilter)
        call GroupEnumUnitsInRange(g, data.targetPos.getX(), data.targetPos.getY(), this.RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            call dealSpellDamage(data.caster , dummy , damage)
            call instantEffectTarget(this.TARGET_EFFECT_PATH , dummy , "origin" , 1.)
            call GroupRemoveUnit(g, dummy)
        endloop

        call DestroyGroup(g)
        call DestroyBoolExpr(filter)

    endmethod

    static method make takes integer abilityId returns manaExp
        local manaExp obj = manaExp.allocate()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call manaExp.make('AZ01')
    endmethod
endstruct
