struct electroShield extends customSpell
    real BASE_DAMAGE = 0.15
    real DAMAGE_PER_LEVEL = 0.15
    real RANGE = 150.
    real TIME = 40.
    static string GENERATOR_EFF_PATH = "Abilities\\Spells\\Orc\\LightningShield\\LightningShieldTarget.mdl"
    static string EFFECT_PATH = "Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl"

    method onCast takes spellData data returns nothing
        local Spell spell = Spell.make()

        set spell.caster = data.caster
        set spell.target = data.target
        set spell.damage = this.BASE_DAMAGE + this.DAMAGE_PER_LEVEL * data.level
        set spell.range = this.RANGE

        set spell.isDispersible = true
        set spell.time = this.TIME
        set spell.periodic = .03
        set spell.isExpired = true
        set spell.onLoopMethod = "electroShield_onLoopActions"

        if spell.target != null then
            if IsUnitType(spell.target, UNIT_TYPE_HERO) then
                set spell.time = spell.time * 0.5
            endif

            set spell.vector = data.targetPos
            set spell.eff = AddSpecialEffectTarget(electroShield.GENERATOR_EFF_PATH, spell.target, "origin")
        else
            set spell.vector = data.pointPos
            set spell.eff = AddSpecialEffect(electroShield.GENERATOR_EFF_PATH, spell.vector.getX(), spell.vector.getY())
        endif

        call periodicSpell.newWithStruct(spell)
    endmethod

    // import "heroes/farseer/electroBarrier.vj"
    static method onLoopActions takes nothing returns nothing
        local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
        local Spell spell = ps.spellStruct
        local User user = User.get(getOwnerId(spell.caster))
        local boolexpr filter = null

        if user.hasSoloHero() then
            set lj_unit = spell.caster
            set filter = Filter(function enemyLifeFilter)
        else
            set filter = Filter(function anyLifeFilterWithCaster)
        endif

        if spell.target != null and not UnitAlive(spell.target) then
            set spell.vector = Vector2.makeFromPoint(spell.vector.getX(), spell.vector.getY())
            set spell.target = null
            call DestroyEffect(spell.eff)
            set spell.eff = AddSpecialEffect(electroShield.GENERATOR_EFF_PATH, spell.vector.getX(), spell.vector.getY())
        endif

        call dealSpellDamageAround(spell.caster , spell.damage , false , electroShield.EFFECT_PATH , spell.vector.getX() , spell.vector.getY() , spell.range , filter)

        call DestroyBoolExpr(filter)

    endmethod

    static method make takes integer abilityId returns electroShield
        local electroShield obj = electroShield.allocate()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call electroShield.make('A00P')
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function electroShield_onLoopActions takes nothing returns nothing
    call electroShield.onLoopActions()
endfunction
