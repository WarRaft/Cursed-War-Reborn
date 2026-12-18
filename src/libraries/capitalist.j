constant real CAPITALIST_WAIT_TIME_MEDIUM = 900.
constant real CAPITALIST_WAIT_TIME_END = 1800.

function capitalist_onCapitalistTimeAction takes nothing returns nothing
    local User user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = User.get(i)
        if user.hasCapitalist() then
            call playerAddGold(user.playerObj , CAPITALIST_GOLD_END)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist_onCapitalistMediumTimeAction takes nothing returns nothing
    local User user = 0
    local integer i = 0

    loop
        exitwhen i > 5
        set user = User.get(i)
        if user.hasCapitalist() then
            call playerAddGold(user.playerObj , CAPITALIST_GOLD_MEDIUM)
        endif
        set i = i + 1
    endloop
endfunction

function capitalist_init takes nothing returns nothing
    call addTimeTrigger(function capitalist_onCapitalistTimeAction , null , CAPITALIST_WAIT_TIME_END)
    call addTimeTrigger(function capitalist_onCapitalistMediumTimeAction , null , CAPITALIST_WAIT_TIME_MEDIUM)
endfunction

function capitalist_start takes nothing returns nothing
    call AdjustPlayerStateBJ(CAPITALIST_GOLD_START, Player(currentUserId), PLAYER_STATE_RESOURCE_GOLD)
endfunction

struct capitalist extends Talent

    // Talent's fields with this struct's own defaults (JassHelper put them
    // into the allocator; a child cannot give an inherited field a default).
    static method allocateWithDefaults takes nothing returns thistype
        local thistype this = thistype.allocate()
        set this.id = CAPITALIST_ID
        set this.category = TALENT_CAT_RESOURCES
        set this.name = "Капиталист"
        set this.description = "|c00FFFFFFВ начале игры вы получаете " + I2S(capitalistTalent_GOLD_START) + " ед. золота и " + I2S(capitalistTalent_GOLD_MEDIUM) + " ед. золота на 15 минуте игры и " + I2S(capitalistTalent_GOLD_END) + " ед. золота на 30 минуте игры.|r"
        set this.icon = "BTNChestOfGold.blp"
        set this.isActive = false
        return this
    endmethod

    method onPick takes User user returns nothing
        call playerAddGold(user.playerObj , capitalistTalent_GOLD_START)
    endmethod

    method pick takes User user returns nothing
        call setPlayerTalentIcon(user.id , this.getIcon())
        set this.isAlreadyPicked = true
        set user.talent = this
        call this.onPick(user)
    endmethod

    static method onEndTimeAction takes nothing returns nothing
        local User user = 0
        local integer i = 0

        loop
            exitwhen i > 5
            set user = User.get(i)
            if user.hasCapitalist() then
                call playerAddGold(user.playerObj , capitalistTalent_GOLD_END)
            endif
            set i = i + 1
        endloop
    endmethod

    static method onMediumTimeAction takes nothing returns nothing
        local User user = 0
        local integer i = 0

        loop
            exitwhen i > 5
            set user = User.get(i)
            if user.hasCapitalist() then
                call playerAddGold(user.playerObj , capitalistTalent_GOLD_MEDIUM)
            endif
            set i = i + 1
        endloop
    endmethod

    method onGameInit takes nothing returns nothing
        call addTimeTrigger(function capitalist.onEndTimeAction , null , capitalistTalent_WAIT_TIME_END)
        call addTimeTrigger(function capitalist.onMediumTimeAction , null , capitalistTalent_WAIT_TIME_MEDIUM)
    endmethod

    static method make takes nothing returns capitalist
        local capitalist obj = capitalist.allocateWithDefaults()

        set TALENTS_COUNT = TALENTS_COUNT + 1
        call SaveInteger(hash, StringHash(TALENTS_HASH), TALENTS_COUNT, obj)
        call SaveInteger(hash, StringHash(TALENTS_HASH), StringHash(obj.id), obj)

        return obj
    endmethod

    static method init takes nothing returns nothing
        local capitalist obj = capitalist.make()
        if obj.isActive then
            call obj.onGameInit()
        endif
    endmethod

    method getIcon takes nothing returns string
        return "ReplaceableTextures\\CommandButtons\\" + this.icon
    endmethod

    method is takes string id returns boolean
        return this.id == id
    endmethod

    method isArmy takes nothing returns boolean
        return this.category == TALENT_CAT_ARMY
    endmethod

    method isHero takes nothing returns boolean
        return this.category == TALENT_CAT_HERO
    endmethod

    method isResource takes nothing returns boolean
        return this.category == TALENT_CAT_RESOURCES
    endmethod
endstruct
