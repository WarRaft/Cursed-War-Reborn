struct periodicSpell
    Spell spellStruct = 0

    method structToTimer takes timer t returns nothing
        call SaveInteger(hash, GetHandleId(t), StringHash("periodicSpell"), this)
    endmethod

    static method structFromTimer takes timer t returns periodicSpell
        return LoadInteger(hash, GetHandleId(t), StringHash("periodicSpell"))
    endmethod

    static method getCurrentStruct takes nothing returns periodicSpell
        return periodicSpell.structFromTimer(bj_timer)
    endmethod

    method toUnit takes unit target, string id returns nothing
        call SaveInteger(hash, GetHandleId(target), StringHash(id), this)
    endmethod

    static method fromUnit takes unit target, string id returns Spell
        return LoadInteger(hash, GetHandleId(target), StringHash(id))
    endmethod

    method clearUnit takes unit target, string id returns nothing
        if target == null and this.spellStruct.handleId > 0 then
            call SaveInteger(hash, this.spellStruct.handleId, StringHash(id), 0)
        else
            call SaveInteger(hash, GetHandleId(target), StringHash(id), 0)
        endif
    endmethod

    method saveToDispersibleList takes nothing returns nothing
        local integer handleId = GetHandleId(this.spellStruct.target)
        local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1

        set this.spellStruct.dispersibleId = i
        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), this)
        call SaveInteger(hash, handleId, StringHash("Dispersible | Count"), i)
    endmethod

    method removeFromDispersibleList takes nothing returns nothing
        local integer handleId = GetHandleId(this.spellStruct.target)
        local integer count = LoadInteger(hash, handleId, StringHash("Dispersible | Count"))
        local integer i = this.spellStruct.dispersibleId + 1
        local periodicSpell ps = 0

        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(this.spellStruct.dispersibleId)), 0)

        loop
            exitwhen i > count
            set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
            if ps != 0 then
                set ps.spellStruct.dispersibleId = ps.spellStruct.dispersibleId - 1
            endif

            call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
            call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), ps)
            set i = i + 1
        endloop

        set i = this.spellStruct.dispersibleId + 1

        loop
            exitwhen i > count
            set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)))
            call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(ps.spellStruct.dispersibleId)), ps)
            call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), 0)
            set i = i + 1
        endloop
    endmethod

    static method dispelAll takes unit target returns nothing
        local integer handleId = GetHandleId(target)
        local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1
        local periodicSpell ps = 0

        loop
            exitwhen i <= 0
            set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
            if ps != 0 then
                call ps.destroy()
            endif
            call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
            set i = i - 1
        endloop
    endmethod

    static method onLoop takes nothing returns nothing
        local periodicSpell spell = periodicSpell.structFromTimer(GetExpiredTimer())

        if spell.spellStruct == 0 then
            call error("Empty Spell struct at periodicSpell")
            return
        endif

        if spell.spellStruct.isExpired then
            set spell.spellStruct.time = spell.spellStruct.time - spell.spellStruct.periodic
        endif

        if spell.spellStruct.time > 0. then
            set lj_unit = spell.spellStruct.caster
            set bj_timer = spell.spellStruct.t
            call ExecuteFunc(spell.spellStruct.onLoopMethod)
        else
            if spell.spellStruct.isOnce then
                call spell.destroy()
            else
                set bj_timer = spell.spellStruct.t
                call ExecuteFunc(spell.spellStruct.onEndMethod)
            endif
        endif
    endmethod

    method reload takes real newTime, real newPeriodic, boolean isExpired returns nothing
        if this.spellStruct == 0 then
            call error("Empty Spell struct at periodicSpell")
            return
        endif

        call FlushChildHashtable(hash, GetHandleId(this.spellStruct.t))
        call DestroyTimer(this.spellStruct.t)

        set this.spellStruct.time = newTime
        set this.spellStruct.periodic = newPeriodic
        set this.spellStruct.isExpired = isExpired

        set this.spellStruct.t = CreateTimer()
        call this.structToTimer(this.spellStruct.t)
        call TimerStart(this.spellStruct.t, newPeriodic, true, function periodicSpell.onLoop)
    endmethod

    static method newWithStruct takes Spell spell returns periodicSpell
        local periodicSpell obj = periodicSpell.allocate()

        set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT + 1

        set obj.spellStruct = spell

        set obj.spellStruct.t = CreateTimer()
        set bj_timer = obj.spellStruct.t
        call obj.structToTimer(obj.spellStruct.t)

        if spell.isDispersible and spell.target != null then
            call obj.saveToDispersibleList()
        endif

        call ExecuteFunc(spell.onCastMethod)

        call TimerStart(obj.spellStruct.t, spell.periodic, true, function periodicSpell.onLoop)
        return obj
    endmethod

    method destroy takes nothing returns nothing
        local integer timerHandle = GetHandleId(this.spellStruct.t)

        set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT - 1

        if this.spellStruct == 0 then
            call error(this.spellStruct.name + " - Empty Spell struct at periodicSpell")
        endif

        set bj_timer = this.spellStruct.t
        if this.spellStruct.isDispersible then
            call this.removeFromDispersibleList()
        endif
        call this.spellStruct.destroy()
        call SaveInteger(hash, timerHandle, StringHash("periodicSpell"), 0)

        set this.spellStruct = 0

        call this.deallocate()
    endmethod
endstruct
