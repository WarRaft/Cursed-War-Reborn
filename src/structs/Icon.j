struct Icon
    string id
    integer index
    integer frame
    string texture
    Vector2 pos
    Vector2 size
    static string HASH_ID = "FrameIconStruct"
    static string FRAME_TYPE = "HeroBackdrop"
    static integer START = 1900
    static integer CUR_INDEX = 0
    static integer SIZE = 100

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(Icon.HASH_ID + "|" + id), StringHash(Icon.HASH_ID))
    endmethod

    static method setObj takes string id, Icon obj returns nothing
        call SaveInteger(hash, StringHash(Icon.HASH_ID + "|" + id), StringHash(Icon.HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set Icon.CUR_INDEX = Icon.CUR_INDEX + 1
        if Icon.CUR_INDEX > Icon.START + Icon.SIZE then
            set Icon.CUR_INDEX = Icon.START
        endif
    endmethod

    method setTexture takes string value returns nothing
        call SetCBackDropFrameTexture(this.frame , value , false)
    endmethod

    static method make takes string id, integer parent, string texture, Vector2 pos, Vector2 size returns Icon
        local Icon obj = Icon.allocate()

        set obj.id = id
        set obj.index = Icon.START + Icon.CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(Icon.FRAME_TYPE , parent , 0 , 0 , obj.index)
        set obj.texture = texture
        set obj.pos = pos
        set obj.size = size

        call SetCBackDropFrameTexture(obj.frame , texture , false)
        call SetCLayoutFrameSize(obj.frame , size.getX() , size.getY())
        call SetFrameAbsolutePoint(obj.frame , 4 , pos.getX() , pos.getY())
        call HideCLayer(obj.frame)

        call Icon.incIndex()
        call Icon.setObj(id, obj)

        return obj
    endmethod
endstruct
