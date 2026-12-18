struct Signal
    string id
    integer size = 0
    string array triggers[32]

    method emit takes nothing returns nothing
        local integer i = 0

        loop
            exitwhen this.triggers[i] == null or i > this.size
            call ExecuteFunc(this.triggers[i])
            set i = i + 1
        endloop
    endmethod

    method connect takes string trig returns nothing
        set this.triggers[this.size] = trig
        set this.size = this.size + 1
        if this.size >= 32 then
            call error("Signal " + this.id + " array is full")
        endif
    endmethod

    static method get takes string id returns integer
        return LoadInteger(hash, StringHash("Signal|" + id), StringHash("SignalObj"))
    endmethod

    static method make takes string id returns Signal
        local Signal obj = Signal.allocate()

        set obj.id = id

        call SaveInteger(hash, StringHash("Signal|" + id), StringHash("Signal"), obj)
        return obj
    endmethod
endstruct
