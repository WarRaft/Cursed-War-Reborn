struct Spell
    string name = "DefaultName"
    unit caster
    unit target
    unit dummy
    effect missle
    integer unitId
    integer summonId
    player owner
    integer ownerId
    integer handleId
    real chance
    real heal
    real mana
    real damage
    real stunTime
    integer armor
    integer level
    integer count
    real defaultTime
    real periodic
    real time
    boolean isExpired
    boolean isOnce = true
    boolean isPercent
    boolean isDispersible
    integer dispersibleId
    group excludedGroup
    real distance
    real maxDistance
    real angle
    real speed
    real range
    real startX
    real startY
    real targetX
    real targetY
    real x
    real y
    Vector2 vector
    timer t
    group g
    effect eff
    lightning light
    texttag tt
    string effectPath
    string orderId
    string spellId
    integer effectId
    boolexpr filter
    string onCastMethod
    string onLoopMethod
    string onDamageMethod
    string onEndMethod
    string onDoActionMethod

    static method makeFromPointAbilityCast takes nothing returns Spell
        local Spell spell = Spell.make()

        set spell.caster = GetTriggerUnit()
        set spell.targetX = GetSpellTargetX()
        set spell.targetY = GetSpellTargetY()
        set spell.owner = GetOwningPlayer(spell.caster)

        return spell
    endmethod

    static method makeFromTargetAbilityCast takes nothing returns Spell
        local Spell spell = Spell.make()

        set spell.caster = GetTriggerUnit()
        set spell.target = GetSpellTargetUnit()
        set spell.targetX = GetUnitX(spell.target)
        set spell.targetY = GetUnitY(spell.target)
        set spell.owner = GetOwningPlayer(spell.caster)

        return spell
    endmethod

    static method isSavedWithUnit takes unit u, string name returns boolean
        return LoadInteger(hash, GetHandleId(u), StringHash(name)) > 0
    endmethod

    method toUnit takes unit u, string name returns nothing
        local Spell old = periodicSpell.fromUnit(u, name)
        if old > 0 then
            call old.destroy()
        endif
        call SaveInteger(hash, GetHandleId(u), StringHash(name), this)
    endmethod

    method deleteStructWithUnit takes unit u, string name returns nothing
        call SaveInteger(hash, GetHandleId(u), StringHash(name), 0)
    endmethod

    static method make takes nothing returns Spell
        local Spell spell = Spell.allocate()
        set SPELLS_COUNT = SPELLS_COUNT + 1
        return spell
    endmethod

    method destroy takes nothing returns nothing
        call ExecuteFunc(this.onEndMethod)

        set SPELLS_COUNT = SPELLS_COUNT - 1

        call FlushChildHashtable(hash, GetHandleId(this.t))

        if this.vector != 0 then
            call this.vector.destroy()
        endif

        call KillUnit(this.dummy)
        call DestroyTimer(this.t)
        call DestroyGroup(this.g)
        call DestroyEffect(this.eff)
        call DestroyEffect(this.missle)
        call DestroyTextTag(this.tt)
        call DestroyLightning(this.light)
        call DestroyBoolExpr(this.filter)
        call DestroyGroup(this.excludedGroup)

        set this.name = ""
        set this.armor = 0
        set this.level = 0
        set this.unitId = 0
        set this.ownerId = 0
        set this.summonId = 0
        set this.handleId = 0
        set this.effectPath = ""
        set this.orderId = ""
        set this.spellId = ""
        set this.effectId = 0
        set this.distance = 0.
        set this.defaultTime = 0.
        set this.maxDistance = 0.
        set this.heal = 0.
        set this.mana = 0.
        set this.angle = 0.
        set this.speed = 0.
        set this.range = 0.
        set this.count = 0
        set this.startX = 0.
        set this.startY = 0.
        set this.targetX = 0.
        set this.targetY = 0.
        set this.x = 0.
        set this.y = 0.
        set this.vector = 0
        set this.onCastMethod = ""
        set this.onLoopMethod = ""
        set this.onDamageMethod = ""
        set this.onEndMethod = ""
        set this.onDoActionMethod = ""

        set this.isOnce = true
        set this.isDispersible = false
        set this.dispersibleId = 0

        set this.t = null
        set this.g = null
        set this.tt = null
        set this.eff = null
        set this.dummy = null
        set this.owner = null
        set this.light = null
        set this.filter = null
        set this.target = null
        set this.missle = null
        set this.caster = null
        set this.excludedGroup = null

        call this.deallocate()
    endmethod
endstruct
