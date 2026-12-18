struct TalentsUI extends uiElement
    integer header
    integer attBg
    integer resBg
    integer heroBg
    integer footer
    integer attTitle
    integer resTitle
    integer heroTitle
    integer title
    integer name
    integer description
    integer array btns[64]

    method hide takes nothing returns nothing
        local integer i = 0

        call Background(this.header).hide()
        call Background(this.attBg).hide()
        call Background(this.resBg).hide()
        call Background(this.heroBg).hide()
        call Background(this.footer).hide()
        call Text(this.attTitle).hide()
        call Text(this.resTitle).hide()
        call Text(this.heroTitle).hide()
        call Title(this.title).hide()
        call Title(this.name).hide()
        call Text(this.description).hide()

        loop
            exitwhen i > MAX_TALENT_CAT_SLOTS * 3
            call TalentButtonUI(this.btns[i]).hide()
            set i = i + 1
        endloop
    endmethod

    method onUIInit takes nothing returns nothing
        set this.header = Background.make("TalentsHeaderBg", Vector2.makeFromPoint(.4, .52), Vector2.makeFromPoint(.2, .05))

        //set bg = Background.make("TalentsBg", Vector2.makeFromPoint(.4, .335), Vector2.makeFromPoint(.4, .3))

        set this.attBg = Background.make("attTalentsBg", Vector2.makeFromPoint(.15, .365), Vector2.makeFromPoint(.25, .25))
        set this.resBg = Background.make("resTalentsBg", Vector2.makeFromPoint(.4, .365), Vector2.makeFromPoint(.25, .25))
        set this.heroBg = Background.make("heroTalentsBg", Vector2.makeFromPoint(.65, .365), Vector2.makeFromPoint(.25, .25))

        set this.footer = Background.make("TalentsFooterBg", Vector2.makeFromPoint(.4, .2), Vector2.makeFromPoint(.4, .075))

        set this.attTitle = Text.make("attTalentsTitle", Background(this.attBg).frame, "Атака", Vector2.makeFromPoint(.14, .47))
        set this.resTitle = Text.make("resTalentsTitle", Background(this.resBg).frame, "Ресурсы", Vector2.makeFromPoint(.38, .47))
        set this.heroTitle = Text.make("heroTalentsTitle", Background(this.heroBg).frame, "Герои", Vector2.makeFromPoint(.64, .47))

        set this.title = Title.make("TalentsTitle", Background(this.header).frame, "ВЫБОР ТАЛАНТА", Vector2.makeFromPoint(.35, .525))
        set this.name = Title.make("TalentName", Background(this.footer).frame, "???", Vector2.makeFromPoint(.225, .23))
        set this.description = Text.make("talentDescription", Background(this.footer).frame, "???", Vector2.makeFromPoint(.225, .21))
        call SetCLayoutFrameWidth(Text(this.description).frame , .35)

        set lj_int = this
        call ExecuteFunc("TalentsUI_makeAttButtons")
        call ExecuteFunc("TalentsUI_makeResButtons")
        call ExecuteFunc("TalentsUI_makeHeroButtons")
        //call ExecuteFunc("TalentsUI_makeAllButtons")

        set lj_selector = Selector.make("talentSelector", Vector2.makeFromPoint(.0, .0), Vector2.makeFromPoint(.05, .05))

        call this.hide()
    endmethod

    method show takes nothing returns nothing
        local integer i = 0

        call Background(this.header).show()
        call Background(this.attBg).show()
        call Background(this.resBg).show()
        call Background(this.heroBg).show()
        call Background(this.footer).show()
        call Text(this.attTitle).show()
        call Text(this.resTitle).show()
        call Text(this.heroTitle).show()
        call Title(this.title).show()

        loop
            exitwhen i > MAX_TALENT_CAT_SLOTS * 3
            call TalentButtonUI(this.btns[i]).show()
            set i = i + 1
        endloop
    endmethod

    method updateInfo takes integer talentId returns nothing

        call Title(this.name).setText(s__TalentsTitle[talentId])
        call Text(this.description).setText(s__TalentsDesc[talentId])

        call Title(this.name).show()
        call Text(this.description).show()
    endmethod

    static method make takes string id returns TalentsUI
        local TalentsUI obj = TalentsUI.allocate()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call TalentsUI.make("TalentsWindow")
    endmethod

    static method makeAllButtons takes nothing returns nothing
        local Talent talent = 0
        local integer i = 0

        loop
            exitwhen i == MAX_TALENT_CAT_SLOTS

            set talent = TalentManager.get(i)
            if talent > 0 then
                if talent.isResource() then
                    set lj_talent = talent
                    call ExecuteFunc("TalentButtonUI_createResourcesFrame")
                endif
            endif

            set i = i + 1
        endloop
    endmethod

    static method makeAttButtons takes nothing returns nothing
        local TalentsUI obj = lj_int

        local integer i = 0
        local real x = .085
        local real y = .42

        loop
            exitwhen i == MAX_TALENT_CAT_SLOTS
            set lj_int2 = i
            set lj_int3 = Background(obj.attBg).frame
            set lj_real = x
            set lj_real2 = y

            call ExecuteFunc("TalentButtonUI_createArmyFrame")

            set obj.btns[i] = lj_int2
            set uiElement(obj.btns[i]).parent = obj

            set i = i + 1

            set x = x + .041
            if i == 4 or i == 8 then
                set y = y - .041
                set x = .085
            endif
        endloop
    endmethod

    static method makeHeroButtons takes nothing returns nothing
        local TalentsUI obj = lj_int

        local integer i = MAX_TALENT_CAT_SLOTS * 2
        local real x = .59
        local real y = .42

        loop
            exitwhen i == MAX_TALENT_CAT_SLOTS * 3
            set lj_int2 = i
            set lj_int3 = Background(obj.heroBg).frame
            set lj_real = x
            set lj_real2 = y

            call ExecuteFunc("TalentButtonUI_createHeroFrame")

            set obj.btns[i] = lj_int2
            set uiElement(obj.btns[i]).parent = obj

            set i = i + 1

            set x = x + .041
            if i == 28 or i == 32 then
                set y = y - .041
                set x = .59
            endif
        endloop
    endmethod

    static method makeResButtons takes nothing returns nothing
        local TalentsUI obj = lj_int

        local integer i = MAX_TALENT_CAT_SLOTS
        local real x = .335
        local real y = .42

        loop
            exitwhen i == MAX_TALENT_CAT_SLOTS * 2
            set lj_int2 = i
            set lj_int3 = Background(obj.resBg).frame
            set lj_real = x
            set lj_real2 = y

            call ExecuteFunc("TalentButtonUI_createFrame")

            set obj.btns[i] = lj_int2
            set uiElement(obj.btns[i]).parent = obj

            set i = i + 1

            set x = x + .041
            if i == 16 or i == 20 then
                set y = y - .041
                set x = .335
            endif
        endloop

        set lj_int2 = 36
        set lj_int3 = Background(obj.resBg).frame
        set lj_real = .4
        set lj_real2 = .275
        call ExecuteFunc("TalentButtonUI_createFrame")
        set obj.btns[36] = lj_int2
        set uiElement(obj.btns[36]).parent = obj
    endmethod
endstruct

// Обёртки: метод структуры нельзя назвать строкой (ExecuteFunc, Signal.connect,
// Spell.onLoopMethod), её имя знает только сборка (см. README, «Шаг 5»).
function TalentsUI_makeAttButtons takes nothing returns nothing
    call TalentsUI.makeAttButtons()
endfunction

function TalentsUI_makeHeroButtons takes nothing returns nothing
    call TalentsUI.makeHeroButtons()
endfunction

function TalentsUI_makeResButtons takes nothing returns nothing
    call TalentsUI.makeResButtons()
endfunction
