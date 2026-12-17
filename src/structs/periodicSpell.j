integer si__periodicSpell_F = 0
integer si__periodicSpell_I = 0
integer array si__periodicSpell_V
integer array s__periodicSpell_spellStruct
trigger st__periodicSpell_destroy

//Generated method caller for periodicSpell.destroy
function sc__periodicSpell_destroy takes integer this_ returns nothing
    set f__arg_this = this_
    call TriggerEvaluate(st__periodicSpell_destroy)
endfunction

//Generated allocator of periodicSpell
function s__periodicSpell__allocate takes nothing returns integer
    local integer this_ = si__periodicSpell_F
    if this_ != 0 then
        set si__periodicSpell_F = si__periodicSpell_V[this_]
    else
        set si__periodicSpell_I = si__periodicSpell_I + 1
        set this_ = si__periodicSpell_I
    endif
    if this_ > 8190 then
        return 0
    endif

    set s__periodicSpell_spellStruct[this_] = 0
    set si__periodicSpell_V[this_] = -1
    return this_
endfunction

//Generated destructor of periodicSpell
function s__periodicSpell_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__periodicSpell_V[this_] != -1 then
        return
    endif
    set si__periodicSpell_V[this_] = si__periodicSpell_F
    set si__periodicSpell_F = this_
endfunction

function s__periodicSpell_structToTimer takes integer this_, timer t returns nothing
    call SaveInteger(hash, GetHandleId(t), StringHash("periodicSpell"), this_)
endfunction

function s__periodicSpell_structFromTimer takes timer t returns integer
    return LoadInteger(hash, GetHandleId(t), StringHash("periodicSpell"))
endfunction

function s__periodicSpell_getCurrentStruct takes nothing returns integer
    return s__periodicSpell_structFromTimer(bj_timer)
endfunction

function s__periodicSpell_toUnit takes integer this_, unit target, string id returns nothing
    call SaveInteger(hash, GetHandleId(target), StringHash(id), this_)
endfunction

function s__periodicSpell_fromUnit takes unit target, string id returns integer
    return LoadInteger(hash, GetHandleId(target), StringHash(id))
endfunction

function s__periodicSpell_clearUnit takes integer this_, unit target, string id returns nothing
    if target == null and s__Spell_handleId[s__periodicSpell_spellStruct[this_]] > 0 then
        call SaveInteger(hash, s__Spell_handleId[s__periodicSpell_spellStruct[this_]], StringHash(id), 0)
    else
        call SaveInteger(hash, GetHandleId(target), StringHash(id), 0)
    endif
endfunction

function s__periodicSpell_saveToDispersibleList takes integer this_ returns nothing
    local integer handleId = GetHandleId(s__Spell_target[s__periodicSpell_spellStruct[this_]])
    local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1

    set s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] = i
    call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), this_)
    call SaveInteger(hash, handleId, StringHash("Dispersible | Count"), i)
endfunction

function s__periodicSpell_removeFromDispersibleList takes integer this_ returns nothing
    local integer handleId = GetHandleId(s__Spell_target[s__periodicSpell_spellStruct[this_]])
    local integer count = LoadInteger(hash, handleId, StringHash("Dispersible | Count"))
    local integer i = s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] + 1
    local integer ps = 0

    call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]])), 0)

    loop
        exitwhen i > count
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
        if ps != 0 then
            set s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]] = s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]] - 1
        endif

        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
        call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), ps)
        set i = i + 1
    endloop

    set i = s__Spell_dispersibleId[s__periodicSpell_spellStruct[this_]] + 1

    loop
        exitwhen i > count
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)))
        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(s__Spell_dispersibleId[s__periodicSpell_spellStruct[ps]])), ps)
        call SaveInteger(hash, handleId, StringHash("Dispersible | Temp | Spell" + I2S(i)), 0)
        set i = i + 1
    endloop
endfunction

function s__periodicSpell_dispelAll takes unit target returns nothing
    local integer handleId = GetHandleId(target)
    local integer i = LoadInteger(hash, handleId, StringHash("Dispersible | Count")) + 1
    local integer ps = 0

    loop
        exitwhen i <= 0
        set ps = LoadInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)))
        if ps != 0 then
            call sc__periodicSpell_destroy(ps)
        endif
        call SaveInteger(hash, handleId, StringHash("Dispersible | Spell" + I2S(i)), 0)
        set i = i - 1
    endloop
endfunction

