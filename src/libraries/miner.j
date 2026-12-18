constant integer miner_MINER_KEY = 56

function miner_actions takes nothing returns nothing
    local real minerCount = LoadReal(hash, GetHandleId(User(incomeUser).playerObj) + GetHandleId(incomeBuilding), miner_MINER_KEY)

    if minerCount > 0 then
        set currentIncome = currentIncome * MINER_COEF
        call SaveReal(hash, GetHandleId(User(incomeUser).playerObj) + GetHandleId(incomeBuilding), miner_MINER_KEY, 0)
    else
        set minerCount = minerCount + 1
        call SaveReal(hash, GetHandleId(User(incomeUser).playerObj) + GetHandleId(incomeBuilding), miner_MINER_KEY, minerCount)
    endif
endfunction

function miner_conditions takes nothing returns boolean
    return not incomeForTeam and incomeUser != 0 and User(incomeUser).hasMiner()
endfunction

function miner_init takes nothing returns nothing
    call addIncomeTrigger(function miner_actions , function miner_conditions)
endfunction
