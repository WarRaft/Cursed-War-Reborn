struct Attribute
    string id
    integer index
    integer iconIndex
    integer frame
    integer iconFrame
    string text
    string texture
    Vector2 pos
    Vector2 iconPos
    Vector2 iconSize

    method setText takes string text returns nothing
        set this.text = text
        call SetFrameText(this.frame , text)
    endmethod

    method hide takes nothing returns nothing
        call HideCLayer(this.frame)
        call HideCLayer(this.iconFrame)
    endmethod

    method show takes nothing returns nothing
        call ShowCLayer(this.frame)
        call ShowCLayer(this.iconFrame)
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash(libFrameAttribute_HASH_ID + "|" + id), StringHash(libFrameAttribute_HASH_ID))
    endmethod

    static method setObj takes string id, Attribute obj returns nothing
        call SaveInteger(hash, StringHash(libFrameAttribute_HASH_ID + "|" + id), StringHash(libFrameAttribute_HASH_ID), obj)
    endmethod

    static method incIndex takes nothing returns nothing
        set libFrameAttribute_CUR_INDEX = libFrameAttribute_CUR_INDEX + 1
        if libFrameAttribute_CUR_INDEX > libFrameAttribute_START + libFrameAttribute_SIZE then
            set libFrameAttribute_CUR_INDEX = libFrameAttribute_START
        endif
    endmethod

    static method make takes string id, string text, string texture, Vector2 pos, Vector2 iconPos, Vector2 iconSize returns Attribute
        local Attribute obj = Attribute.allocate()

        set obj.id = id
        set obj.index = libFrameAttribute_START + libFrameAttribute_CUR_INDEX
        set obj.frame = CreateCFrameByTagNameEx(libFrameAttribute_TEXT_FRAME_TYPE , GetGameUI() , 0 , 0 , obj.index)
        set obj.pos = pos

        call SetFrameAbsolutePoint(obj.frame , 0 , pos.getX() , pos.getY())
        call SetFrameText(obj.frame , text)
        call HideCLayer(obj.frame)

        call Attribute.incIndex()

        set obj.iconIndex = libFrameAttribute_START + libFrameAttribute_CUR_INDEX
        set obj.iconFrame = CreateCFrameByTagNameEx(libFrameAttribute_ICON_FRAME_TYPE , GetGameUI() , 0 , 0 , obj.iconIndex)
        set obj.texture = texture
        set obj.iconPos = iconPos
        set obj.iconSize = iconSize

        call SetCBackDropFrameTexture(obj.iconFrame , texture , false)
        call SetCLayoutFrameSize(obj.iconFrame , iconSize.getX() , iconSize.getY())
        call SetFrameAbsolutePoint(obj.iconFrame , 4 , iconPos.getX() , iconPos.getY())
        call HideCLayer(obj.iconFrame)

        call Attribute.incIndex()
        call Attribute.setObj(id, obj)

        return obj
    endmethod
endstruct
