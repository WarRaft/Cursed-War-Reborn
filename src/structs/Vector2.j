struct Vector2
    unit target
    real targetX
    real targetY

    method getX takes nothing returns real
        if this.target != null then
            return GetUnitX(this.target)
        elseif this.targetX != null then
            return this.targetX
        endif
        return 0.
    endmethod

    method getY takes nothing returns real
        if this.target != null then
            return GetUnitY(this.target)
        elseif this.targetY != null then
            return this.targetY
        endif
        return 0.
    endmethod

    static method makeFromUnit takes unit target returns Vector2
        local Vector2 vector = Vector2.allocate()

        set vector.target = target

        return vector
    endmethod

    static method makeFromPoint takes real x, real y returns Vector2
        local Vector2 vector = Vector2.allocate()

        set vector.targetX = x
        set vector.targetY = y

        return vector
    endmethod

    static method fromXY takes real x, real y returns Vector2
        return Vector2.makeFromPoint(x, y)
    endmethod

    method operator x takes nothing returns real
        return this.getX()
    endmethod

    method operator y takes nothing returns real
        return this.getY()
    endmethod

    method getPolarX takes real range, real angle returns real
        return polarX(this.getX() , range , angle)
    endmethod

    method getPolarY takes real range, real angle returns real
        return polarY(this.getY() , range , angle)
    endmethod

    method destroy takes nothing returns nothing
        set this.target = null
        set this.targetX = 0.
        set this.targetY = 0.

        call this.deallocate()
    endmethod
endstruct
