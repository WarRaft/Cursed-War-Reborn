struct holyBolt extends customSpell
    integer BASE_HEAL = 80
    integer BASE_DAMAGE = 50
    integer HEAL_PER_LEVEL = 40
    integer DAMAGE_PER_LEVEL = 20
    real RANGE_EFFECT_COEF = 0.3
    real RANGE = 300.
    real UNDEAD_COEF = 1.1
    string EFFECT_PATH = "Alliance\\Effect\\Holy Light.mdx"
    real SOLOHERO_COEF = 1.25

    static method get takes integer id returns integer
        return LoadInteger(hash, StringHash("customSpell" + "|" + I2S(id)), StringHash("customSpellObj"))
    endmethod

    method getRangeValue takes real value, real rangeCoef returns real
        return value * ( 1. - rangeCoef )
    endmethod

    method getValue takes real baseDamage, real valuePerLevel, integer level returns real
        return valuePerLevel * level + baseDamage
    endmethod

    method onCast takes spellData data returns nothing
        local group g = CreateGroup()

        local real heal = this.getValue(this.BASE_HEAL, this.HEAL_PER_LEVEL, data.level)
        local real damage = this.getValue(this.BASE_DAMAGE, this.DAMAGE_PER_LEVEL, data.level)
        local real rangeHeal = this.getRangeValue(heal, this.RANGE_EFFECT_COEF)
        local real rangeDamage = this.getRangeValue(damage, this.RANGE_EFFECT_COEF)

        local boolexpr filter
        local real value = 0.
        local unit dummy

        if data.user.hasSoloHero() then
            set heal = heal * this.SOLOHERO_COEF
            set damage = damage * this.SOLOHERO_COEF
            set rangeHeal = heal
            set rangeDamage = damage
        endif

        set lj_casterUnit = data.caster
        set lj_unit = data.target
        call instantEffectTarget(this.EFFECT_PATH , data.target , "origin" , 1.)

        if data.isTargetAlly then
            set filter = Filter(function allyAliveOrganicFilterWithCaster)
            call healUnit(data.caster , data.target , heal , false , false , true)
        else
            set filter = Filter(function enemyAliveOrganicFilterWithCaster)
            call dealSpellDamage(data.caster , data.target , damage)
        endif

        call GroupEnumUnitsInRange(g, data.targetPos.getX(), data.targetPos.getY(), this.RANGE, filter)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null

            if data.isTargetAlly then
                set value = rangeHeal
                if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                    set value = value / this.UNDEAD_COEF
                endif
                call healUnit(data.caster , dummy , value , false , false , true)
            else
                set value = rangeDamage
                if IsUnitType(dummy, UNIT_TYPE_UNDEAD) then
                    set value = value * this.UNDEAD_COEF
                endif
                call dealSpellDamage(data.caster , dummy , value)
            endif
            call instantEffectTarget(this.EFFECT_PATH , dummy , "origin" , 1.)

            call GroupRemoveUnit(g, dummy)
        endloop

        call DestroyGroup(g)
        call DestroyBoolExpr(filter)

    endmethod

    static method make takes integer abilityId returns holyBolt
        local holyBolt obj = holyBolt.allocate()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call holyBolt.make('A004')
    endmethod
endstruct
