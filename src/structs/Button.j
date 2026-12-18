struct Button
    string id
    integer index
    integer frame
    string texture
    Vector2 pos
    Vector2 size
    static string HASH_ID = "ButtonStruct"
    static string FRAME_TYPE = "ButtonChat"
    static integer START = 2200
    static integer CUR_INDEX = 0
    static integer SIZE = 100

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(Button.HASH_ID + "|" + id), StringHash(Button.HASH_ID))
    endmethod

    static method setObj takes string id, Button obj returns nothing
        call SaveInteger(hash, StringHash(Button.HASH_ID + "|" + id), StringHash(Button.HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set Button.CUR_INDEX = Button.CUR_INDEX + 1
        if Button.CUR_INDEX > Button.START + Button.SIZE then
            set Button.CUR_INDEX = Button.START
        endif
    endmethod

    static method make takes string id, integer parent, string texture, Vector2 pos, Vector2 size returns Button
        local Button obj = Button.allocate()

        set obj.id = id
        set obj.index = Button.START + Button.CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(Button.FRAME_TYPE , GetGameUI() , 0 , 0 , obj.index)
        set obj.texture = texture
        set obj.pos = pos
        set obj.size = size

        call SetCBackDropFrameTexture(obj.frame , texture , false)
        call SetCLayoutFrameSize(obj.frame , size.getX() , size.getY())
        call SetFrameAbsolutePoint(obj.frame , 4 , pos.getX() , pos.getY())
        call SetCLayerAlpha(obj.frame , 0)

        call Button.incIndex()
        call Button.setObj(id, obj)

        return obj
    endmethod
endstruct
