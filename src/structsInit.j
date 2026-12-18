// Инициализация структур в том порядке, в каком её вызывал JassHelper
// (порядок объявления). Сборка вызывает `static method onInit` по алфавиту,
// а от порядка зависят номера заклинаний и порядок окон UI (см. README, «Шаг 5»).
function initStructs takes nothing returns nothing
    call holyBolt.init()
    call electroShield.init()
    call obelisk.init()
    call manaExp.init()
    call wonderfulStream.init()
    call capitalist.init()
    call monolith.init()
    call QRCodeUI.init()
    call TalentsUI.init()
    call RacesUI.init()
    call StatsUI.init()
    call WaitForPlayersUI.init()
endfunction
