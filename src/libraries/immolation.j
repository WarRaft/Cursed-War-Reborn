constant integer immolation_SPELL_ID = 'A025'
constant integer immolation_DEMON_ID = 'E005'
constant integer immolation_SPELL_DEMON_ID = 'A023'
constant real immolation_MANA_BASE = 4.
constant real immolation_MANA_PER_LEVEL = 2.
constant real immolation_SOLOHERO_PERCENT = .15
constant real immolation_DAMAGE_BASE = 8.
constant real immolation_DAMAGE_DEMON_BASE_COEF = 0.2
constant real immolation_DAMAGE_DEMON_COEF = 0.1
constant real immolation_DAMAGE_PER_LEVEL = 3.
constant real immolation_COOLDOWN = 1.
constant real immolation_RANGE = 200.
constant string immolation_EFFECT_PATH = "Abilities\\Spells\\NightElf\\Immolation\\ImmolationDamage.mdl"

function immolation_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("illidan"))
    local integer user = sc__User_get(getOwnerId(u))
    local group g = CreateGroup()
    local boolexpr filter
    local unit ug

    local real dmg = immolation_DAMAGE_BASE + GetUnitAbilityLevel(u, immolation_SPELL_ID) * immolation_DAMAGE_PER_LEVEL
    local real demondmg = dmg * ( immolation_DAMAGE_DEMON_BASE_COEF + immolation_DAMAGE_DEMON_COEF * GetUnitAbilityLevel(u, immolation_SPELL_DEMON_ID) ) + dmg
    local real demonrange = immolation_RANGE * ( 0.2 * GetUnitAbilityLevel(u, immolation_SPELL_DEMON_ID) ) + immolation_RANGE

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)

    if UnitHasBuffBJ(u, 'BEim') then
        if GetUnitTypeId(u) == immolation_DEMON_ID then
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), demonrange, filter)
        else
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), immolation_RANGE, filter)
        endif
        loop
            set ug = FirstOfGroup(g)
            exitwhen ug == null
            if IsUnitEnemy(ug, GetOwningPlayer(u)) then
                if GetUnitTypeId(u) == immolation_DEMON_ID then
                    call timedEffectTarget(immolation_EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , demondmg * immolation_SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , demondmg)
                else
                    call timedEffectTarget(immolation_EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , dmg * immolation_SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , dmg)
                endif
                if s__User_hasSoloHero(user) then
                    call addUnitMana(u , GetUnitAbilityLevel(u, immolation_SPELL_ID) * immolation_MANA_PER_LEVEL * immolation_SOLOHERO_PERCENT)
                endif
                call addUnitMana(ug , ( immolation_MANA_BASE + GetUnitAbilityLevel(u, immolation_SPELL_ID) * immolation_MANA_PER_LEVEL ) * - 1.)
            endif
            call GroupRemoveUnit(g, ug)
        endloop
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

    call DestroyBoolExpr(filter)
    call DestroyGroup(g)
endfunction

function immolation_actions takes nothing returns nothing
    local timer t = CreateTimer()

    call SaveUnitHandle(hash, GetHandleId(t), StringHash("illidan"), GetTriggerUnit())
    call TimerStart(t, immolation_COOLDOWN, true, function immolation_periodic)

endfunction

function immolation_conditions takes nothing returns boolean
    return GetSpellAbilityId() == immolation_SPELL_ID
endfunction

function immolation_init takes nothing returns nothing
    call addCastTrigger(function immolation_actions , function immolation_conditions)
endfunction
