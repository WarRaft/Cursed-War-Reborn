constant integer bladeAzzinoth_ITEM_ID = 'I00K'
constant real bladeAzzinoth_NEED_DAMAGE = 3
constant integer bladeAzzinoth_HashString = 57
constant real bladeAzzinoth_DAMAGE_COEF = 1.25
constant real bladeAzzinoth_SOLOHERO_COEF = .3

function createCritTextTag takes unit whichUnit, real damage returns texttag
    return createTextTag(I2S(R2I(damage)) + "!" , 0.023 , GetUnitX(whichUnit) , GetUnitY(whichUnit) , 0 , 255 , 0 , 0 , 25 , 3.0)
endfunction

function bladeAzzinoth_actions takes nothing returns nothing
    local unit caster = GetEventDamageSource()
    local unit target = GetTriggerUnit()
    local real damage = GetEventDamage()
    local real count = LoadReal(hash, GetHandleId(caster), bladeAzzinoth_HashString)
    local integer user = sc__User_get(getOwnerId(caster))
    local real dmgmana
    set count = count + 1
    if not isUnitAlly(caster , target) then
        if count >= bladeAzzinoth_NEED_DAMAGE then

            if s__User_hasSoloHero(user) then
                set dmgmana = ( damage + damage * bladeAzzinoth_DAMAGE_COEF ) * bladeAzzinoth_SOLOHERO_COEF

                if GetUnitState(target, UNIT_STATE_MANA) < dmgmana then
                    call addUnitMana(caster , GetUnitState(target, UNIT_STATE_MANA))
                    call addUnitMana(target , GetUnitState(target, UNIT_STATE_MANA) * - 1)
                else
                    call addUnitMana(caster , dmgmana)
                    call addUnitMana(target , dmgmana * - 1)
                endif
            endif

            call dealSpellDamage(caster , target , damage * bladeAzzinoth_DAMAGE_COEF)
            call createCritTextTag(caster , damage + damage * bladeAzzinoth_DAMAGE_COEF)

            set count = 0
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth_HashString, count)
        else
            call SaveReal(hash, GetHandleId(caster), bladeAzzinoth_HashString, count)
        endif
    endif


endfunction

function bladeAzzinoth_conditions takes nothing returns boolean
    return UnitHasItemOfTypeBJ(GetEventDamageSource(), bladeAzzinoth_ITEM_ID) and not IsUnitType(GetTriggerUnit(), UNIT_TYPE_STRUCTURE)
endfunction

function bladeAzzinoth_init takes nothing returns nothing
    call addOnPhysicDamageTrigger(function bladeAzzinoth_actions , function bladeAzzinoth_conditions)
endfunction
