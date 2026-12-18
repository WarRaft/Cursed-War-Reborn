struct circleEffect
    timer t
    integer vector
    string path
    integer count
    real range
    boolean isSpinning
    effect array effects[32]

    // Хранение списка эффектов
    static method onLoop takes nothing returns nothing
        local integer eff = LoadInteger(hash, GetHandleId(GetExpiredTimer()), StringHash("circleEffect|Struct"))
        local real angle = 0
        local integer i = 0
        local real eX = 0
        local real eY = 0

        loop
            exitwhen i >= circleEffect(eff).count
            set angle = GetEffectYaw(circleEffect(eff).effects[i])
            set eX = polarX(Vector2(circleEffect(eff).vector).getX() , circleEffect(eff).range , angle)
            set eY = polarY(Vector2(circleEffect(eff).vector).getY() , circleEffect(eff).range , angle)

            call SetEffectX(circleEffect(eff).effects[i] , eX)
            call SetEffectY(circleEffect(eff).effects[i] , eY)
            call SetEffectYaw(circleEffect(eff).effects[i] , angle + 1.)
            set i = i + 1
        endloop
    endmethod

    method toTimer takes nothing returns nothing
        call SaveInteger(hash, GetHandleId(this.t), StringHash("circleEffect|Struct"), this)
    endmethod

    static method make takes string path, integer count, Vector2 vector, real range, boolean isSpinning returns circleEffect
        local circleEffect eff = circleEffect.allocate()
        local real angle = 0
        local integer i = 0
        local real eX = 0
        local real eY = 0

        set eff.path = path
        set eff.count = count
        set eff.range = range
        set eff.isSpinning = isSpinning
        set eff.vector = vector

        set angle = 360. / count

        loop
            exitwhen i >= eff.count
            set eX = polarX(vector.getX() , range , angle * i)
            set eY = polarY(vector.getY() , range , angle * i)
            set eff.effects[i] = AddSpecialEffect(path, eX, eY)
            call SetEffectYaw(eff.effects[i] , angle * i)
            set i = i + 1
        endloop

        if isSpinning then
            set eff.t = CreateTimer()
            call eff.toTimer()
        endif

        call TimerStart(eff.t, 0.04, true, function circleEffect.onLoop)

        return eff
    endmethod

    // Метод для перемещения всех эффектов
    method setPosition takes Vector2 vector returns nothing
        local real angle = 0
        local integer i = 0
        local real eX = 0
        local real eY = 0

        set angle = 360. / this.count

        loop
            exitwhen i >= this.count
            set eX = polarX(vector.getX() , this.range , angle * i)
            set eY = polarY(vector.getY() , this.range , angle * i)
            call SetEffectX(this.effects[i] , eX)
            call SetEffectY(this.effects[i] , eY)
            call SetEffectYaw(this.effects[i] , angle * i)
            set i = i + 1
        endloop
    endmethod

    // Метод для удаления всех эффектов
    method destroyEffects takes nothing returns nothing
        local integer i = 0
        loop
            exitwhen i >= this.count
            call DestroyEffect(this.effects[i])
            set i = i + 1
        endloop
        set this.count = 0 // Сбрасываем счетчик эффектов
    endmethod

    // Метод для уничтожения блока эффектов
    method destroy takes nothing returns nothing
        call this.destroyEffects()

        call DestroyTimer(this.t)

        set this.vector = 0
        set this.isSpinning = false
        set this.t = null

        call this.deallocate()
    endmethod
endstruct
