struct TalentManager

    static method get takes integer id returns integer
        return LoadInteger(hash, StringHash(TALENTS_HASH), id)
    endmethod

    static method getByStrId takes string id returns integer
        return LoadInteger(hash, StringHash(TALENTS_HASH), StringHash(id))
    endmethod

    static method getRandom takes nothing returns integer
        local integer array availableTalents
        local integer index = 0
        local integer i = 0
        local integer talent

        loop
            set talent = TalentManager.get(i)
            exitwhen i > TALENTS_COUNT

            if s__Talent_isActive[talent] then
                set availableTalents[index] = talent
                set index = index + 1
            endif

            set i = i + 1
        endloop

        return availableTalents[GetRandomInt(0, index - 1)]
    endmethod

    static method pick takes integer userId, string talentId returns nothing
        local User user = User.get(userId)
        local integer talent = 0

        if user.isTalentPicked() then
            return
        endif

        if talentId == RANDOM_TALENT_ID then
            set talent = TalentManager.getRandom()
            call playerAddGold(user.playerObj , RANDOM_TALENT_GOLD)
        else
            set talent = TalentManager.getByStrId(talentId)
        endif

        if talentId == AQUA_ID and user.defaultName == "Sinamaru" then
            call SetPlayerName(user.playerObj, "Фута-демон")
        endif

        call sc__Talent_pick(talent, user)
    endmethod
endstruct
