constant integer magictouch_SPELL_ID = 'A028'
constant real magictouch_MANA_PER_LEVEL = 20.
constant real magictouch_MANA_BASE = 35.
constant real magictouch_DAMAGE_BASE = 45.
constant real magictouch_DAMAGE_PER_LEVEL = 25.
constant real magictouch_TARGET_BASE = 1
constant real magictouch_SOLOHERO_PERCENT = .2
constant real magictouch_RANGE = 250.
constant string magictouch_LIGHTNING_PATH = "MBUR"
constant string magictouch_EFFECT_PATH = "Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl"

function magictouch_actions takes nothing returns nothing
    local group g = CreateGroup()
    local unit caster = GetTriggerUnit()
    local unit target = GetSpellTargetUnit()
    local integer level = GetUnitAbilityLevel(caster, magictouch_SPELL_ID)
    local integer user = sc__User_get(getOwnerId(caster))
    local boolexpr filter
    local unit dummy
    local real current = 1

    local real max = magictouch_TARGET_BASE + level
    local real mana = magictouch_MANA_PER_LEVEL * level + magictouch_MANA_BASE
    local real damage = magictouch_DAMAGE_PER_LEVEL * level + magictouch_DAMAGE_BASE
    local real adddamage


    call instantEffectTarget(magictouch_EFFECT_PATH , target , "origin" , 1.)


    call dealSpellDamage(caster , target , damage)
    if s__User_hasSoloHero(user) then
        call addUnitHealth(caster , damage * magictouch_SOLOHERO_PERCENT)
    endif
    if GetUnitState(target, UNIT_STATE_MANA) < mana then
        set adddamage = ( mana - GetUnitState(target, UNIT_STATE_MANA) ) / 2
        call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1)
        call dealSpellDamage(caster , target , adddamage)
        if s__User_hasSoloHero(user) then
            call addUnitHealth(caster , adddamage * magictouch_SOLOHERO_PERCENT)
        endif
    else
        call addUnitMana(target , mana * - 1)
    endif
    call timedLightningTarget(magictouch_LIGHTNING_PATH , true , caster , target , .25)

    set lj_unit = caster
    set filter = Filter(function enemyLifeFilter)
    call GroupEnumUnitsInRange(g, GetUnitX(target), GetUnitY(target), magictouch_RANGE, filter)
    loop
        set dummy = FirstOfGroup(g)
        exitwhen dummy == null or current >= max
        if target != dummy then
            call dealSpellDamage(caster , dummy , damage)
            if s__User_hasSoloHero(user) then
                call addUnitHealth(caster , damage * magictouch_SOLOHERO_PERCENT)
            endif
            if GetUnitState(dummy, UNIT_STATE_MANA) < mana then
                set adddamage = ( mana - GetUnitState(dummy, UNIT_STATE_MANA) ) / 2
                call addUnitMana(dummy , GetUnitState(dummy, UNIT_STATE_MANA) * - 1)
                call dealSpellDamage(caster , dummy , adddamage)
                if s__User_hasSoloHero(user) then
                    call addUnitHealth(caster , adddamage * magictouch_SOLOHERO_PERCENT)
                endif
            else
                call addUnitMana(dummy , mana * - 1)
            endif
            call timedLightningTarget(magictouch_LIGHTNING_PATH , true , caster , dummy , .25)
            call instantEffectTarget(magictouch_EFFECT_PATH , dummy , "origin" , 1.)
            set current = current + 1
        endif
        call GroupRemoveUnit(g, dummy)
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(filter)

endfunction

function magictouch_conditions takes nothing returns boolean
    return GetSpellAbilityId() == magictouch_SPELL_ID
endfunction

function magictouch_init takes nothing returns nothing
    call addCastTrigger(function magictouch_actions , function magictouch_conditions)
endfunction
