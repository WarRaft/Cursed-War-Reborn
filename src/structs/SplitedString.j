struct SplitedString
    string array parts[32]

    static method make takes string text, string sep returns SplitedString
        local SplitedString self = SplitedString.allocate()
        local integer len = StringLength(text)
        local integer last = 0
        local string sub = ""
        local integer ai = 0
        local integer i = 0

        loop
            exitwhen i >= len
            set sub = SubString(text, i, i + 1)

            if sub == sep then
                set self.parts[ai] = SubString(text, last, i)
                call error(self.parts[ai])
                set ai = ai + 1
                set last = i + 1
            endif

            set i = i + 1
        endloop

        set self.parts[ai] = SubString(text, last, i)
        call error(self.parts[ai])

        return self
    endmethod
endstruct
