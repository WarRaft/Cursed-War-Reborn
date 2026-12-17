constant integer nathrezimSphere___ITEM_ID = 'I00W'
constant integer nathrezimSphere___SPELL_ID = 'A03M'
constant integer nathrezimSphere___BUFF_ID = 'A04O'
integer nathrezimSphere___SUMMON_ID
constant integer nathrezimSphere___BASE_SUMMON_ID = 'e007'
constant real nathrezimSphere___DAMAGE_PER_SECOND = 6.
constant real nathrezimSphere___PERIODIC = 0.1
constant string nathrezimSphere___EFFECT_PATH = "Abilities\\Spells\\Undead\\Darksummoning\\DarkSummonTarget.mdl"

function nathrezimSphere___spellActions takes nothing returns nothing
    local unit target = GetSpellTargetUnit()
    local unit caster = GetTriggerUnit()
    local real x = GetUnitX(target)
    local real y = GetUnitY(target)
    local integer user = sc__User_get(getOwnerId(caster))

    if not isUnitElite(s__User_currentUnit[user]) then
        set nathrezimSphere___SUMMON_ID = s__User_currentUnit[user]
    else
        set nathrezimSphere___SUMMON_ID = nathrezimSphere___BASE_SUMMON_ID
    endif

    if not s__User_hasZombieApocalypsis(user) then
        call dealSpellDamage(caster , target , 99999.)
    else
        call KillUnit(target)
        call ShowUnit(target, false)
    endif

    if not s__User_hasSoloHero(user) then
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
    else
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
        call CreateUnit(GetOwningPlayer(caster), nathrezimSphere___SUMMON_ID, x, y, 270.)
    endif

    call timedEffect(nathrezimSphere___EFFECT_PATH , x , y , 2. , 1.)

endfunction

function nathrezimSphere___spellConditions takes nothing returns boolean
    return GetSpellAbilityId() == nathrezimSphere___SPELL_ID and not isUnitElite(GetUnitTypeId(GetSpellTargetUnit()))
endfunction

function nathrezimSphere___periodic takes nothing returns nothing
    local timer t = GetExpiredTimer()
    local unit caster = LoadUnitHandle(hash, GetHandleId(t), StringHash("caster"))
    local unit target = LoadUnitHandle(hash, GetHandleId(t), StringHash("target"))

    if UnitHasBuffBJ(target, 'B00K') then
        call dealSpellDamage(caster , target , nathrezimSphere___DAMAGE_PER_SECOND * nathrezimSphere___PERIODIC)
    else
        call FlushChildHashtable(hash, GetHandleId(t))
        call PauseTimer(t)
        call DestroyTimer(t)
    endif

endfunction

function nathrezimSphere___actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local timer t

    if not UnitHasBuffBJ(target, 'B00K') then

        set t = CreateTimer()

        call SaveUnitHandle(hash, GetHandleId(t), StringHash("caster"), caster)
        call SaveUnitHandle(hash, GetHandleId(t), StringHash("target"), target)
        call CastAbilityTargetWidget(nathrezimSphere___BUFF_ID , target , target , 1 , true)

        call TimerStart(t, nathrezimSphere___PERIODIC, true, function nathrezimSphere___periodic)

    endif

endfunction

function nathrezimSphere___conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), nathrezimSphere___ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function nathrezimSphere___init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function nathrezimSphere___actions , function nathrezimSphere___conditions)
    call addCastTrigger(function nathrezimSphere___spellActions , function nathrezimSphere___spellConditions)
endfunction
