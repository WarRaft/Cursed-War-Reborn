struct PickTimerUI extends uiElement
    integer bg
    integer title
    TimerUI timerui

    static method createFrame takes string id, real time, Vector2 pos returns PickTimerUI
        local PickTimerUI obj = PickTimerUI.make(id)

        set obj.bg = Background.make("BackgroundTimer|" + id, pos, Vector2.makeFromPoint(.12, .035))
        set obj.title = Text.make("TimerTitle|" + id, Background(obj.bg).frame, "Осталось времени: ", Vector2.makeFromPoint(pos.getX() - .05, pos.getY() + .005))
        set obj.timerui = TimerUI.createFrame("TimerUI" + id, Background(obj.bg).frame, time, Vector2.makeFromPoint(pos.getX() + .03, pos.getY() + .005))
        call obj.show()

        return obj
    endmethod

    method hide takes nothing returns nothing
        call Background(this.bg).hide()
        call Text(this.title).hide()
        call this.timerui.hide()
    endmethod

    static method make takes string id returns PickTimerUI
        local PickTimerUI obj = PickTimerUI.allocate()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    method show takes nothing returns nothing
        call Background(this.bg).show()
        call Text(this.title).show()
        call this.timerui.show()
    endmethod
endstruct
