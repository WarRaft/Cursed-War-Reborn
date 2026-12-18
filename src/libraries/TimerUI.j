struct TimerUI extends uiElement
    integer text
    real time
    integer timeout

    // uiElement's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.isPeriodic = true
        return this
    endmethod

    static method createFrame takes string id, integer parent, real time, Vector2 pos returns TimerUI
        local TimerUI obj = TimerUI.make(id)

        set obj.text = Text.make("TimerText|" + id, parent, R2SW(time, 0, 2), pos)
        set obj.time = time
        set obj.timeout = Signal.make("TimerTimeout|" + id)
        call Signal(obj.timeout).connect("TimerUI_onTimeout")
        call obj.show()

        return obj
    endmethod

    method hide takes nothing returns nothing
        call Text(this.text).hide()
    endmethod

    static method make takes string id returns TimerUI
        local TimerUI obj = TimerUI.allocateWithDefaults()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    method onPeriodic takes real period returns nothing
        set this.time = this.time - period
        call Text(this.text).setText(R2SW(this.time, 0, 2))

        if this.time <= 0 then
            set lj_int = this
            call Signal(this.timeout).emit()
        endif
    endmethod

    static method onTimeout takes nothing returns nothing
        local TimerUI obj = lj_int
        call obj.hide()
        set obj.isPeriodic = false
    endmethod

    method show takes nothing returns nothing
        call Text(this.text).show()
    endmethod

    method stop takes nothing returns nothing
        set this.isPeriodic = false
        call this.hide()
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function TimerUI_onTimeout takes nothing returns nothing
    call TimerUI.onTimeout()
endfunction
