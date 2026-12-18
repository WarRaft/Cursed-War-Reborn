//private constant string EFFECT_PATH = "SpellBloodExplosive-Explosive.mdx"
constant integer redMazoku_SPELL_ID = 'A03Y'
constant integer redMazoku_BUFF_ID = 'A044'
constant real redMazoku_MANA_PER_LEVEL = 60
constant real redMazoku_MANA_REGEN_PER_LEVEL = 1
constant real redMazoku_MAZOKU_DAMAGE_HAND_COEF = 1.5
constant real redMazoku_PERIODIC = 0.5

function addLearnTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call TriggerRegisterAnyUnitEventBJ(t, EVENT_PLAYER_HERO_SKILL)
endfunction

function redMazoku_actions takes nothing returns nothing
    local unit caster = GetTriggerUnit()

    call AddUnitMaxMana(caster , redMazoku_MANA_PER_LEVEL)
    call addUnitMana(caster , redMazoku_MANA_PER_LEVEL)
    call AddUnitManaRegen(caster , redMazoku_MANA_REGEN_PER_LEVEL)
endfunction

function redMazoku_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))
    local integer level = GetUnitAbilityLevel(caster, redMazoku_SPELL_ID)

    if UnitHasBuffBJ(target, 'B00F') then
        call dealSpellDamage(caster , target , MAZOKU_DAMAGE * level * redMazoku_PERIODIC * redMazoku_MAZOKU_DAMAGE_HAND_COEF)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function redMazoku_onDamageActions takes nothing returns nothing
    local unit target = GetTriggerUnit()
    local unit caster = GetEventDamageSource()
    local timer t

    if not UnitHasBuffBJ(target, 'B00F') then
        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)
        call CastAbilityTargetWidget(redMazoku_BUFF_ID , target , target , 1 , true)

        call TimerStart(t, redMazoku_PERIODIC, true, function redMazoku_periodic)
    endif
endfunction

function redMazoku_onDamageConditions takes nothing returns boolean
    return GetUnitAbilityLevel(GetEventDamageSource(), redMazoku_SPELL_ID) > 0 and not isUnitAlly(GetEventDamageSource() , GetTriggerUnit())
endfunction

function redMazoku_conditions takes nothing returns boolean
    return GetLearnedSkill() == redMazoku_SPELL_ID
endfunction

function redMazoku_init takes nothing returns nothing
    call addLearnTrigger(function redMazoku_actions , function redMazoku_conditions)
    call addOnPhysicDamageTrigger(function redMazoku_onDamageActions , function redMazoku_onDamageConditions)
endfunction
