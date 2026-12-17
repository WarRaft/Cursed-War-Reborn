constant integer immolation__SPELL_ID = 'A025'
constant integer immolation__DEMON_ID = 'E005'
constant integer immolation__SPELL_DEMON_ID = 'A023'
constant real immolation__MANA_BASE = 4.
constant real immolation__MANA_PER_LEVEL = 2.
constant real immolation__SOLOHERO_PERCENT = .15
constant real immolation__DAMAGE_BASE = 8.
constant real immolation__DAMAGE_DEMON_BASE_COEF = 0.2
constant real immolation__DAMAGE_DEMON_COEF = 0.1
constant real immolation__DAMAGE_PER_LEVEL = 3.
constant real immolation__COOLDOWN = 1.
constant real immolation__RANGE = 200.
constant string immolation__EFFECT_PATH = "Abilities\\Spells\\NightElf\\Immolation\\ImmolationDamage.mdl"

function immolation__periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit u = LoadUnitHandle(hash, GetHandleId(t), StringHash("illidan"))
    local integer user = sc__User_get(getOwnerId(u))
    local group g = CreateGroup()
    local boolexpr filter
    local unit ug

    local real dmg = immolation__DAMAGE_BASE + GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__DAMAGE_PER_LEVEL
    local real demondmg = dmg * ( immolation__DAMAGE_DEMON_BASE_COEF + immolation__DAMAGE_DEMON_COEF * GetUnitAbilityLevel(u, immolation__SPELL_DEMON_ID) ) + dmg
    local real demonrange = immolation__RANGE * ( 0.2 * GetUnitAbilityLevel(u, immolation__SPELL_DEMON_ID) ) + immolation__RANGE

    set lj_unit = u
    set filter = Filter(function enemyLifeFilter)

    if UnitHasBuffBJ(u, 'BEim') then
        if GetUnitTypeId(u) == immolation__DEMON_ID then
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), demonrange, filter)
        else
            call GroupEnumUnitsInRange(g, GetUnitX(u), GetUnitY(u), immolation__RANGE, filter)
        endif
        loop
            set ug = FirstOfGroup(g)
            exitwhen ug == null
            if IsUnitEnemy(ug, GetOwningPlayer(u)) then
                if GetUnitTypeId(u) == immolation__DEMON_ID then
                    call timedEffectTarget(immolation__EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , demondmg * immolation__SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , demondmg)
                else
                    call timedEffectTarget(immolation__EFFECT_PATH , ug , "head" , 0.5 , 1.)
                    if s__User_hasSoloHero(user) then
                        call addUnitHealth(u , dmg * immolation__SOLOHERO_PERCENT)
                    endif
                    call dealSpellDamage(u , ug , dmg)
                endif
                if s__User_hasSoloHero(user) then
                    call addUnitMana(u , GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__MANA_PER_LEVEL * immolation__SOLOHERO_PERCENT)
                endif
                call addUnitMana(ug , ( immolation__MANA_BASE + GetUnitAbilityLevel(u, immolation__SPELL_ID) * immolation__MANA_PER_LEVEL ) * - 1.)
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

function immolation__actions takes nothing returns nothing
    local timer t = CreateTimer()

    call SaveUnitHandle(hash, GetHandleId(t), StringHash("illidan"), GetTriggerUnit())
    call TimerStart(t, immolation__COOLDOWN, true, function immolation__periodic)

endfunction

function immolation__conditions takes nothing returns boolean
    return GetSpellAbilityId() == immolation__SPELL_ID
endfunction

function immolation__init takes nothing returns nothing
    call addCastTrigger(function immolation__actions , function immolation__conditions)
endfunction
