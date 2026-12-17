function getTalentIcon takes string id returns string
    local integer i = 0

    loop
        exitwhen i == 38
        if s__TalentsId[i] == id then
            return "ReplaceableTextures\\CommandButtons\\" + s__TalentsChoosePath[i]
        endif
        set i = i + 1
    endloop

    return ""
endfunction

function setPlayerTalentIcon takes integer id, string path returns nothing
    call SetCBackDropFrameTexture(s__playerTalent[id] , path , false)
endfunction
