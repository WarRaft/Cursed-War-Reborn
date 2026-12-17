string dalbaebAchievement___TITLE = "Долбоеб"
string dalbaebAchievement___REWARD = "Награда: Смерть героя приносит 25 ед. золота."
string dalbaebAchievement___ICON = "ReplaceableTextures\\CommandButtons\\BTNSpiritLink.blp"
string dalbaebAchievement___TASK = "Погибнуть героем 10 раз (0/10)."
quest dalbaebAchievement___QUEST = null
questitem dalbaebAchievement___TASK_ITEM = null

function dalbaebAchievement_actions takes nothing returns nothing
    local integer user = sc__User_get(getOwnerId(GetTriggerUnit()))
    local integer killUser = 0

    set s__Stats_heroDeaths[s__User_stats[user]] = s__Stats_heroDeaths[s__User_stats[user]] + 1
    if GetKillingUnit() != null then
        set killUser = sc__User_get(getOwnerId(GetKillingUnit()))
        set s__Stats_heroKills[s__User_stats[killUser]] = s__Stats_heroKills[s__User_stats[killUser]] + 1
    endif

    if s__Stats_heroDeaths[s__User_stats[user]] == 10 then
        if s__User_isLocalPlayer(user) then
            call QuestSetCompleted(dalbaebAchievement___QUEST, true)
            call QuestItemSetCompleted(dalbaebAchievement___TASK_ITEM, true)
        endif
    elseif s__Stats_heroDeaths[s__User_stats[user]] > 10 then
        call AdjustPlayerStateBJ(25, s__User_playerObj[user], PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(s__User_playerObj[user] , 25 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if s__User_isLocalPlayer(user) then
        call QuestItemSetDescription(dalbaebAchievement___TASK_ITEM, "Погибнуть героем 10 раз (" + I2S(s__Stats_heroDeaths[s__User_stats[user]]) + "/10)")
    endif
endfunction

function dalbaebAchievement___init takes nothing returns nothing
    set dalbaebAchievement___QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, dalbaebAchievement___TITLE, dalbaebAchievement___REWARD, dalbaebAchievement___ICON)
    set dalbaebAchievement___TASK_ITEM = CreateQuestItemBJ(dalbaebAchievement___QUEST, dalbaebAchievement___TASK)

    call s__Signal_connect(heroDeathSignal, "dalbaebAchievement_actions")
endfunction
