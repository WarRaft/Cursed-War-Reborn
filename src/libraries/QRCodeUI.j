struct QRCodeUI extends uiElement
    integer url
    integer qrcode

    static method get takes integer id returns integer
        return LoadInteger(hash, StringHash("customUI" + "|" + I2S(id)), StringHash("customUIObj"))
    endmethod

    method onUIInit takes nothing returns nothing
        set this.qrcode = Icon.make("QRCode", GetGameUI(), "qrtg.tga", Vector2.makeFromPoint(.005, .0125), Vector2.makeFromPoint(.075, .075))
        call Icon(this.qrcode).show()

        set this.url = Text.make("QRText", GetGameUI(), "t.me/librehub", Vector2.makeFromPoint(.0385, .019))
        call Text(this.url).show()
    endmethod

    static method make takes string id returns QRCodeUI
        local QRCodeUI obj = QRCodeUI.allocate()
        set obj.id = id
        call SaveInteger(hash, StringHash("customUI|" + I2S(CUSTOM_UI_ELEMENTS_COUNT)), StringHash("customUIObj"), obj)
        call SaveInteger(hash, StringHash("customUI|String|" + id), StringHash("customUIObj"), obj)
        set CUSTOM_UI_ELEMENTS_COUNT = CUSTOM_UI_ELEMENTS_COUNT + 1
        return obj
    endmethod

    static method init takes nothing returns nothing
        call QRCodeUI.make("QRCode")
    endmethod
endstruct
