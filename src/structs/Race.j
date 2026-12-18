struct Race
    string id
    integer unitId
    integer baseId
    integer towerId
    integer barrackId

    static method get takes string id returns Race
        return LoadInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"))
    endmethod

    static method make takes string id, integer unitId, integer baseId, integer towerId, integer barrackId returns Race
        local Race obj = Race.allocate()

        set obj.id = id
        set obj.unitId = unitId
        set obj.baseId = baseId
        set obj.towerId = towerId
        set obj.barrackId = barrackId

        call SaveInteger(hash, StringHash("RaceStruct|" + id), StringHash("RaceStruct"), obj)

        return obj
    endmethod
endstruct
