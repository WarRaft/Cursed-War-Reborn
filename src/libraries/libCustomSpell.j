function libCustomSpell_onCastActions takes nothing returns nothing
    local integer spell = 0
    local spellData data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if GetSpellAbilityId() == s__customSpell_abilityId[spell] and sc__customSpell_conditions(spell) then

            set data = spellData.allocate()
            set data.abilityId = s__customSpell_abilityId[spell]
            set data.caster = GetTriggerUnit()
            set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
            set data.target = GetSpellTargetUnit()
            set data.casterPos = Vector2.makeFromUnit(data.caster)
            set data.targetPos = Vector2.makeFromUnit(data.target)
            set data.pointPos = Vector2.makeFromPoint(GetSpellTargetX(), GetSpellTargetY())
            set data.user = User.get(getOwnerId(data.caster))
            set data.isTargetAlly = isUnitAlly(data.caster , data.target)

            call sc__customSpell_onCast(spell, data)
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
    local integer spell = 0
    local spellData data = 0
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
                set filter = Filter(function libCustomSpell_hasSpellFilter)
                call GroupEnumUnitsInRange(g, 0, 0, 999999999, filter)
                loop
                    set dummy = FirstOfGroup(g)
                    exitwhen dummy == null
                    if sc__customSpell_periodicConditions(spell, dummy) then
                        set data = spellData.allocate()
                        set data.abilityId = s__customSpell_abilityId[spell]
                        set data.caster = dummy
                        set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
                        set data.user = User.get(getOwnerId(data.caster))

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

function libCustomSpell_onDeathActions takes nothing returns nothing
    local integer spell = 0
    local spellData data = 0
    local integer i = 0

    loop
        exitwhen i >= CUSTOM_SPELLS_COUNT
        set spell = LoadInteger(hash, StringHash("customSpell" + "|" + I2S(i)), StringHash("customSpellObj"))
        if not s__customSpell_needAbilityForDeath[spell] or GetUnitAbilityLevel(GetTriggerUnit(), s__customSpell_abilityId[spell]) > 0 and sc__customSpell_deathConditions(spell, GetTriggerUnit()) then

            set data = spellData.allocate()
            set data.abilityId = s__customSpell_abilityId[spell]
            set data.caster = GetTriggerUnit()
            set data.level = GetUnitAbilityLevel(data.caster, data.abilityId)
            set data.user = User.get(getOwnerId(data.caster))

            call sc__customSpell_onDeath(spell, data)
        endif
        set i = i + 1
    endloop
endfunction

function libCustomSpell_init takes nothing returns nothing
    call addCastTrigger(function libCustomSpell_onCastActions , null)
    call addPeriodicTrigger(function libCustomSpell_onPeriodicActions , null , 0.1)
    call addDeathTrigger(function libCustomSpell_onDeathActions , null)
endfunction
