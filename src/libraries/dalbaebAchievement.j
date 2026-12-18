string dalbaebAchievement_TITLE = "Долбоеб"
string dalbaebAchievement_REWARD = "Награда: Смерть героя приносит 25 ед. золота."
string dalbaebAchievement_ICON = "ReplaceableTextures\\CommandButtons\\BTNSpiritLink.blp"
string dalbaebAchievement_TASK = "Погибнуть героем 10 раз (0/10)."
quest dalbaebAchievement_QUEST = null
questitem dalbaebAchievement_TASK_ITEM = null

function dalbaebAchievement_actions takes nothing returns nothing
    local User user = User.get(getOwnerId(GetTriggerUnit()))
    local User killUser = 0

    set user.stats.heroDeaths = user.stats.heroDeaths + 1
    if GetKillingUnit() != null then
        set killUser = User.get(getOwnerId(GetKillingUnit()))
        set killUser.stats.heroKills = killUser.stats.heroKills + 1
    endif

    if user.stats.heroDeaths == 10 then
        if user.isLocalPlayer() then
            call QuestSetCompleted(dalbaebAchievement_QUEST, true)
            call QuestItemSetCompleted(dalbaebAchievement_TASK_ITEM, true)
        endif
    elseif user.stats.heroDeaths > 10 then
        call AdjustPlayerStateBJ(25, user.playerObj, PLAYER_STATE_RESOURCE_GOLD)
        call createGoldTextTag(user.playerObj , 25 , GetUnitX(GetTriggerUnit()) , GetUnitY(GetTriggerUnit()))
    endif

    if user.isLocalPlayer() then
        call QuestItemSetDescription(dalbaebAchievement_TASK_ITEM, "Погибнуть героем 10 раз (" + I2S(user.stats.heroDeaths) + "/10)")
    endif
endfunction

function dalbaebAchievement_init takes nothing returns nothing
    set dalbaebAchievement_QUEST = CreateQuestBJ(bj_QUESTTYPE_OPT_DISCOVERED, dalbaebAchievement_TITLE, dalbaebAchievement_REWARD, dalbaebAchievement_ICON)
    set dalbaebAchievement_TASK_ITEM = CreateQuestItemBJ(dalbaebAchievement_QUEST, dalbaebAchievement_TASK)

    call s__Signal_connect(heroDeathSignal, "dalbaebAchievement_actions")
endfunction
