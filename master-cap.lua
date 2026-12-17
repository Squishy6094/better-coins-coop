local MUSIC_MASTER_CAP = audio_stream_load("music-master-cap.ogg")
local MUSIC_MASTER_CAP_END = audio_stream_load("music-master-cap-end.ogg")

audio_stream_set_loop_points(MUSIC_MASTER_CAP, 000917230, 003175168)
audio_stream_set_looping(MUSIC_MASTER_CAP, true)
audio_stream_set_loop_points(MUSIC_MASTER_CAP_END, 000917230, 003175168)
audio_stream_set_looping(MUSIC_MASTER_CAP_END, true)

gGlobalSyncTable.allowMasterCap = true
gGlobalSyncTable.allowMasterCapApi = nil

-- Surface List

local surfaceList = {}

---@param list table
---@param surface Surface
local function add_surface_to_list(list, surface)
    if surface and not evilFloorTypes[surface.type] then
        local surfaceX = (surface.vertex1.x + surface.vertex2.x + surface.vertex3.x)/3
        local surfaceY = (surface.vertex1.y + surface.vertex2.y + surface.vertex3.y)/3
        local surfaceZ = (surface.vertex1.z + surface.vertex2.z + surface.vertex3.z)/3

        local smallestEdge = nil
        for i = 0, 6 do
            local currNum = (i%3) + 1
            local nextNum = ((i+1)%3) + 1
            local currPos = surface["vertex"..tostring(currNum)]
            local nextPos = surface["vertex"..tostring(nextNum)]
            if i > 2 then
                local nextNum2 = ((i+2)%3) + 1
                nextPos = {
                    x = (surface["vertex"..tostring(nextNum)].x + surface["vertex"..tostring(nextNum2)].x)*0.5,
                    y = (surface["vertex"..tostring(nextNum)].y + surface["vertex"..tostring(nextNum2)].y)*0.5,
                    z = (surface["vertex"..tostring(nextNum)].z + surface["vertex"..tostring(nextNum2)].z)*0.5,
                }
            end
            local edgeDist = math.sqrt((currPos.x - nextPos.x)^2 + (currPos.y - nextPos.y)^2 + (currPos.z - nextPos.z)^2)
            if not smallestEdge or smallestEdge > edgeDist then
                smallestEdge = edgeDist
            end
        end

        table.insert(list, {
            x = surfaceX,
            y = surfaceY,
            z = surfaceZ,
            smallEdge = smallestEdge,
        })
    end
end

local prevLevel = 0
local function add_surface(surface, dynamic)
    if dynamic then return end
    if surface.normal.y < 0.98 then return end
    local currLevel = gNetworkPlayers[0].currLevelNum*7 + gNetworkPlayers[0].currAreaIndex
    if prevLevel ~= currLevel then
        surfaceList = {}
        prevLevel = currLevel
    end
    add_surface_to_list(surfaceList, surface)
end

