integer si__SplitedString_F = 0
integer si__SplitedString_I = 0
integer array si__SplitedString_V
string array s___SplitedString_parts
integer array s__SplitedString_parts

//Generated allocator of SplitedString
function s__SplitedString__allocate takes nothing returns integer
    local integer this_ = si__SplitedString_F
    if this_ != 0 then
        set si__SplitedString_F = si__SplitedString_V[this_]
    else
        set si__SplitedString_I = si__SplitedString_I + 1
        set this_ = si__SplitedString_I
    endif
    if this_ > 254 then
        return 0
    endif
    set s__SplitedString_parts[this_] = (this_ - 1) * 32
    set si__SplitedString_V[this_] = -1
    return this_
endfunction

//Generated destructor of SplitedString
function s__SplitedString_deallocate takes integer this_ returns nothing
    if this_ == null then
        return
    elseif si__SplitedString_V[this_] != -1 then
        return
    endif
    set si__SplitedString_V[this_] = si__SplitedString_F
    set si__SplitedString_F = this_
endfunction

function s__SplitedString_make takes string text, string sep returns integer
    local integer self = s__SplitedString__allocate()
    local integer len = StringLength(text)
    local integer last = 0
    local string sub = ""
    local integer ai = 0
    local integer i = 0

    loop
        exitwhen i >= len
        set sub = SubString(text, i, i + 1)

        if sub == sep then
            set s___SplitedString_parts[s__SplitedString_parts[self] + ai] = SubString(text, last, i)
            call error(s___SplitedString_parts[s__SplitedString_parts[self] + ai])
            set ai = ai + 1
            set last = i + 1
        endif

        set i = i + 1
    endloop

    set s___SplitedString_parts[s__SplitedString_parts[self] + ai] = SubString(text, last, i)
    call error(s___SplitedString_parts[s__SplitedString_parts[self] + ai])

    return self
endfunction 
