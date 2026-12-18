struct Title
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
        return LoadInteger(hash, StringHash(libFrameTitle_HASH_ID + "|" + id), StringHash(libFrameTitle_HASH_ID))
    endmethod

    static method setObj takes string id, Title obj returns nothing
        call SaveInteger(hash, StringHash(libFrameTitle_HASH_ID + "|" + id), StringHash(libFrameTitle_HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set libFrameTitle_CUR_INDEX = libFrameTitle_CUR_INDEX + 1
        if libFrameTitle_CUR_INDEX > libFrameTitle_START + libFrameTitle_SIZE then
            set libFrameTitle_CUR_INDEX = libFrameTitle_START
        endif
    endmethod

    static method make takes string id, integer parent, string text, Vector2 pos returns Title
        local Title obj = Title.allocate()

        set obj.id = id
        set obj.index = libFrameTitle_START + libFrameTitle_CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(libFrameTitle_FRAME_TYPE , parent , 0 , 0 , obj.index)
        set obj.pos = pos

        call SetFrameAbsolutePoint(obj.frame , 0 , pos.getX() , pos.getY())
        call SetFrameText(obj.frame , text)
        call HideCLayer(obj.frame)

        call Title.incIndex()
        call Title.setObj(id, obj)

        return obj
    endmethod
endstruct
