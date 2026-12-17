integer libIncome___size = 0
integer libIncome___pickedUnitId = 0
constant integer libIncome___LIB_INCOME_KEY = 12
constant integer libIncome___INCOME_EVENT_KEY = 14
integer libIncome___INCOME_TRIGGERS_COUNT = 0
integer array s__libIncome___buildings
integer array s__libIncome___goldCount
boolean array s__libIncome___isForTeam

function libIncome___setupIncomeBuilding takes integer unitId, integer value, boolean teamIncome returns nothing
    set s__libIncome___buildings[libIncome___size] = unitId
    set s__libIncome___goldCount[libIncome___size] = value
    set s__libIncome___isForTeam[libIncome___size] = teamIncome
    set libIncome___size = libIncome___size + 1
endfunction

//============================= _________ ============================
function libIncome___setupIncomeBuildings takes nothing returns nothing

    call libIncome___setupIncomeBuilding('h003' , INIT_INCOME , false) // Ратуша, Альянс
    call libIncome___setupIncomeBuilding('n000' , 1 , false) // Рудник 1
    call libIncome___setupIncomeBuilding('n001' , 2 , false) // Рудник 2
    call libIncome___setupIncomeBuilding('n002' , 3 , false) // Рудник 3
    call libIncome___setupIncomeBuilding('n003' , 4 , false) // Рудник 4 
    call libIncome___setupIncomeBuilding('n004' , 5 , false) // Рудник 5 
    call libIncome___setupIncomeBuilding('h00A' , INIT_INCOME , false) // Дом вождей, Орда
    call libIncome___setupIncomeBuilding('h00O' , INIT_INCOME , false) // Чертоги Мертвых, Нежить
    call libIncome___setupIncomeBuilding('h00U' , INIT_INCOME , false) // Древо Жизни, Ночные эльфы
    call libIncome___setupIncomeBuilding('n006' , 1 , true) // Большой рудник
    call libIncome___setupIncomeBuilding('h00Z' , INIT_INCOME , false) // ГЗ ДЕМОНОВ
endfunction

function libIncome___checkUnits takes nothing returns boolean
    return libIncome___pickedUnitId == GetUnitTypeId(GetFilterUnit())
endfunction

function libIncome___income takes nothing returns nothing
    local group g = CreateGroup()
    local integer user = 0
    local integer index = 0
    local integer i = 0
    local integer gold
    local unit dummy
    local boolexpr f
    local player p
    local trigger trig = null

    loop
        exitwhen index > libIncome___size

        set libIncome___pickedUnitId = s__libIncome___buildings[index]
        set gold = s__libIncome___goldCount[index]
        set f = Filter(function libIncome___checkUnits)
        call GroupEnumUnitsInRect(g, bj_mapInitialPlayableArea, f)
        loop
            set dummy = FirstOfGroup(g)
            exitwhen dummy == null
            set gold = s__libIncome___goldCount[index]
            if UnitAlive(dummy) then
                set user = sc__User_get(getOwnerId(dummy))
                set incomeUser = user
                set currentIncome = gold
                set incomeForTeam = s__libIncome___isForTeam[index]
                set incomeBuilding = dummy

                if sc__User_isUnitPlayerBase(user, dummy) and sc__User_hasDoubleIncomeFromTownHall(user) then
                    set currentIncome = currentIncome + 1
                endif

                set i = 0
                loop
                    exitwhen i == libIncome___INCOME_TRIGGERS_COUNT
                    set trig = LoadTriggerHandle(hash, libIncome___LIB_INCOME_KEY, libIncome___INCOME_EVENT_KEY + i)
                    if TriggerEvaluate(trig) then
                        call TriggerExecute(trig)
                    endif
                    set i = i + 1
                endloop

                if incomeForTeam then
                    set i = 0
                    loop
                        exitwhen i > 5
                        set p = Player(i)
                        if isAlly(s__User_playerObj[user] , p) then
                            call createGoldTextTag(p , currentIncome , GetUnitX(dummy) , GetUnitY(dummy))
                            call playerAddGold(p , currentIncome)
                        endif
                        set i = i + 1
                    endloop
                else
                    call createGoldTextTag(s__User_playerObj[user] , currentIncome , GetUnitX(dummy) , GetUnitY(dummy))
                    call playerAddGold(s__User_playerObj[user] , currentIncome)
                endif
            endif

            call GroupRemoveUnit(g, dummy)
        endloop
        call DestroyBoolExpr(f)

        set index = index + 1
    endloop

    call DestroyGroup(g)
    call DestroyBoolExpr(f)

endfunction

function addOnIncomeEvent takes trigger t returns nothing
    call SaveTriggerHandle(hash, libIncome___LIB_INCOME_KEY, libIncome___INCOME_EVENT_KEY + libIncome___INCOME_TRIGGERS_COUNT, t)
    set libIncome___INCOME_TRIGGERS_COUNT = libIncome___INCOME_TRIGGERS_COUNT + 1
endfunction

function addIncomeTrigger takes code actionFunc, code conditionFunc returns nothing
    local trigger t = createTrigger(actionFunc , conditionFunc)
    call addOnIncomeEvent(t)
endfunction
