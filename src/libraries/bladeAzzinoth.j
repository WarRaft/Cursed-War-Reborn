constant integer bladeAzzinoth__ITEM_ID = 'I00K'
constant real bladeAzzinoth__NEED_DAMAGE = 3
constant integer bladeAzzinoth__HashString = 57
constant real bladeAzzinoth__DAMAGE_COEF = 1.25
constant real bladeAzzinoth__SOLOHERO_COEF = .3

function createCritTextTag takes unit whichUnit, real damage returns texttag
    return createTextTag(I2S(R2I(damage)) + "!" , 0.023 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 0 , 255 , 0 , 0 , 25 , 3.0)
endfunction

function bladeAzzinoth__actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local real count = LoadReal(hash, GetHandleId(caster), bladeAzzinoth__HashString)
    local integer user = sc__User_get(getOwnerId(caster))
    local real dmgmana
    set count = count + 1
    if not isUnitAlly(caster , target) then
        if count >= bladeAzzinoth__NEED_DAMAGE then

            if s__User_hasSoloHero(user) then
                set dmgmana = ( damage + damage * bladeAzzinoth__DAMAGE_COEF ) * bladeAzzinoth__SOLOHERO_COEF

                if GetUnitState(target, UNIT_STATE_MANA) < dmgmana then
                    call addUnitMana(caster , GetUnitState(target, UNIT_STATE_MANA))
                    call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1)
                else
                    call addUnitMana(caster , dmgmana)
                    call addUnitMana(target , dmgmana * - 1)
                endif
            endif

            call dealSpellDamage(caster , target , damage * bladeAzzinoth__DAMAGE_COEF)
            call createCritTextTag(caster , damage + damage * bladeAzzinoth__DAMAGE_COEF)

            set count = 0
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth__HashString, count)
        else
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth__HashString, count)
        endif
    endif


endfunction

function bladeAzzinoth__conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), bladeAzzinoth__ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function bladeAzzinoth__init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function bladeAzzinoth__actions , function bladeAzzinoth__conditions)
endfunction
