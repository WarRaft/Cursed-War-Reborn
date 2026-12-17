integer si__circleEffect_F = 0
integer si__circleEffect_I = 0
integer array si__circleEffect_V
effect array s___circleEffect_effects
integer array s__circleEffect_effects
timer array s__circleEffect_t
integer array s__circleEffect_vector
string array s__circleEffect_path
integer array s__circleEffect_count
real array s__circleEffect_range
boolean array s__circleEffect_isSpinning
trigger st__circleEffect_fromTimer

//Generated allocator of circleEffect
function s__circleEffect__allocate takes nothing returns integer
    local integer this_ = si__circleEffect_F
    if this_ != 0 then
        set si__circleEffect_F = si__circleEffect_V[this_]
    else
        set si__circleEffect_I = si__circleEffect_I + 1
        set this_ = si__circleEffect_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__circleEffect_effects[this_] = (this_ - 1) * 32
    set si__circleEffect_V[this_] = -1
    return this_
endfunction

//Generated destructor of circleEffect
function s__circleEffect_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__circleEffect_V[this_] != -1 then
        return
    endif
    set si__circleEffect_V[this_] = si__circleEffect_F
    set si__circleEffect_F = this_
endfunction

// Хранение списка эффектов
function s__circleEffect_onLoop takes nothing returns nothing
    local integer eff = LoadInteger(hash, GetHandleId(GetExpiredTimer()), StringHash("circleEffect|Struct"))
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    loop
        exitwhen i >= s__circleEffect_count[eff]
        set angle = GetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i])
        set eX = polarX(sc__Vector2_getX(s__circleEffect_vector[eff]) , s__circleEffect_range[eff] , angle)
        set eY = polarY(sc__Vector2_getY(s__circleEffect_vector[eff]) , s__circleEffect_range[eff] , angle)

        call SetEffectX(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , eX)
        call SetEffectY(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , angle + 1.)
        set i = i + 1
    endloop
endfunction

function s__circleEffect_toTimer takes integer this_ returns nothing
    call SaveInteger(hash, GetHandleId(s__circleEffect_t[this_]), StringHash("circleEffect|Struct"), this_)
endfunction

function s__circleEffect_make takes string path, integer count, integer vector, real range, boolean isSpinning returns integer
    local integer eff = s__circleEffect__allocate()
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    set s__circleEffect_path[eff] = path
    set s__circleEffect_count[eff] = count
    set s__circleEffect_range[eff] = range
    set s__circleEffect_isSpinning[eff] = isSpinning
    set s__circleEffect_vector[eff] = vector

    set angle = 360. / count

    loop
        exitwhen i >= s__circleEffect_count[eff]
        set eX = polarX(sc__Vector2_getX(vector) , range , angle * i)
        set eY = polarY(sc__Vector2_getY(vector) , range , angle * i)
        set s___circleEffect_effects[s__circleEffect_effects[eff] + i] = AddSpecialEffect(path, eX, eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[eff] + i] , angle * i)
        set i = i + 1
    endloop

    if isSpinning then
        set s__circleEffect_t[eff] = CreateTimer()
        call s__circleEffect_toTimer(eff)
    endif

    call TimerStart(s__circleEffect_t[eff], 0.04, true, function s__circleEffect_onLoop)

    return eff
endfunction

// Метод для перемещения всех эффектов
function s__circleEffect_setPosition takes integer this_, integer vector returns nothing
    local real angle = 0
    local integer i = 0
    local real eX = 0
    local real eY = 0

    set angle = 360. / s__circleEffect_count[this_]

    loop
        exitwhen i >= s__circleEffect_count[this_]
        set eX = polarX(sc__Vector2_getX(vector) , s__circleEffect_range[this_] , angle * i)
        set eY = polarY(sc__Vector2_getY(vector) , s__circleEffect_range[this_] , angle * i)
        call SetEffectX(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , eX)
        call SetEffectY(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , eY)
        call SetEffectYaw(s___circleEffect_effects[s__circleEffect_effects[this_] + i] , angle * i)
        set i = i + 1
    endloop
endfunction

// Метод для удаления всех эффектов
function s__circleEffect_destroyEffects takes integer this_ returns nothing
    local integer i = 0
    loop
        exitwhen i >= s__circleEffect_count[this_]
        call DestroyEffect(s___circleEffect_effects[s__circleEffect_effects[this_] + i])
        set i = i + 1
    endloop
    set s__circleEffect_count[this_] = 0 // Сбрасываем счетчик эффектов
endfunction

// Метод для уничтожения блока эффектов
function s__circleEffect_destroy takes integer this_ returns nothing
    call s__circleEffect_destroyEffects(this_)

    call DestroyTimer(s__circleEffect_t[this_])

    set s__circleEffect_vector[this_] = 0
    set s__circleEffect_isSpinning[this_] = false
    set s__circleEffect_t[this_] = null

    call s__circleEffect_deallocate(this_)
endfunction

function sa__circleEffect_fromTimer takes nothing returns boolean

    set f__result_integer = LoadInteger(hash, GetHandleId(GetExpiredTimer()), StringHash("circleEffect|Struct"))
    return true
endfunction
