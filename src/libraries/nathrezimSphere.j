constant integer nathrezimSphere_ITEM_ID = 'I00W'
constant integer nathrezimSphere_SPELL_ID = 'A03M'
constant integer nathrezimSphere_BUFF_ID = 'A04O'
integer nathrezimSphere_SUMMON_ID
constant integer nathrezimSphere_BASE_SUMMON_ID = 'e007'
constant real nathrezimSphere_DAMAGE_PER_SECOND = 6.
constant real nathrezimSphere_PERIODIC = 0.1
constant string nathrezimSphere_EFFECT_PATH = "Abilities\\Spells\\Undead\\Darksummoning\\DarkSummonTarget.mdl"

function nathrezimSphere_spellActions takes nothing returns nothing
    local unit target = GetSpellTargetUnit()
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local integer user = sc__User_get(getOwnerId(caster))

    if not isUnitElite(s__User_currentUnit[user]) then
        set nathrezimSphere_SUMMON_ID = s__User_currentUnit[user]
    else
        set nathrezimSphere_SUMMON_ID = nathrezimSphere_BASE_SUMMON_ID
    endif

    if not s__User_hasZombieApocalypsis(user) then
        call dealSpellDamage(caster , target , 99999.)
    else
        call KillUnit(target)
        call ShowUnit(target, false)
    endif

    if not s__User_hasSoloHero(user) then
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere_SUMMON_ID, x, y, 270.)
    else
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere_SUMMON_ID, x, y, 270.)
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere_SUMMON_ID, x, y, 270.)
    endif

    call timedEffect(nathrezimSphere_EFFECT_PATH , x , y , 2. , 1.)

endfunction

function nathrezimSphere_spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == nathrezimSphere_SPELL_ID and not isUnitElite(GetUnitTypeId(GetSpellTargetUnit()))
endfunction

function nathrezimSphere_periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, 'B00K') then
        call dealSpellDamage(caster , target , nathrezimSphere_DAMAGE_PER_SECOND * nathrezimSphere_PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function nathrezimSphere_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t

    if not UnitHasBuffBJ(target, 'B00K') then

        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)
        call CastAbilityTargetWidget(nathrezimSphere_BUFF_ID , target , target , 1 , true)

        call TimerStart(t, nathrezimSphere_PERIODIC, true, function nathrezimSphere_periodic)

    endif

endfunction

function nathrezimSphere_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), nathrezimSphere_ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function nathrezimSphere_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nathrezimSphere_actions , function nathrezimSphere_conditions)
    call addCastTrigger(function nathrezimSphere_spellActions , function nathrezimSphere_spellConditions)
endfunction
