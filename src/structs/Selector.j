struct Selector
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

    static method get takes string id returns Selector
        return LoadInteger(hash, StringHash(libFrameSelector_HASH_ID + "|" + id), StringHash(libFrameSelector_HASH_ID))
    endmethod

    static method setObj takes string id, Selector obj returns nothing
        call SaveInteger(hash, StringHash(libFrameSelector_HASH_ID + "|" + id), StringHash(libFrameSelector_HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set libFrameSelector_CUR_INDEX = libFrameSelector_CUR_INDEX + 1
        if libFrameSelector_CUR_INDEX > libFrameSelector_START + libFrameSelector_SIZE then
            set libFrameSelector_CUR_INDEX = libFrameSelector_START
        endif
    endmethod

    method setPos takes Vector2 position returns nothing
        set this.pos = Vector2.makeFromPoint(position.getX(), position.getY() + .05)
        call SetFrameAbsolutePoint(this.frame , 0 , this.pos.getX() , this.pos.getY())
    endmethod

    static method make takes string id, Vector2 pos, Vector2 size returns Selector
        local Selector obj = Selector.allocate()

        set obj.id = id
        set obj.index = libFrameSelector_START + libFrameSelector_CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(libFrameSelector_FRAME_TYPE , GetGameUI() , 0 , 0 , obj.index)
        set obj.pos = pos
        set obj.size = size

        call SetCLayoutFrameSize(obj.frame , size.getX() , size.getY())
        call SetFrameAbsolutePoint(obj.frame , 0 , pos.getX() , pos.getY())
        call HideCLayer(obj.frame)

        call Selector.incIndex()
        call Selector.setObj(id, obj)

        return obj
    endmethod
endstruct
