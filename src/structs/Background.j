struct Background
    string id
    integer index
    integer frame
    Vector2 pos
    Vector2 size

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(libFrameBackground_HASH_ID + "|" + id), StringHash(libFrameBackground_HASH_ID))
    endmethod

    static method setObj takes string id, Background obj returns nothing
        call SaveInteger(hash, StringHash(libFrameBackground_HASH_ID + "|" + id), StringHash(libFrameBackground_HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set libFrameBackground_CUR_INDEX = libFrameBackground_CUR_INDEX + 1
        if libFrameBackground_CUR_INDEX > libFrameBackground_START + libFrameBackground_SIZE then
            set libFrameBackground_CUR_INDEX = libFrameBackground_START
        endif
    endmethod

    static method make takes string id, Vector2 pos, Vector2 size returns Background
        local Background obj = Background.allocate()

        set obj.id = id
        set obj.index = libFrameBackground_START + libFrameBackground_CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(libFrameBackground_FRAME_TYPE , GetGameUI() , 0 , 0 , obj.index)
        set obj.pos = pos
        set obj.size = size

        call SetCLayoutFrameSize(obj.frame , size.getX() , size.getY())
        call SetFrameAbsolutePoint(obj.frame , 4 , pos.getX() , pos.getY())
        call HideCLayer(obj.frame)

        call Background.incIndex()
        call Background.setObj(id, obj)

        return obj
    endmethod
endstruct
