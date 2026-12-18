struct RacesUI extends uiElement
    integer bg
    integer title
    integer name
    integer description
    integer array btns[64]

    method hide takes nothing returns nothing
        local integer i = 0

        call Background(this.bg).hide()
        call Title(this.title).hide()
        call Title(this.name).hide()
        call Text(this.description).hide()

        loop
            exitwhen i > PICK_FRAMES_COUNT
            call RaceButtonUI(this.btns[i]).hide()
            set i = i + 1
        endloop
    endmethod

    method onUIInit takes nothing returns nothing
        set this.bg = Background.make("RacesBg", Vector2.makeFromPoint(.4, .365), Vector2.makeFromPoint(.4, .3))
        set this.title = Title.make("RacesTitle", Background(this.bg).frame, "ВЫБОР РАСЫ", Vector2.makeFromPoint(.32, .5))
        set this.name = Title.make("RaceName", Background(this.bg).frame, "???", Vector2.makeFromPoint(.225, .3))
        set this.description = Text.make("RaceDescription", Background(this.bg).frame, "???", Vector2.makeFromPoint(.225, .28))
        call SetCLayoutFrameWidth(Text(this.description).frame , .35)

        set lj_int = this
        call ExecuteFunc("RacesUI_makeButtons")

        set lj_selector = Selector.make("raceSelector", Vector2.makeFromPoint(.0, .0), Vector2.makeFromPoint(.05, .05))

        call this.hide()
    endmethod

    method show takes nothing returns nothing
        local integer i = 0

        call Background(this.bg).show()
        call Title(this.title).show()

        loop
            exitwhen i > PICK_FRAMES_COUNT
            call RaceButtonUI(this.btns[i]).show()
            set i = i + 1
        endloop
    endmethod

    method updateInfo takes integer raceId returns nothing
        call Title(this.name).setText(s__RaceTitle[raceId])
        call Text(this.description).setText(s__RaceDesc[raceId])

        call Title(this.name).show()
        call Text(this.description).show()
    endmethod

    static method make takes string id returns RacesUI
        local RacesUI obj = RacesUI.allocate()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call RacesUI.make("RaceWindow")
    endmethod

    static method makeButtons takes nothing returns nothing
        local RacesUI obj = lj_int

        local integer i = 0
        local real x = .255
        local real y = .455

        loop
            exitwhen i == PICK_FRAMES_COUNT
            set lj_int2 = i
            set lj_int3 = Background(obj.bg).frame
            set lj_real = x
            set lj_real2 = y

            call ExecuteFunc("RaceButtonUI_createFrame")

            set obj.btns[i] = lj_int2
            set uiElement(obj.btns[i]).parent = obj

            set x = x + .041
            if i == 7 or i == 15 or i == 23 then
                set y = y - .041
                set x = .255
            endif
            set i = i + 1
        endloop
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function RacesUI_makeButtons takes nothing returns nothing
    call RacesUI.makeButtons()
endfunction
