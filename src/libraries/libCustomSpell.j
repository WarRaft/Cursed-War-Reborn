function libCustomSpell_onCastActions takes nothing returns nothing
    local customSpell spell = 0
    local spellData data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if GetSpellAbilityId() == spell.abilityId and spell.conditions() then

            set data = spellData.allocate()
            set data.abilityId = spell.abilityId
            set data.caster = GetTriggerUnit()
            set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
            set data.target = GetSpellTargetUnit()
            set data.casterPos = Vector2.makeFromUnit(data.caster)
            set data.targetPos = Vector2.makeFromUnit(data.target)
            set data.pointPos = Vector2.makeFromPoint(GetSpellTargetX(), GetSpellTargetY())
            set data.user = User.get(getOwnerId(data.caster))
            set data.isTargetAlly = isUnitAlly(data.caster , data.target)

            call spell.onCast(data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell_hasSpellFilter takes nothing returns boolean
    return GetUnitAbilityLevel(GetFilterUnit(), lj_int) > 0
endfunction

function libCustomSpell_onPeriodicActions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter = null
    local customSpell spell = 0
    local spellData data = 0
    local integer i = 0
    local unit dummy

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if spell.isPeriodic then
            set spell.currentPeriodicTime = spell.currentPeriodicTime - 0.1
            if spell.currentPeriodicTime <= 0 then
                set spell.currentPeriodicTime = spell.periodicTime

                set lj_int = spell.abilityId
                set filter = Filter(function libCustomSpell_hasSpellFilter)
                call GroupEnumUnitsInRange(g, 0, 0, 999999999, filter)
                loop
                    set dummy = FirstOfGroup(g)
                    exitwhen dummy == null
                    if spell.periodicConditions(dummy) then
                        set data = spellData.allocate()
                        set data.abilityId = spell.abilityId
                        set data.caster = dummy
                        set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
                        set data.user = User.get(getOwnerId(data.caster))

                        call spell.onPeriodic(data)
                    endif
                    call GroupRemoveUnit(g, dummy)
                endloop
            endif
        endif
        set i = i + 1
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function libCustomSpell_onDeathActions takes nothing returns nothing
    local customSpell spell = 0
    local spellData data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if not spell.needAbilityForDeath or GetUnitAbilityLevel(GetTriggerUnit(), spell.abilityId) > 0 and spell.deathConditions(GetTriggerUnit()) then

            set data = spellData.allocate()
            set data.abilityId = spell.abilityId
            set data.caster = GetTriggerUnit()
            set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
            set data.user = User.get(getOwnerId(data.caster))

            call spell.onDeath(data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell_init takes nothing returns nothing
    call addCastTrigger(function libCustomSpell_onCastActions , null)
    call addPeriodicTrigger(function libCustomSpell_onPeriodicActions , null , 0.1)
    call addDeathTrigger(function libCustomSpell_onDeathActions , null)
endfunction