local function find_surface_from_list(list, func)
    local failsafe = 1000
    repeat
        local surfInfo = list[mul_random(1, #list)]
        if not func or func(surfInfo) then
            return surfInfo
        end
        failsafe = failsafe - 1
    until failsafe < 0
    local m = gMarioStates[0]
    return {
        x = m.pos.x + sins(m.faceAngle.y)*500,
        y = m.floorHeight,
        z = m.pos.z + coss(m.faceAngle.y)*500,
        smallEdge = 1000,
    }
end

local function update_save()
    if not network_is_server() then return end
    if save_file_get_flags() < modfs_storage_load_integer(save_file_prefix("progress"), 0) and gNetworkPlayers[0].currActNum ~= 99 then
        -- Assume if progress is lost, that the save had been deleted
        log_to_console("Better Coins: Save Data Lost, Deleting Custom Save Flags!", CONSOLE_MESSAGE_WARNING)
        modfs_storage_remove(save_file_prefix("defeatFinalBowser"))
        modfs_storage_remove(save_file_prefix("unlockedMasterCap"))
    end
    modfs_storage_save_integer(save_file_prefix("progress"), save_file_get_flags())

    gGlobalSyncTable.defeatFinalBowser = modfs_storage_load_bool(save_file_prefix("defeatFinalBowser"), false)
    gGlobalSyncTable.unlockedMasterCap = modfs_storage_load_bool(save_file_prefix("unlockedMasterCap"), false)

    local unlocked, reason = master_cap_allowed()
    log_to_console("Better Coins: Updated Save at "..get_global_timer().." - Master Cap " .. (unlocked and "Unlocked" or "Locked (" .. reason .. ")"))
end

---@return boolean
---@return string
function master_cap_allowed(ignoreSwitch)
    local reasons = ""
    if gGlobalSyncTable.allowMasterCapApi ~= nil then
        if not gGlobalSyncTable.allowMasterCapApi then
            reasons = reasons .. "API, "
        end
    else
        if GAMEMODE_ACTIVE then
            reasons = reasons .. "Gamemode, "
        end
        if hud_get_value(HUD_DISPLAY_STARS) < get_romhack_star_count() then
            reasons = reasons .. "Star Count, "
        end
        if not gGlobalSyncTable.defeatFinalBowser then
            reasons = reasons .. "Bowser, "
        end
        if not gGlobalSyncTable.unlockedMasterCap and not ignoreSwitch then
            reasons = reasons .. "Master Cap Switch, "
        end
    end
    return reasons == "", string.sub(reasons, 1, -3)
end

function master_cap_get_merged_level_num(levelNum, areaNum)
    levelNum = levelNum or gNetworkPlayers[0].currLevelNum
    areaNum = areaNum or gNetworkPlayers[0].currAreaIndex
    local _, levelData, mergedLevelNum = get_romhack_level_data(levelNum, areaNum)
    return levelData.masterCap ~= 0 and mergedLevelNum or -1
end

function master_cap_get_merged_player_level_num(index)
    local np = gNetworkPlayers[index]
    if not np.connected then return -1 end
    return master_cap_get_merged_level_num(np.currLevelNum, np.currAreaIndex)
end

-- Gets the current Index and Level Data for the current area
function master_cap_get_level(index)
    index = index or 0
    local levelNum = master_cap_get_merged_player_level_num(index)
    if not gMasterCapServerState[levelNum] then
        master_cap_init_level(levelNum)
    end
    return levelNum, gMasterCapServerState[levelNum]
end

gMasterCapServerState = {
    [-1] = {
        levelName = "Dummy",
        romhack = CURR_ROMHACK,
        save = "dummy",
        runState = 0,
        newRecord = false,
        capTimer = 0,
        totalTimer = 0,
        coinTimer = 0,
        coins = 0,
        spawnedScarecrow = false,
    }
}

function master_cap_init_level(levelNum)
    local hackName, hackData = get_romhack_level_data(levelNum, 1)
    local levelName = get_level_name(get_level_course_num(levelNum), levelNum, 1)
    local save = hackName..string_abbriviate(levelName)
    gMasterCapServerState[levelNum] = {
        levelName = levelName,
        romhack = hackName,
        save = save,
        runState = 0,
        newRecord = false,
        capTimer = 0,
        totalTimer = 0,
        coinTimer = 0,
        coins = 0,
        spawnedScarecrow = false,
    }
    
    if network_is_server() then
        local coinSave = save.."coins"
        local timeSave = save.."time"
        gGlobalSyncTable[coinSave] = modfs_storage_load_integer(coinSave, 0)
        gGlobalSyncTable[timeSave] = modfs_storage_load_integer(timeSave, 0)
    end
end

function master_cap_data_exists(levelNum)
    return gMasterCapServerState[levelNum] ~= nil
end

function master_cap_get_record(levelNum)
    levelNum = levelNum or master_cap_get_level()
    local levelData = gMasterCapServerState[levelNum]
    return gGlobalSyncTable[levelData.save.."coins"] or 0, gGlobalSyncTable[levelData.save.."time"] or 0
end

function master_cap_set_record(levelNum, coins, time)
    local levelData = gMasterCapServerState[levelNum]
    local coinSave = levelData.save.."coins"
    local timeSave = levelData.save.."time"
    gGlobalSyncTable[coinSave] = coins
    gGlobalSyncTable[timeSave] = time
    modfs_storage_save(coinSave, tostring(math.round(coins)))
    modfs_storage_save(timeSave, tostring(math.round(time)))
end

---@param m MarioState
function mario_master_cap_active(m, levelNum)
    levelNum = levelNum or master_cap_get_level()
    local levelData = gMasterCapServerState[levelNum]
    if levelNum ~= master_cap_get_level(m.playerIndex) then return false end
    return levelData.runState == 1 and not gPlayerSyncTable[m.playerIndex].diedInRun
end

function network_player_master_cap_count(currLevel)
    local count = 0
    for i = 0, MAX_PLAYERS - 1 do
        if mario_master_cap_active(gMarioStates[i], currLevel) then
            count = count + 1
        end
    end
    return count
end

local masterCapMusicFreq = 1

local PACKET_TYPE_MASTER_CAP_START = 1
local PACKET_TYPE_MASTER_CAP_STOP = 2
local PACKET_TYPE_MASTER_CAP_COIN = 3
local PACKET_TYPE_MASTER_CAP_UPDATE = 4
local PACKET_TYPE_MASTER_CAP_SCARECROW = 5
local PACKET_TYPE_MASTER_CAP_LEVEL_RESET = 6
local PACKET_TYPE_MASTER_CAP_SWITCH_PRESS = 7
function master_cap_start_course(levelNum, noSync)
    levelNum = levelNum or master_cap_get_level()
    local levelData = gMasterCapServerState[levelNum]
    masterCapMusicFreq = 1

    levelData.runState = 1
    levelData.newRecord = false
    levelData.capTimer = math.floor(gLevelValues.wingCapDuration*0.5)
    levelData.totalTimer = 0
    levelData.coinTimer = 0
    levelData.coins = 0

    if master_cap_get_merged_player_level_num(0) == levelNum then
        play_transition(WARP_TRANSITION_FADE_INTO_COLOR, 10, 230, 230, 230)
        play_transition(WARP_TRANSITION_FADE_FROM_COLOR, 30, 230, 230, 230)
        play_sound(SOUND_MENU_STAR_SOUND, gGlobalSoundSource)
    end

    if not noSync then
        network_send(true, {
            packetType = PACKET_TYPE_MASTER_CAP_START,
            levelNum = levelNum,
        })
    end
end

function master_cap_stop_course(levelNum, newRecord, coinTimer, noSync)
    local levelData = gMasterCapServerState[levelNum]

    levelData.capTimer = 0
    levelData.runState = 2
    if newRecord then
        levelData.newRecord = true
    end
    if coinTimer then
        levelData.coinTimer = coinTimer
    end

    if network_is_server() then
        local saveCoins, saveTime = master_cap_get_record(levelNum)
        local currCoins = levelData.coins
        local currTime = levelData.coinTimer or 0
        if currCoins > 0 and
        currCoins > saveCoins or
        (currCoins == saveCoins and
        currTime < saveTime) then
            master_cap_set_record(levelNum, currCoins, currTime)
            levelData.newRecord = true
            newRecord = true
        end
    end

    if levelNum == master_cap_get_merged_level_num() then
        set_mario_finished_master_cap(gMarioStates[0])
    end

    if not noSync then
        network_send(true, {
            packetType = PACKET_TYPE_MASTER_CAP_STOP,
            levelNum = levelNum,
            newRecord = newRecord,
            coinTimer = levelData.coinTimer,
        })
    end
end

function master_cap_add_coin(levelNum, value, index)
    levelNum = levelNum or master_cap_get_level(index)
    local levelData = gMasterCapServerState[levelNum]

    levelData.capTimer = levelData.capTimer + value*20*(1/(network_player_master_cap_count(levelNum)*0.5 + 0.5))
    levelData.coins = math.clamp(levelData.coins + value, 0, 999)

    if network_is_server() then
        levelData.coinTimer = levelData.totalTimer
    end

    if not index then
        network_send(true, {
            packetType = PACKET_TYPE_MASTER_CAP_COIN,
            index = network_global_index_from_local(0),
            levelNum = levelNum,
            coinsAdd = value,
        })
    end
end

local masterCapLevelColor = {r = 255, g = 255, b = 255}
local worldColor = {
    lighting = {r = 255, g = 255, b = 255},
    skybox = {r = 255, g = 255, b = 255},
    fog = {r = 255, g = 255, b = 255},
    vertex = {r = 255, g = 255, b = 255},
    ambient = {r = 255, g = 255, b = 255}
}
local warpToHubTimer = -1
function master_cap_switch_press(value, noSync)
    play_sound_with_freq_scale(SOUND_GENERAL_ACTIVATE_CAP_SWITCH, gGlobalSoundSource, value > 1 and 1.5 - value*0.1 or 0.6)
    if value == 4 then
        masterCapLevelColor.r = 255
        masterCapLevelColor.g = 0
        masterCapLevelColor.b = 0
    elseif value == 3 then
        masterCapLevelColor.r = 0
        masterCapLevelColor.g = 255
        masterCapLevelColor.b = 0
    elseif value == 2 then
        masterCapLevelColor.r = 0
        masterCapLevelColor.g = 0
        masterCapLevelColor.b = 255
    elseif value == 1 then
        warpToHubTimer = 75
        play_transition(WARP_TRANSITION_FADE_INTO_COLOR, 45, 230, 230, 230)
        gGlobalSyncTable.unlockedMasterCap = true
        if network_is_server() then
            modfs_storage_save_bool(save_file_prefix("unlockedMasterCap"), true)
            log_to_console("Better Coins: Saved Master Cap Being Unlocked")
        end
    end


    if not noSync then
        network_send(true, {
            packetType = PACKET_TYPE_MASTER_CAP_SWITCH_PRESS,
            index = network_global_index_from_local(0),
            value = value,
        })
    end
end

--local function update_master_cap_courses 

local function on_packet_recieve(data)
    local levelNum = data.levelNum 
    local levelData = gMasterCapServerState[levelNum]
    if data.packetType == PACKET_TYPE_MASTER_CAP_START then
        master_cap_start_course(levelNum, true)
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_STOP then
        master_cap_stop_course(levelNum, data.newRecord, data.coinTimer, true)
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_COIN then
        master_cap_add_coin(levelNum, data.coinsAdd, network_local_index_from_global(data.index))
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_UPDATE then
        levelData.capTimer = data.capTimer
        levelData.runState = data.runState -- Hopefully fix Mel Bug
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_SCARECROW then
        master_cap_request_scarecrow_spawn()
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_LEVEL_RESET then
        levelData.runState = 0
    elseif data.packetType == PACKET_TYPE_MASTER_CAP_SWITCH_PRESS then
        master_cap_switch_press(data.value, true)
    end
end

hook_event(HOOK_ON_PACKET_RECEIVE, on_packet_recieve)

-------------
-- Actions --
-------------

ACT_MASTER_CAP_RESULTS = allocate_mario_action(ACT_GROUP_CUTSCENE | ACT_FLAG_INTANGIBLE)
ACT_MASTER_CAP_BUBBLED = allocate_mario_action(ACT_FLAG_MOVING)

local sPrevAct = {}
for i = 0, MAX_PLAYERS - 1 do
    sPrevAct[i] = {
        prevActionAnimFrame = 0,
        prevActionAnimAccel = 0,
        prevAction = 0,
        prevActionTimer = 0,
        prevActionState = 0,
        prevActionArg = 0,
    }
end
---@param m MarioState
local function act_master_cap_results(m)
    if not m then return end
    local pA = sPrevAct[m.playerIndex]
    local levelNum = master_cap_get_merged_player_level_num(m.playerIndex)
    local levelData = gMasterCapServerState[levelNum]
    local masterCapCoins = levelData.coins
    local masterCapCoinTimer = levelData.coinTimer
    m.marioObj.header.gfx.animInfo.animFrame = pA.prevActionAnimFrame or 0
    m.marioObj.header.gfx.animInfo.animAccel = 0
    m.flags = m.flags & ~(MARIO_WING_CAP | MARIO_VANISH_CAP | MARIO_METAL_CAP)
    m.visibleToObjects = false
    m.capTimer = 0
    --camera_freeze()
    if m.playerIndex == 0 then
        game_unpause()
        set_menu_mode(-1)
    end
    local pressedA = m.controller.buttonPressed & A_BUTTON ~= 0
    if m.actionState == 0 then -- Stall
        if m.actionTimer > 10 then
            m.actionState = m.actionState + 1
            m.actionTimer = 0
        end
    elseif m.actionState == 1 then -- Count Coins
        if m.actionTimer > math.min(masterCapCoins, 150) or pressedA then
            m.actionState = m.actionState + 1
            m.actionTimer = 0
        end
    elseif m.actionState == 2 then -- Stall
        if m.actionTimer > 10 then
            m.actionState = m.actionState + 1
            m.actionTimer = 0
        end
    elseif m.actionState == 3 then -- Count Time
        if m.actionTimer > math.min(masterCapCoinTimer/30, 150) or pressedA then
            m.actionState = m.actionState + 1
            m.actionTimer = 0
        end
    elseif m.actionState == 4 then -- Await Input
        if pressedA then
            m.actionState = m.actionState + 1
            m.actionTimer = 0
        end
    else
        --camera_unfreeze()
        m.marioObj.oIntangibleTimer = 0;
        if pA.prevAction == ACT_MASTER_CAP_BUBBLED then
            mario_pop_bubble(m)
        else
            m.action = pA.prevAction
            m.marioObj.header.gfx.animInfo.animAccel = pA.prevActionAnimAccel
            m.actionArg = pA.prevActionArg
            m.actionTimer = pA.prevActionTimer
            m.actionState = pA.prevActionState
        end
        gPlayerSyncTable[m.playerIndex].diedInRun = false

        set_background_music(SEQ_PLAYER_LEVEL, prevLevelMusic, 30)
    end


    m.actionTimer = m.actionTimer + 1
end

local E_MODEL_MASTER_CAP = smlua_model_util_get_id("master_box_geo")

local function act_master_cap_bubbled(m)
    if not m then return end
    local levelNum = master_cap_get_merged_player_level_num(m.playerIndex)
    local levelData = gMasterCapServerState[levelNum]
    if (m.playerIndex == 0 and m.area.camera.mode == CAMERA_MODE_WATER_SURFACE) then
        set_camera_mode(m.area.camera, CAMERA_MODE_FREE_ROAM, 1);
    end
    local targetMarioState = nearest_antibubble_mario_state_to_object(m.marioObj);
    if not targetMarioState then
        targetMarioState = gMarioStates[0];
    end

    local target = targetMarioState.marioObj;
    local angleToPlayer = obj_angle_to_object(m.marioObj, target);
    local pitchToPlayer = obj_pitch_to_object(m.marioObj, target);
    local distanceToPlayer = dist_between_objects(m.marioObj, target);

    -- Show results if run has ended
    if (m.playerIndex == 0) then
        if levelData.runState ~= 1 then
            return set_mario_finished_master_cap(m)
        end
    end

    -- create bubble
    if (m.bubbleObj == nil and is_player_in_local_area(m) ~= 0) then
        m.bubbleObj = spawn_non_sync_object(id_bhvMasterCapBubblePlayer, E_MODEL_MASTER_CAP, m.marioObj.oPosX, m.marioObj.oPosY, m.marioObj.oPosZ, function(o)
            o.heldByPlayerIndex = m.playerIndex;
        end);
    end

    -- force inactive state
    if (m.heldObj ~= nil) then mario_drop_held_object(m); end
    m.heldByObj = nil;
    local nearestObj = obj_get_nearest_object(m.marioObj)
    m.marioObj.oIntangibleTimer = (nearestObj and nearestObj.oInteractType == INTERACT_WARP) and 0 or -1;
    m.visibleToObjects = false
    m.squishTimer = 0;
    m.bounceSquishTimer = 0;
    set_character_animation(m, CHAR_ANIM_SLEEP_IDLE);

    -- force inputs
    local oldPitch = m.faceAngle.x;
    local oldYaw   = m.faceAngle.y;
    m.faceAngle.x = 0;
    m.faceAngle.y = m.intendedYaw;
    m.forwardVel = m.intendedMag * 1.6;
    if (m.input & INPUT_A_DOWN ~= 0) then m.vel.y = m.vel.y + 5.5; end
    if (m.input & INPUT_Z_DOWN ~= 0) then m.vel.y = m.vel.y - 5.5; end

    -- set and smooth velocity
    local oldVel = { x = m.vel.x, y = m.vel.y, z = m.vel.z };
    set_vel_from_pitch_and_yaw(m);
    m.vel.x = (oldVel.x * 0.9 + m.vel.x * 0.1);
    m.vel.y = (oldVel.y * 0.9 + m.vel.y * 0.1);
    m.vel.z = (oldVel.z * 0.9 + m.vel.z * 0.1);

    -- enforce minimum y for the level
    local hasMinY, minY = get_area_minimum_y();
    if (hasMinY and m.pos.y < minY) then
        m.vel.y = math.max(0, m.vel.y);
        m.pos.y = m.pos.y + 25;
    end

    -- move player
    local step = perform_air_step(m, 0)
    if step == AIR_STEP_LANDED then
        m.vel.y = m.vel.y + 10.0;
    elseif step == AIR_STEP_HIT_LAVA_WALL then
        m.vel.x = m.vel.x * -0.99;
        m.vel.z = m.vel.z * -0.99;
    end
    -- always look toward target
    m.faceAngle.x = pitchToPlayer - approach_s32(math.s16(pitchToPlayer - oldPitch), 0, 0x600, 0x600);
    m.faceAngle.y = angleToPlayer - approach_s32(math.s16(angleToPlayer - oldYaw  ), 0, 0x600, 0x600);
    m.marioObj.header.gfx.angle.x = m.faceAngle.x;
    m.marioObj.header.gfx.angle.y = m.faceAngle.y;

    -- offset the player model to be in the center of the bubble
    bubbled_offset_visual(m);

    -- make invisible on -1 lives
    --[[
    if (m.playerIndex == 0) {
        if (m.numLives <= -1) {
            m.marioObj.header.gfx.node.flags |= GRAPH_RENDER_INVISIBLE;
            level_trigger_warp(m, WARP_OP_DEATH);
            return set_mario_action(m, ACT_SOFT_BONK, 0);
        } else {
            m.marioObj.header.gfx.node.flags &= ~GRAPH_RENDER_INVISIBLE;
        }
    }
    ]]

    --if (gLocalBubbleCounter > 0) then gLocalBubbleCounter--; }

    -- pop bubble
    --[[
    if (m.playerIndex == 0 && distanceToPlayer < 120 && is_player_active(targetMarioState) && m.numLives != -1 && gLocalBubbleCounter == 0) {
        mario_pop_bubble(m);
        return TRUE;
    }
    ]]

    return 0;
end

hook_mario_action(ACT_MASTER_CAP_RESULTS, act_master_cap_results)
hook_mario_action(ACT_MASTER_CAP_BUBBLED, {every_frame = act_master_cap_bubbled, gravity = function(m) return 1 end})

function set_mario_finished_master_cap(m)
    gPlayerSyncTable[m.playerIndex].diedInRun = true
    if network_player_master_cap_count() <= 0 then
        if not master_cap_allowed() then
            if warpToHubTimer < 0 then
                warpToHubTimer = 20
                play_transition(WARP_TRANSITION_FADE_INTO_CIRCLE, 20, 0, 0, 0)
            end
        else
            if m.action ~= ACT_MASTER_CAP_RESULTS then
                set_mario_action(m, ACT_MASTER_CAP_RESULTS, 0)
            end
        end
    else
        if m.action ~= ACT_DISAPPEARED then
            mario_set_master_cap_bubbled(m)
        end
    end
end

function master_cap_box_active()
    local o = obj_get_first_with_behavior_id(id_bhvMasterCapBox)
    if not o then return false end
    if o.oSubAction > 0 then return false end
    return true, o
end

function master_cap_get_spawn(spawnName, spawnFunc, level, area, offsetY, blockNewSpawns)
    level = level or gNetworkPlayers[0].currLevelNum
    area = area or gNetworkPlayers[0].currAreaIndex
    mul_random_seed(hash(spawnName)*level*area)
    local _, levelData = get_romhack_level_data(level, area)
    if levelData[spawnName] == 0 then return end
    if not blockNewSpawns and not levelData[spawnName] and level < LEVEL_COUNT and gNetworkPlayers[0].currLevelNum == level and gNetworkPlayers[0].currAreaIndex == area then
        local surfData = find_surface_from_list(surfaceList, spawnFunc)
        levelData[spawnName] = {
            x = surfData.x,
            y = surfData.y + (offsetY or 0),
            z = surfData.z,
        }
        log_to_console("Better Coins: Created new spawn for '"..spawnName.."' at ("..math.round(levelData[spawnName].x)..", "..math.round(levelData[spawnName].y)..", "..math.round(levelData[spawnName].z)..")")
    end
    return levelData[spawnName]
end

function master_cap_spawn_exists(spawnName)
    local _, hackData = get_romhack_data()
    for _, hackLevelData in pairs(hackData) do
        if type(hackLevelData) == "table" then
            for i = 1, 7 do
                if hackLevelData[i] and hackLevelData[i][spawnName] then
                    return true
                end
            end
        end
    end
    return false
end

local function spawn_req_master_cap(surfInfo)
    local m = gMarioStates[0] ---@type MarioState
    local startFloorHeight, startFloor = find_floor(m.spawnInfo.startPos.x, m.spawnInfo.startPos.y, m.spawnInfo.startPos.z)
    local dist = math.sqrt((surfInfo.x - m.spawnInfo.startPos.x)^2 + (surfInfo.y - startFloorHeight)^2 + (surfInfo.z - m.spawnInfo.startPos.z)^2)
    if dist < 1000 and dist > 300 then
        return true
    end
end

local function spawn_req_master_door(surfData)
    local m = gMarioStates[0] ---@type MarioState

    local nTree, nTreeDist = nearest_object_with_behavior_id_to_pos(surfData.x, surfData.y, surfData.z, id_bhvTree)
    if (not nTree or nTreeDist > 300) and surfData.smallEdge > 500 then
        return true
    end
end

local function spawn_req_scarecrow()
    return true
end

local function spawn_req_shopkeeper(surfData)
    local startPos = gMarioStates[0].spawnInfo.startPos
    local startFloorHeight, startFloor = find_floor(startPos.x, startPos.y, startPos.z)
    if surfData.y < find_water_level(surfData.x, surfData.z) then return false end
    if surfData.smallEdge < 500 then return false end
    local dist = math.sqrt((surfData.x - startPos.x)^2 + (surfData.y - startFloorHeight)^2 + (surfData.z - startPos.z)^2)
    if dist < 2000 and dist > 300 then
        return true
    end
end

local function spawn_req_retro(surfData)
    local startPos = gMarioStates[0].spawnInfo.startPos
    local startFloorHeight, startFloor = find_floor(startPos.x, startPos.y, startPos.z)
    if surfData.y < find_water_level(surfData.x, surfData.z) then return false end
    return true
end

-- Handles only spawning one scarecrow
function master_cap_request_scarecrow_spawn()
    local scarecrowSpawnPos = master_cap_get_spawn("scarecrow")
    if scarecrowSpawnPos then
        spawn_sync_object(id_bhvMasterCapScarecrow, E_MODEL_SCARECROW, scarecrowSpawnPos.x, scarecrowSpawnPos.y, scarecrowSpawnPos.z, function(o)
            
        end)
    end
end

local prevCoinsBest = 0
local prevTimeBest = 0
local entranceAreaNum = 1
local function on_sync()
    local m = gMarioStates[0]
    local np = gNetworkPlayers[0]

    local shopSpawn = master_cap_get_spawn("shopkeeper", spawn_req_shopkeeper, nil, nil, nil, np.currLevelNum ~= gLevelValues.exitCastleLevel or master_cap_spawn_exists("shopkeeper"))
    if shopSpawn then
        spawn_sync_object_if_not_exist(id_bhvShopkeeper, E_MODEL_SHOPKEEPER, shopSpawn.x, shopSpawn.y, shopSpawn.z, function (o)
            shopSpawn.yaw = shopSpawn.yaw or atan2s(m.pos.z - shopSpawn.z, m.pos.x - shopSpawn.x)
            o.oMoveAngleYaw = shopSpawn.yaw
            o.oFaceAngleYaw = shopSpawn.yaw
        end)
    end

    local retroSpawn = master_cap_get_spawn("retroSecret", spawn_req_retro, nil, nil, nil)
    if retroSpawn then
        spawn_non_sync_object(id_bhvRetroSecret, E_MODEL_RETRO_SECRET, retroSpawn.x, retroSpawn.y, retroSpawn.z, function (o)
            o.oNumLootCoins = modfs_storage_load_bool(retro_secret_get_save_flag(), false) and 10 or 150
        end)
    end

    if not master_cap_allowed(true) then return end
    local levelNum, levelData = master_cap_get_level()
    local hackData = get_romhack_data()

    if master_cap_allowed() then
        gLevelValues.disableActs = true
        set_ttc_speed_setting(TTC_SPEED_STOPPED)
    end


    prevCoinsBest, prevTimeBest = master_cap_get_record(levelNum)

    local levelNum = gNetworkPlayers[0].currLevelNum
    local areaNum = gNetworkPlayers[0].currAreaIndex

    -- Spawn Door
    local masterDoorSpawn = master_cap_get_spawn("masterDoor", spawn_req_master_door, levelNum, areaNum, nil, np.currLevelNum ~= gLevelValues.exitCastleLevel or master_cap_spawn_exists("masterDoor"))
    if not doorCheck and masterDoorSpawn then
        spawn_sync_object_if_not_exist(id_bhvDoorWarp, E_MODEL_MASTER_DOOR, masterDoorSpawn.x, masterDoorSpawn.y, masterDoorSpawn.z, function(o)
            o.oFaceAnglePitch = 0
            o.oFaceAngleYaw = masterDoorSpawn.yaw or 0
            o.oFaceAngleRoll = 0

            o.oMoveAnglePitch = o.oFaceAnglePitch
            o.oMoveAngleYaw = o.oFaceAngleYaw
            o.oMoveAngleRoll = o.oFaceAngleRoll
        end, function(o)
            return obj_get_model_id_extended(o) == E_MODEL_MASTER_DOOR
        end)
    end
    
    -- Spawn Cap
    if (master_cap_allowed() or np.currLevelNum == LEVEL_MASTER_CAP_STAGE) and hud_get_value(HUD_DISPLAY_COINS) == 0 then
        local masterCapSpawn = master_cap_get_spawn("masterCap", spawn_req_master_cap, levelNum, areaNum, 400, get_level_course_num(levelNum) == 0 or np.currAreaIndex ~= entranceAreaNum)
        if masterCapSpawn and masterCapSpawn ~= 0 and levelData ~= nil and levelData.runState == 0 then
            spawn_sync_object_if_not_exist(id_bhvMasterCapBox, E_MODEL_MASTER_CAP, masterCapSpawn.x, masterCapSpawn.y, masterCapSpawn.z, function (o)
                o.oFaceAnglePitch = 0
                o.oFaceAngleYaw = masterCapSpawn.yaw or 0
                o.oFaceAngleRoll = 0

                o.oMoveAnglePitch = o.oFaceAnglePitch
                o.oMoveAngleYaw = o.oFaceAngleYaw
                o.oMoveAngleRoll = o.oFaceAngleRoll
            end)
        end
    end
end

prevLevelMusic = 0
local function on_seq_load(player, seqId)
    if player == SEQ_PLAYER_LEVEL then
        prevLevelMusic = seqId
        local _, levelData = master_cap_get_level()
        if levelData.runState == 1 then
            return 0
        end
    end
end

local prevRunState = 0
local function master_cap_music_update(levelData)
    local m = gMarioStates[0]
    local runState = levelData and levelData.runState or 0
    if gPlayerSyncTable[0].diedInRun then
        runState = 2
    elseif runState == 2 and not (m.action == ACT_MASTER_CAP_BUBBLED or m.action == ACT_MASTER_CAP_RESULTS) then
        runState = 0
    end

    if runState > 0 then
        local volume = is_game_paused() and 0.25 or 0.80
        local volShift = runState ~= 2 and 1 or math.clamp((masterCapMusicFreq - 0.7)/0.6, 0, 1)
        local volShiftInv = 1 - volShift
        if prevRunState ~= runState then
            stop_background_music(prevLevelMusic)
            audio_stream_play(MUSIC_MASTER_CAP, false, 0.75)
            audio_stream_play(MUSIC_MASTER_CAP_END, false, 0.75)
            prevRunState = runState
        end
        if runState == 1 then
            --play_secondary_music(0, 0, 0, 50)
        end
        local freqTargetTime = 1 + (math.max(450 - levelData.capTimer, 0)/450)*0.3
        local freqTarget = runState == 2 and 0.7 or freqTargetTime

        masterCapMusicFreq = math.lerp(masterCapMusicFreq, freqTarget, 0.02) or 1
        audio_stream_set_frequency(MUSIC_MASTER_CAP, masterCapMusicFreq)
        audio_stream_set_frequency(MUSIC_MASTER_CAP_END, masterCapMusicFreq)
        audio_stream_set_volume(MUSIC_MASTER_CAP, volume * volShift)
        audio_stream_set_volume(MUSIC_MASTER_CAP_END, volume * volShiftInv)
    else
        if prevRunState ~= runState then
            audio_stream_set_position(MUSIC_MASTER_CAP, 0)
            audio_stream_set_position(MUSIC_MASTER_CAP_END, 0)
            audio_stream_set_frequency(MUSIC_MASTER_CAP, 1)
            audio_stream_set_frequency(MUSIC_MASTER_CAP_END, 1)
            audio_stream_stop(MUSIC_MASTER_CAP)
            audio_stream_stop(MUSIC_MASTER_CAP_END)
            --stop_secondary_music(50)
            masterCapMusicFreq = 0
            prevRunState = runState
        end
    end
end

local queueUnpause = false
local skyboxLight = 0
local function master_cap_update()
    local levelNum, levelData = master_cap_get_level()
    local m = gMarioStates[0] ---@type MarioState
    local p = gPlayerSyncTable[0]
    local np = gNetworkPlayers[0]
    local runActive = levelData ~= nil and levelData.runState == 1

    p.starExitAct = (m.action == ACT_STAR_DANCE_EXIT or m.action == ACT_JUMBO_STAR_CUTSCENE)

    if gNetworkPlayers[0].currLevelNum == LEVEL_MASTER_CAP_STAGE then
        skyboxLight = math.lerp(skyboxLight, levelData.runState == 1 and 255 or 0, 0.03) 
        set_skybox_color(0, skyboxLight)
        set_skybox_color(1, skyboxLight)
        set_skybox_color(2, skyboxLight)
    end

    if queueUnpause then
        game_unpause()
        queueUnpause = false
    end

    -- Check for Defeating Final Bowser
    if m.action == ACT_JUMBO_STAR_CUTSCENE or np.currLevelNum == LEVEL_ENDING then
        gGlobalSyncTable.defeatFinalBowser = true
    end
    if network_is_server() then
        -- Saves if someone has defeated bowser
        if prevBowserBeat ~= nil then
            if prevBowserBeat ~= gGlobalSyncTable.defeatFinalBowser then
                modfs_storage_save_bool(save_file_prefix("defeatFinalBowser"), gGlobalSyncTable.defeatFinalBowser)
                log_to_console("Better Coins: Saved Bowser"..(gGlobalSyncTable.defeatFinalBowser and "" or " Not").." Being Defeated")
            end
        end
        prevBowserBeat = gGlobalSyncTable.defeatFinalBowser
    end
    
    -- Actual Master Cap Stuffs
    if warpToHubTimer > 0 then
        warpToHubTimer = warpToHubTimer - 1
        if warpToHubTimer <= 0 then
            warp_to_start_level()
            if not master_cap_allowed() then
                -- used for master cap exit pre-unlock
                --play_transition(WARP_TRANSITION_FADE_FROM_CIRCLE, 30, 0, 0, 0)
            else
                play_transition(WARP_TRANSITION_FADE_FROM_COLOR, 30, 230, 230, 230)
            end
            warpToHubTimer = -1
        end
    end


    if masterCapLevelColor.r ~= 255 or masterCapLevelColor.g ~= 255 or masterCapLevelColor.b ~= 255 then
        masterCapLevelColor.r = math.ceil(math.lerp(masterCapLevelColor.r, 255, 0.03))
        masterCapLevelColor.g = math.ceil(math.lerp(masterCapLevelColor.g, 255, 0.03))
        masterCapLevelColor.b = math.ceil(math.lerp(masterCapLevelColor.b, 255, 0.03))
        set_lighting_color(0, masterCapLevelColor.r * worldColor.lighting.r/255)
        set_lighting_color(1, masterCapLevelColor.g * worldColor.lighting.g/255)
        set_lighting_color(2, masterCapLevelColor.b * worldColor.lighting.b/255)
        set_lighting_color_ambient(0, masterCapLevelColor.r * worldColor.ambient.r/255)
        set_lighting_color_ambient(1, masterCapLevelColor.g * worldColor.ambient.g/255)
        set_lighting_color_ambient(2, masterCapLevelColor.b * worldColor.ambient.b/255)
        set_skybox_color(0, masterCapLevelColor.r * worldColor.skybox.r/255)
        set_skybox_color(1, masterCapLevelColor.g * worldColor.skybox.g/255)
        set_skybox_color(2, masterCapLevelColor.b * worldColor.skybox.b/255)
        set_fog_color(0, masterCapLevelColor.r * worldColor.fog.r/255)
        set_fog_color(1, masterCapLevelColor.g * worldColor.fog.g/255)
        set_fog_color(2, masterCapLevelColor.b * worldColor.fog.b/255)
        set_vertex_color(0, masterCapLevelColor.r * worldColor.vertex.r/255)
        set_vertex_color(1, masterCapLevelColor.g * worldColor.vertex.g/255)
        set_vertex_color(2, masterCapLevelColor.b * worldColor.vertex.b/255)
    else
        worldColor.lighting.r = get_lighting_color(0)
        worldColor.lighting.g = get_lighting_color(1)
        worldColor.lighting.b = get_lighting_color(2)
        worldColor.ambient.r = get_lighting_color_ambient(0)
        worldColor.ambient.g = get_lighting_color_ambient(1)
        worldColor.ambient.b = get_lighting_color_ambient(2)
        worldColor.skybox.r = get_skybox_color(0)
        worldColor.skybox.g = get_skybox_color(1)
        worldColor.skybox.b = get_skybox_color(2)
        worldColor.fog.r = get_fog_color(0)
        worldColor.fog.g = get_fog_color(1)
        worldColor.fog.b = get_fog_color(2)
        worldColor.vertex.r = get_vertex_color(0)
        worldColor.vertex.g = get_vertex_color(1)
        worldColor.vertex.b = get_vertex_color(2)
    end


    if not master_cap_allowed(true) then return end
    master_cap_music_update(levelData)
    
    -- Locally Apply Master Cap
    if runActive then
        m.capTimer = levelData.capTimer
        m.flags = m.flags | (MARIO_WING_CAP | MARIO_VANISH_CAP | MARIO_METAL_CAP)
        if m and m.area and m.area.camera then
            if (m.area.camera.cutscene == CUTSCENE_STAR_SPAWN) or (m.area.camera.cutscene == CUTSCENE_RED_COIN_STAR_SPAWN) then
                disable_time_stop_including_mario()
                m.freeze = 1
                m.area.camera.cutscene = 0
            end
        end

        if m.action ~= ACT_MASTER_CAP_RESULTS then
            sPrevAct[m.playerIndex].prevActionAnimFrame = m.marioObj.header.gfx.animInfo.animFrame
            sPrevAct[m.playerIndex].prevActionAnimAccel = m.marioObj.header.gfx.animInfo.animAccel
            sPrevAct[m.playerIndex].prevAction = m.action
            sPrevAct[m.playerIndex].prevActionTimer = m.actionTimer
            sPrevAct[m.playerIndex].prevActionState = m.actionState
            sPrevAct[m.playerIndex].prevActionArg = m.actionArg
        end

        if p.diedInRun then
            set_mario_finished_master_cap(m)
        end
    else
        p.diedInRun = false
    end

    -- Ensure there's a master cap table to push info to
    for pI = 0, MAX_PLAYERS - 1 do
        local levelNum, levelData = master_cap_get_level(pI)
        if levelNum ~= -1 and not levelData then
            master_cap_init_level(levelNum)
        end
    end

    if network_is_server() then
        -- Update All Levels' Runs
        for levelNum, levelData in pairs(gMasterCapServerState) do
            if levelData.runState == 1 then
                if levelData.coins >= 999 then
                    master_cap_stop_course(levelNum)
                end
                if levelData.coins >= gLevelValues.coinsRequiredForCoinStar*1.5 and levelNum ~= LEVEL_MASTER_CAP_STAGE then
                    if not levelData.spawnedScarecrow then
                        local targetIndex = 0
                        for pI = 0, MAX_PLAYERS - 1 do
                            if levelNum == master_cap_get_level(pI) then
                                targetIndex = pI
                                break
                            end
                        end
                        if targetIndex ~= 0 then
                            network_send_to(targetIndex, true, {packetType = PACKET_TYPE_MASTER_CAP_SCARECROW})
                        else
                            master_cap_request_scarecrow_spawn()
                        end
                        log_to_console("Better Coins: Master Cap - Requested index "..tostring(targetIndex).." to spawn a Scarecrow")
                    end
                    levelData.spawnedScarecrow = true
                else
                    levelData.spawnedScarecrow = false
                end

                if levelData.capTimer > 0 then
                    if network_player_connected_count() <= 1 and (m.action & ACT_FLAG_INTANGIBLE ~= 0 or (is_game_paused() and mods_get_all_pausable())) then
                        -- Don't decrease
                    else
                        levelData.capTimer = levelData.capTimer - 1
                    end

                    if network_player_master_cap_count(levelNum) == 0 then
                        master_cap_stop_course(levelNum)
                        local isRecord = levelData.newRecord
                        local noOneInLevel = true
                        for pI = 0, MAX_PLAYERS - 1 do
                            if levelNum == master_cap_get_level(pI) then
                                noOneInLevel = false
                            end
                        end

                        -- Check if no one is in the level to report "ditched"
                        if noOneInLevel then
                            djui_popup_create_global(levelData.levelName..(levelData.levelName:sub(-1):lower() == "s" and "'" or "'s").."\nMaster Cap Challenge\nwas Ditched...\n\n" .. (isRecord and "\\#ffff00\\New Record!\n" or "") .. "Coins: " .. tostring(levelData.coins) .. " | Time: " .. timestamp(levelData.coinTimer), isRecord and 6 or 5)
                            levelData.runState = 2
                        end
                    end
                else
                    master_cap_stop_course(levelNum)
                end

                for pI = 0, MAX_PLAYERS - 1 do
                    local m = gMarioStates[pI]
                    if mario_master_cap_active(m, levelNum) and gPlayerSyncTable[pI].starExitAct then
                        master_cap_stop_course(levelNum)
                    end
                end

                if levelData.capTimer%30 == 0 then
                    network_send(false, {
                        packetType = PACKET_TYPE_MASTER_CAP_UPDATE,
                        levelNum = levelNum,
                        capTimer = levelData.capTimer,
                        runState = levelData.runState,
                    })
                end

                levelData.totalTimer = levelData.totalTimer + 1
            elseif levelData.runState == 2 then
                local noOneInLevel = true
                for pI = 0, MAX_PLAYERS - 1 do
                    if levelNum == master_cap_get_level(pI) then
                        noOneInLevel = false
                    end
                end
                if noOneInLevel then
                    log_to_console("Better Coins: Master Cap / Level" .. tostring(levelNum) .. " - Setting Run State to 0")
                    levelData.runState = 0
                    network_send(true, {
                        packetType = PACKET_TYPE_MASTER_CAP_LEVEL_RESET,
                        levelNum = levelNum,
                    })
                end
            end
        end
    else
        if levelData.capTimer > 0 then
            if m.action & ACT_FLAG_INTANGIBLE == 0 or network_player_connected_count() > 1 then
                levelData.capTimer = math.max(levelData.capTimer - 1, 5)
            end
        end
    end
end

local TEXT_RESULT_COINS = "Coins Collected:"
local TEXT_RESULT_PB = "Personal Best: "
local TEXT_RESULT_TIME = "Time Spent:"
local TEXT_RECORD = "HI SCORE"
local function master_cap_render()
    local m = gMarioStates[0]
    local levelNum, levelData = master_cap_get_level()
    djui_hud_set_resolution(RESOLUTION_N64)
    local sWidth = djui_hud_get_screen_width() + 1
    local sHeight = djui_hud_get_screen_height()

    if m.action == ACT_MASTER_CAP_RESULTS and master_cap_allowed() then
        local record = levelData.newRecord and m.actionState > 3
        local recordFlash = record and sins(m.actionTimer*0x1000) * 50.0 + 200.0 or 255
        djui_hud_set_color(0, 0, 0, 150)
        djui_hud_render_rect(0, 0, sWidth, sHeight)
        djui_hud_set_color(255, 255, 255, 255)

        local currCoins = levelData.coins
        local currTime = levelData.coinTimer

        -- Render Personal and Server Best
        djui_hud_set_font(FONT_NORMAL)
        local printCoinsBest = record and currCoins or prevCoinsBest
        local printTimeBest = record and currTime or prevTimeBest
        local printBest = TEXT_RESULT_PB .. tostring(printCoinsBest) .. " - " .. timestamp(printTimeBest)
        djui_hud_set_color(recordFlash, recordFlash, record and 0 or 255, 255)
        djui_hud_print_text(printBest, sWidth*0.5 - djui_hud_measure_text(printBest)*0.25, sHeight - 22, 0.5)

        -- Render Coins Collected
        djui_hud_set_color(255, 255, 255, 255)
        djui_hud_set_font(FONT_NORMAL)
        djui_hud_print_text(TEXT_RESULT_COINS, sWidth*0.5 - djui_hud_measure_text(TEXT_RESULT_COINS)*0.25, 60, 0.5)
        local coinCount = m.actionState < 1 and 0 or currCoins
        if m.actionState == 1 then
            coinCount = math.ceil(math.lerp(0, currCoins, math.clamp(m.actionTimer/math.min(currCoins, 150), 0, 1)))
        end
        local coinRender = tostring(coinCount)
        djui_hud_set_font(FONT_RECOLOR_HUD)
        djui_hud_print_text(coinRender, sWidth*0.5 - djui_hud_measure_text(coinRender) - 4, 80, 2)
        if m.actionState > 1 then
            local coinTimeRender = tostring(math.round(currCoins/(math.max(currTime, 1)/30)*10)*0.1).."/s"
            djui_hud_print_text(coinTimeRender, sWidth*0.5 + djui_hud_measure_text(coinRender) + 16, 80 + 16, 1)
        end

        -- Render Timestamp
        djui_hud_set_font(FONT_NORMAL)
        djui_hud_print_text(TEXT_RESULT_TIME, sWidth*0.5 - djui_hud_measure_text(TEXT_RESULT_TIME)*0.25, 120, 0.5)
        local timeCount = m.actionState < 3 and 0 or currTime
        if m.actionState == 3 then
            timeCount = math.lerp(0, currTime, math.clamp(m.actionTimer/math.min(currTime/30, 150), 0, 1))
        end
        local timeRender = timestamp(timeCount)
        djui_hud_set_font(FONT_RECOLOR_HUD)
        djui_hud_print_text(timeRender, sWidth*0.5 - djui_hud_measure_text(timeRender)*0.5 - 2, 140, 1)

        if record then
            djui_hud_set_font(FONT_HUD)
            djui_hud_set_color(recordFlash, recordFlash, recordFlash, 255)
            djui_hud_print_text(TEXT_RECORD, sWidth*0.5 - djui_hud_measure_text(TEXT_RECORD)*0.5 - 2, sHeight - 70, 1)
        end
    end
end

local function on_death()
    local m = gMarioStates[0]
    local levelNum, levelData = master_cap_get_level()
    if levelData.runState == 1 then
        set_mario_finished_master_cap(m)
        return false
    end
end

local function allow_force_water_interaction(m, water)
    return m.action ~= ACT_MASTER_CAP_BUBBLED and m.action ~= ACT_MASTER_CAP_RESULTS
end

local function easier_mario_viewing_expirience(m)
    local levelNum, levelData = master_cap_get_level()
    if levelData.runState == 1 then
        local bodyState = m.marioBodyState
        m.fadeWarpOpacity = 245
        bodyState.modelState = (MODEL_STATE_METAL | MODEL_STATE_NOISE_ALPHA) | (0x100 | 245)
    end
end

local prevLevel = 0
local wasMasterCap = false
local skyboxReplace = {}
for i = 0, 63 do
    local hex = num_to_hex(i)
    hex = string.sub(hex, 3, #hex)
    if #hex < 2 then
        hex = "0"..hex
    end
    skyboxReplace["ccm_skybox_texture_000" .. hex] = get_texture_info("master_cap_sky." .. string.format("%02d", i))
end
local function on_level_init()
    update_save() -- Just update save here i'm too lazyy
    entranceAreaNum = gNetworkPlayers[0].currAreaIndex

    -- Set skybox dependant on level
    if gNetworkPlayers[0].currLevelNum == LEVEL_MASTER_CAP_STAGE then
        set_skybox_color(0, 0)
        set_skybox_color(1, 0)
        set_skybox_color(2, 0)
        for name, tex in pairs(skyboxReplace) do
            texture_override_set(name, tex)
        end
        wasMasterCap = true
    elseif wasMasterCap then
        set_skybox_color(0, 255)
        set_skybox_color(1, 255)
        set_skybox_color(2, 255)
        for name, _ in pairs(skyboxReplace) do
            texture_override_reset(name)
        end
        wasMasterCap = false
    end

    local levelNum, levelData = master_cap_get_level()
    if not master_cap_allowed() then return end
    gLevelValues.disableActs = true
    set_ttc_speed_setting(TTC_SPEED_STOPPED)
    -- Punish late master cap entry
    if levelNum == master_cap_get_merged_level_num() and levelData.runState == 1 and prevLevel ~= levelNum then
        gPlayerSyncTable[0].diedInRun = true
    end
    prevLevel = levelNum
end

local function on_mods_loaded()
    -- Update save stuff on mods loaded maybe
    update_save()

    -- Block Character Select from Opening Mid-Run
    if _G.charSelectExists then
        _G.charSelect.hook_allow_menu_open(function ()
            local levelNum, levelData = master_cap_get_level()
            return levelData.runState ~= 1, "Currently in Master Cap Run"
        end)
    end
end

local function on_pause_exit()
    local levelNum, levelData = master_cap_get_level()
    if levelNum == gLevelValues.exitCastleLevel or network_player_master_cap_count() > 1 then return true end
    if levelData.runState == 1 then
        gPlayerSyncTable[0].diedInRun = true
        queueUnpause = true
        return false
    end
end

-- Emulate water around master cap switch since water boxes are too jank
local function emulate_water(x, z, waterLevel)
    if gNetworkPlayers[0].currLevelNum ~= LEVEL_MASTER_CAP_STAGE then
        return waterLevel
    end
    local y = 4180
    for i = 0, MAX_PLAYERS - 1 do
        if gMarioStates[i].pos.x == x and gMarioStates[i].pos.z == z then
            y = gMarioStates[i].pos.y
            break
        end
    end
    local floorHeight, floor = find_floor(x, y, z)
    if floor and floor.type == SURFACE_WATER then
        if floorHeight > 5100 then
            local heightDist = 1 - (floorHeight - 5100)/200
            -- 5310 at top, 5200 at buttom
            return 5310 - heightDist*120
        end
        return 4080
    end
end

hook_event(HOOK_ON_SYNC_VALID, on_sync)
hook_event(HOOK_UPDATE, master_cap_update)
hook_event(HOOK_ON_HUD_RENDER_BEHIND, master_cap_render)
hook_event(HOOK_ON_DEATH, on_death)
hook_event(HOOK_MARIO_UPDATE, easier_mario_viewing_expirience)
hook_event(HOOK_ALLOW_FORCE_WATER_ACTION, allow_force_water_interaction)
hook_event(HOOK_ON_LEVEL_INIT, on_level_init)
hook_event(HOOK_ON_MODS_LOADED, on_mods_loaded)
hook_event(HOOK_ON_PAUSE_EXIT, on_pause_exit)
hook_event(HOOK_ON_ADD_SURFACE, add_surface)
hook_event(HOOK_ON_SEQ_LOAD, on_seq_load)
hook_event(HOOK_ON_EXIT, update_save)
hook_event(HOOK_ON_FIND_WATER_LEVEL, emulate_water)
