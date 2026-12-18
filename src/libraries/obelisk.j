struct obelisk extends customSpell
    integer BASE_DAMAGE = 10
    integer DAMAGE_PER_LEVEL = 5
    real RANGE = 750.
    real DEFAULT_TIME = 20.
    real PERIODIC = 1.
    string EFFECT_PATH = "Abilities\\Spells\\Other\\Andt\\Andt.mdl"
    real EFFECT_SCALE = 1.25
    string HASH_ID = "Obelisk"
    integer SUMMON_ID = 'uZ00'
    integer UNIT_SUMMON_ID = 'n00Y'
    real INVUL_TIME = 10.
    static real UNIT_SUMMON_TIME = 15.
    static real TIME_PER_UNIT = 1.
    static real TIME_PER_HERO = 5.
    static string DAMAGE_EFFECT_PATH = "Abilities\\Spells\\Other\\BreathOfFire\\BreathOfFireDamage.mdl"

    method onCast takes spellData data returns nothing
        local real damage = holyBolt(this).getValue(this.BASE_DAMAGE, this.DAMAGE_PER_LEVEL, data.level)
        local Spell spell = Spell.make()
        local periodicSpell ps = 0

        set spell.eff = AddSpecialEffect(this.EFFECT_PATH, data.pointPos.getX(), data.pointPos.getY())
        call SetEffectScale(spell.eff , this.EFFECT_SCALE)

        set spell.name = this.HASH_ID
        set spell.dummy = CreateUnit(data.user.playerObj, this.SUMMON_ID, data.pointPos.getX(), data.pointPos.getY(), 270.)
        set spell.caster = data.caster
        set spell.damage = damage
        set spell.range = this.RANGE
        set spell.summonId = this.UNIT_SUMMON_ID
        set spell.time = this.DEFAULT_TIME
        set spell.periodic = this.PERIODIC
        set spell.isExpired = true
        set spell.tt = createCaptureTextTag(data.user.playerObj , spell.time , data.pointPos.getX() , data.pointPos.getY())
        set spell.onLoopMethod = "obelisk_onPeriodicActions"
        set spell.onEndMethod = "obelisk_onEndActions"

        call SetTextTagText(spell.tt, I2S(R2I(spell.time)), 0.03)
        call setTimedInvul(spell.dummy , this.INVUL_TIME)
        call SetUnitAnimation(spell.dummy, "alternate")

        set ps = periodicSpell.newWithStruct(spell)
        call ps.toUnit(data.caster, this.HASH_ID)
    endmethod

    static method onEndActions takes nothing returns nothing
        local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
        local Spell spell = ps.spellStruct

        call KillUnit(spell.dummy)
        call ShowUnit(spell.dummy, false)
        call ShowEffect(spell.eff , false)
    endmethod

    static method onPeriodicActions takes nothing returns nothing
        local periodicSpell ps = periodicSpell.structFromTimer(bj_timer)
        local Spell spell = ps.spellStruct
        local group g = CreateGroup()
        local boolexpr filter = null
        local unit dummy = null

        if UnitAlive(spell.dummy) then
            call summonUnit(GetOwningPlayer(spell.caster) , spell.summonId , getRandomXInRange(GetUnitX(spell.dummy) , spell.range) , getRandomXInRange(GetUnitY(spell.dummy) , spell.range) , 270. , obelisk.UNIT_SUMMON_TIME)

            set lj_unit = spell.caster
            set filter = Filter(function enemyLifeFilter)
            call GroupEnumUnitsInRange(g, GetUnitX(spell.dummy), GetUnitY(spell.dummy), spell.range, filter)
            loop
                set dummy = FirstOfGroup(g)
                exitwhen dummy == null

                call timedEffectTarget(obelisk.DAMAGE_EFFECT_PATH , dummy , "origin" , 1. , 1.)
                call dealSpellDamage(spell.caster , dummy , spell.damage)
                if not UnitAlive(dummy) then
                    if IsUnitType(dummy, UNIT_TYPE_HERO) then
                        set spell.time = spell.time + obelisk.TIME_PER_HERO
                    else
                        set spell.time = spell.time + obelisk.TIME_PER_UNIT
                    endif
                endif

                call GroupRemoveUnit(g, dummy)
            endloop

            call SetTextTagText(spell.tt, I2S(R2I(spell.time)), 0.03)
        else
            call ps.destroy()
        endif

        call DestroyGroup(g)
        call DestroyBoolExpr(filter)

    endmethod

    static method make takes integer abilityId returns obelisk
        local obelisk obj = obelisk.allocate()
        set obj.abilityId = abilityId
        call SaveInteger(hash, StringHash("customSpell" + "|" + I2S(CUSTOM_SPELLS_COUNT)), StringHash("customSpellObj"), obj)
        set CUSTOM_SPELLS_COUNT = CUSTOM_SPELLS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call obelisk.make('AZ10')
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function obelisk_onEndActions takes nothing returns nothing
    call obelisk.onEndActions()
endfunction

function obelisk_onPeriodicActions takes nothing returns nothing
    call obelisk.onPeriodicActions()
endfunction