function s__periodicSpell_onLoop takes nothing returns nothing
    local integer spell = s__periodicSpell_structFromTimer(GetExpiredTimer())

    if s__periodicSpell_spellStruct[spell] == 0 then
        call error("Empty Spell struct at periodicSpell")
        return
    endif

    if s__Spell_isExpired[s__periodicSpell_spellStruct[spell]] then
        set s__Spell_time[s__periodicSpell_spellStruct[spell]] = s__Spell_time[s__periodicSpell_spellStruct[spell]] - s__Spell_periodic[s__periodicSpell_spellStruct[spell]]
    endif

    if s__Spell_time[s__periodicSpell_spellStruct[spell]] > 0. then
        set lj_unit = s__Spell_caster[s__periodicSpell_spellStruct[spell]]
        set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[spell]]
        call ExecuteFunc(s__Spell_onLoopMethod[s__periodicSpell_spellStruct[spell]])
    else
        if s__Spell_isOnce[s__periodicSpell_spellStruct[spell]] then
            call sc__periodicSpell_destroy(spell)
        else
            set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[spell]]
            call ExecuteFunc(s__Spell_onEndMethod[s__periodicSpell_spellStruct[spell]])
        endif
    endif
endfunction

function s__periodicSpell_reload takes integer this_, real newTime, real newPeriodic, boolean isExpired returns nothing
    if s__periodicSpell_spellStruct[this_] == 0 then
        call error("Empty Spell struct at periodicSpell")
        return
    endif

    call FlushChildHashtable(hash, GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]]))
    call DestroyTimer(s__Spell_t[s__periodicSpell_spellStruct[this_]])

    set s__Spell_time[s__periodicSpell_spellStruct[this_]] = newTime
    set s__Spell_periodic[s__periodicSpell_spellStruct[this_]] = newPeriodic
    set s__Spell_isExpired[s__periodicSpell_spellStruct[this_]] = isExpired

    set s__Spell_t[s__periodicSpell_spellStruct[this_]] = CreateTimer()
    call s__periodicSpell_structToTimer(this_, s__Spell_t[s__periodicSpell_spellStruct[this_]])
    call TimerStart(s__Spell_t[s__periodicSpell_spellStruct[this_]], newPeriodic, true, function s__periodicSpell_onLoop)
endfunction 

function s__periodicSpell_newWithStruct takes integer spell returns integer
    local integer obj = s__periodicSpell__allocate()

    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT + 1

    set s__periodicSpell_spellStruct[obj] = spell

    set s__Spell_t[s__periodicSpell_spellStruct[obj]] = CreateTimer()
    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[obj]]
    call s__periodicSpell_structToTimer(obj, s__Spell_t[s__periodicSpell_spellStruct[obj]])

    if s__Spell_isDispersible[spell] and s__Spell_target[spell] != null then
        call s__periodicSpell_saveToDispersibleList(obj)
    endif

    call ExecuteFunc(s__Spell_onCastMethod[spell])

    call TimerStart(s__Spell_t[s__periodicSpell_spellStruct[obj]], s__Spell_periodic[spell], true, function s__periodicSpell_onLoop)
    return obj
endfunction

function s__periodicSpell_destroy takes integer this_ returns nothing
    local integer timerHandle = GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]])

    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT - 1

    if s__periodicSpell_spellStruct[this_] == 0 then
        call error(s__Spell_name[s__periodicSpell_spellStruct[this_]] + " - Empty Spell struct at periodicSpell")
    endif

    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[this_]]
    if s__Spell_isDispersible[s__periodicSpell_spellStruct[this_]] then
        call s__periodicSpell_removeFromDispersibleList(this_)
    endif
    call sc__Spell_destroy(s__periodicSpell_spellStruct[this_])
    call SaveInteger(hash, timerHandle, StringHash("periodicSpell"), 0)

    set s__periodicSpell_spellStruct[this_] = 0

    call s__periodicSpell_deallocate(this_)
endfunction

//Functions for BigArrays:
function sa__periodicSpell_destroy takes nothing returns boolean
    local integer this_ = f__arg_this
    local integer timerHandle = GetHandleId(s__Spell_t[s__periodicSpell_spellStruct[this_]])
    set PERIODIC_SPELLS_COUNT = PERIODIC_SPELLS_COUNT - 1
    if s__periodicSpell_spellStruct[this_] == 0 then
        call error(s__Spell_name[s__periodicSpell_spellStruct[this_]] + " - Empty Spell struct at periodicSpell")
    endif
    set bj_timer = s__Spell_t[s__periodicSpell_spellStruct[this_]]
    if s__Spell_isDispersible[s__periodicSpell_spellStruct[this_]] then
        call s__periodicSpell_removeFromDispersibleList(this_)
    endif
    call sc__Spell_destroy(s__periodicSpell_spellStruct[this_])
    call SaveInteger(hash, timerHandle, StringHash("periodicSpell"), 0)
    set s__periodicSpell_spellStruct[this_] = 0
    call s__periodicSpell_deallocate(this_)
    return true
endfunction
