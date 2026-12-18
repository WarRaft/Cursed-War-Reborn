struct Text
    string id
    integer index
    integer frame
    string text
    Vector2 pos
    static string HASH_ID = "FrameTextStruct"
    static string FRAME_TYPE = "ChatText1"
    static integer START = 1600
    static integer CUR_INDEX = 0
    static integer SIZE = 100

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(Text.HASH_ID + "|" + id), StringHash(Text.HASH_ID))
    endmethod

    static method setObj takes string id, Text obj returns nothing
        call SaveInteger(hash, StringHash(Text.HASH_ID + "|" + id), StringHash(Text.HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set Text.CUR_INDEX = Text.CUR_INDEX + 1
        if Text.CUR_INDEX > Text.START + Text.SIZE then
            set Text.CUR_INDEX = Text.START
        endif
    endmethod

    method setText takes string text returns nothing
        set this.text = text
        call SetFrameText(this.frame , text)
    endmethod

    static method make takes string id, integer parent, string text, Vector2 pos returns Text
        local Text obj = Text.allocate()

        set obj.id = id
        set obj.index = Text.START + Text.CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(Text.FRAME_TYPE , parent , 0 , 0 , obj.index)
        set obj.pos = pos

        call SetFrameAbsolutePoint(obj.frame , 0 , pos.getX() , pos.getY())
        call SetFrameText(obj.frame , text)
        call HideCLayer(obj.frame)

        call Text.incIndex()
        call Text.setObj(id, obj)

        return obj
    endmethod
endstruct
