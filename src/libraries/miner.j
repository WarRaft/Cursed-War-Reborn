constant integer miner___MINER_KEY = 56

function miner___actions takes nothing returns nothing
    local real minerCount = LoadReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY)

    if minerCount > 0 then
        set currentIncome = currentIncome * MINER_COEF
        call SaveReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY, 0)
    else
        set minerCount = minerCount + 1
        call SaveReal(hash, GetHandleId(s__User_playerObj[incomeUser]) + GetHandleId(incomeBuilding), miner___MINER_KEY, minerCount)
    endif
endfunction

function miner___conditions takes nothing returns boolean
    return not incomeForTeam and incomeUser != 0 and s__User_hasMiner(incomeUser)
endfunction

function miner___init takes nothing returns nothing
    call addIncomeTrigger(function miner___actions , function miner___conditions)
endfunction
