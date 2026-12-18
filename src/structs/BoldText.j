integer ChooseBackdrop

struct BoldText
    string id
    integer index
    integer frame
    string text
    Vector2 pos

    method setText takes string text returns nothing
        set this.text = text
        call SetFrameText(this.frame , text)
    endmethod

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(libFrameBoldText_HASH_ID + "|" + id), StringHash(libFrameBoldText_HASH_ID))
    endmethod

    static method setObj takes string id, BoldText obj returns nothing
        call SaveInteger(hash, StringHash(libFrameBoldText_HASH_ID + "|" + id), StringHash(libFrameBoldText_HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set libFrameBoldText_CUR_INDEX = libFrameBoldText_CUR_INDEX + 1
        if libFrameBoldText_CUR_INDEX > libFrameBoldText_START + libFrameBoldText_SIZE then
            set libFrameBoldText_CUR_INDEX = libFrameBoldText_START
        endif
    endmethod

    static method make takes string id, string text, Vector2 pos returns BoldText
        local BoldText obj = BoldText.allocate()

        set obj.id = id
        set obj.index = libFrameBoldText_START + libFrameBoldText_CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(libFrameBoldText_FRAME_TYPE , ChooseBackdrop , 0 , 0 , obj.index)
        set obj.pos = pos

        call SetFrameAbsolutePoint(obj.frame , 0 , pos.getX() , pos.getY())
        call SetFrameText(obj.frame , text)
        call HideCLayer(obj.frame)

        call BoldText.incIndex()
        call BoldText.setObj(id, obj)

        return obj
    endmethod
endstruct
