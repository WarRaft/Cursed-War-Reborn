constant real CAMERA_ZOOM = 2700.

function camCmd__action takes nothing returns nothing
    call SetCameraFieldForPlayer(GetTriggerPlayer(), CAMERA_FIELD_TARGET_DISTANCE, S2R(SubStringBJ(GetEventPlayerChatString(), 7, 10)), 1.00)
endfunction

function camCmd__init takes nothing returns nothing
    local trigger t = CreateTrigger()
    local integer i = 0

    loop
        exitwhen i > 11
        call TriggerRegisterPlayerChatEvent(t, Player(i), "-zoom", false)
        call SetCameraFieldForPlayer(Player(i), CAMERA_FIELD_TARGET_DISTANCE, CAMERA_ZOOM, 0)
        set i = i + 1
    endloop
    call TriggerAddAction(t, function camCmd__action)
endfunction
