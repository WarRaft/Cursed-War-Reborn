function libCustomSpell___onCastActions takes nothing returns nothing
    local integer spell = 0
    local integer data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if GetSpellAbilityId() == s__customSpell_abilityId[spell] and sc__customSpell_conditions(spell) then

            set data = s__spellData__allocate()
            set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
            set s__spellData_caster[data] = GetTriggerUnit()
            set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
            set s__spellData_target[data] = GetSpellTargetUnit()
            set s__spellData_casterPos[data] = s__Vector2_makeFromUnit(s__spellData_caster[data])
            set s__spellData_targetPos[data] = s__Vector2_makeFromUnit(s__spellData_target[data])
            set s__spellData_pointPos[data] = s__Vector2_makeFromPoint(GetSpellTargetX() , GetSpellTargetY())
            set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))
            set s__spellData_isTargetAlly[data] = isUnitAlly(s__spellData_caster[data] , s__spellData_target[data])

            call sc__customSpell_onCast(spell, data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell___hasSpellFilter takes nothing returns boolean
    return GetUnitAbilityLevel(GetFilterUnit(), lj_int) > 0
endfunction

function libCustomSpell___onPeriodicActions takes nothing returns nothing
    local group g = CreateGroup()
    local boolexpr filter = null
    local integer spell = 0
    local integer data = 0
    local integer i = 0
    local unit dummy

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if s__customSpell_isPeriodic[spell] then
            set s__customSpell_currentPeriodicTime[spell] = s__customSpell_currentPeriodicTime[spell] - 0.1
            if s__customSpell_currentPeriodicTime[spell] <= 0 then
                set s__customSpell_currentPeriodicTime[spell] = s__customSpell_periodicTime[spell]

                set lj_int = s__customSpell_abilityId[spell]
                set filter = Filter(function libCustomSpell___hasSpellFilter)
                call GroupEnumUnitsInRange(g, 0, 0, 999999999, filter)
                loop
                    set dummy = FirstOfGroup(g)
                    exitwhen dummy == null
                    if sc__customSpell_periodicConditions(spell, dummy) then
                        set data = s__spellData__allocate()
                        set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
                        set s__spellData_caster[data] = dummy
                        set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
                        set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))

                        call sc__customSpell_onPeriodic(spell, data)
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

function libCustomSpell___onDeathActions takes nothing returns nothing
    local integer spell = 0
    local integer data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if not s__customSpell_needAbilityForDeath[spell] or GetUnitAbilityLevel(GetTriggerUnit(), s__customSpell_abilityId[spell]) > 0 and sc__customSpell_deathConditions(spell, GetTriggerUnit()) then

            set data = s__spellData__allocate()
            set s__spellData_abilityId[data] = s__customSpell_abilityId[spell]
            set s__spellData_caster[data] = GetTriggerUnit()
            set s__spellData_level[data] = GetUnitAbilityLevel(s__spellData_caster[data], s__spellData_abilityId[data])
            set s__spellData_user[data] = sc__User_get(getOwnerId(s__spellData_caster[data]))

            call sc__customSpell_onDeath(spell, data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell___init takes nothing returns nothing
    call addCastTrigger(function libCustomSpell___onCastActions , null)
    call addPeriodicTrigger(function libCustomSpell___onPeriodicActions , null , 0.1)
    call addDeathTrigger(function libCustomSpell___onDeathActions , null)
endfunction
