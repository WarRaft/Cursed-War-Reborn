struct Shield
    unit target
    real value
    real maxValue
    effect eff

    static method get takes unit target returns integer
        return LoadInteger(hash, GetHandleId(target), StringHash("ShieldStruct"))
    endmethod

    static method make takes unit target, real value, real maxValue returns Shield
        local Shield obj = Shield.allocate()

        set obj.target = target
        set obj.value = value
        set obj.maxValue = maxValue
        set obj.eff = AddSpecialEffectTarget(libShield_EFFECT_PATH, target, libShield_ATTACH)

        call SaveInteger(hash, GetHandleId(target), StringHash("ShieldStruct"), obj)

        return obj
    endmethod
endstruct
