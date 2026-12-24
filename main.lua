-- name: Better Coins
-- description: Overhauls coin collecting in Super Mario 64 to make it satisfying and rewarding rather than a chore.\n\nMade by: Squishy6094\n\nGithub:\n\\#6666FF\\Squishy6094/better-coins-coop
-- category: qol

--[[
    - run end hud logic outside outside of action 
]]

savedCoinCount = math.round(modfs_storage_load_integer("coins", 0))
log_to_console("Better Coins: User Coins - " .. tostring(savedCoinCount))
savedCoinCountStart = savedCoinCount

function save_coin_count()
    modfs_storage_save_integer("coins", savedCoinCount)
end

gLevelValues.previewBlueCoins = 1
gLevelValues.respawnBlueCoinsSwitch = 1

gGlobalSyncTable.mouseGrab = false
gGlobalSyncTable.courtyardSecretSolved = false

-- Handle Level and Server Settings
gBetterCoinValues = {
    numCoinsToLife = 100,
    livesEnabled = true,
}
local function on_mods_loaded()
    -- Handle coin lives ourselves, double for fun
    gBetterCoinValues.numCoinsToLife = gLevelValues.numCoinsToLife*2
    gLevelValues.numCoinsToLife = 0
end

hook_event(HOOK_ON_MODS_LOADED, on_mods_loaded)

gMousePosX = 0
gMousePosY = 0

local prevLives = -1
gMarioCoinRange = {}
for i = 0, MAX_PLAYERS - 1 do
    gMarioCoinRange[i] = 0
end
local coinRangeHooks = {}
local function mario_update_coin_range(m)
    gPlayerSyncTable[0].betterCoinsCount = savedCoinCount

    local livesClamp = math.clamp(m.numLives, 0, gLevelValues.maxLives)
    if m.playerIndex == 0 and gBetterCoinValues.livesEnabled and prevLives ~= livesClamp then
        if prevLives == -1 then
            local noLivesReason = nil
            if GAMEMODE_ACTIVE then
                noLivesReason = "Gamemode"
            elseif m.numLives >= 100 then
                noLivesReason = "Started with 100 Lives"
            else
                m.numLives = modfs_storage_load_integer("lives", 4)
            end
            if noLivesReason then
                gBetterCoinValues.livesEnabled = false
                log_to_console("Better Coins: Lives Disabled for this session ("..noLivesReason..")", CONSOLE_MESSAGE_WARNING)
            end
            prevLives = m.numLives
        end
        if gBetterCoinValues.livesEnabled then
            modfs_storage_save_integer("lives", livesClamp)
        end
        prevLives = livesClamp
    end

    gMarioCoinRange[m.playerIndex] = 400 + math.sqrt(m.vel.x^2 + m.vel.y^2 + m.vel.z^2)
    if m.flags & MARIO_METAL_CAP ~= 0 then
        gMarioCoinRange[m.playerIndex] = gMarioCoinRange[m.playerIndex] * 2
    end
    if m.action & (ACT_FLAG_FLYING | ACT_FLAG_SWIMMING | ACT_FLAG_RIDING_SHELL) ~= 0 then
        gMarioCoinRange[m.playerIndex] = gMarioCoinRange[m.playerIndex] * 1.25
    end
    for _, func in pairs(coinRangeHooks) do
        output = func(m)
        if output then
            gMarioCoinRange[m.playerIndex] = gMarioCoinRange[m.playerIndex] * output
        end
    end
    if not gNetworkPlayers[m.playerIndex].connected then
        gMarioCoinRange[m.playerIndex] = 0
    end
end

hook_event(HOOK_ON_MODS_LOADED, function()
    hook_event(HOOK_MARIO_UPDATE, mario_update_coin_range)
end)

function hook_range_multiplier(func)
    if type(func) == "function" then
        table.insert(coinRangeHooks, func)
    end
end

-- Updates / Hooks --

gLevelValues.maxCoins = 9999

sRedCoinTextures = {
    get_texture_info("coin_seg3_texture_03005780"),
    get_texture_info("coin_seg3_texture_03005F80"),
    get_texture_info("coin_seg3_texture_03006780"),
    get_texture_info("coin_seg3_texture_03006F80"),
}

sSecretTextures = {
    get_texture_info("sparkles_seg4_texture_04027490"),
    get_texture_info("sparkles_seg4_texture_04027C90"),
    get_texture_info("sparkles_seg4_texture_04028490"),
    get_texture_info("sparkles_seg4_texture_04028C90"),
    get_texture_info("sparkles_seg4_texture_04029490"),
    get_texture_info("sparkles_seg4_texture_04029C90"),
}

local sBooCoinTextures = {
    get_texture_info("Boo-Coins-Side"),
    get_texture_info("Boo-Coins-Joyous1"),
    get_texture_info("Boo-Coins-Joyous2"),
    get_texture_info("Boo-Coins-Joyous3"),
}

local sRedStarTextures = {
    func = function(o, dist)
        if not obj_is_valid_for_interaction(o) then return end
        local oMarker = obj_get_nearest_object_with_behavior_id(o, id_bhvRedCoinStarMarker)
        if oMarker ~= nil then
            if o == obj_get_nearest_object_with_behavior_id(oMarker, id_bhvStarSpawnCoordinates) then
                return 
            end
        end
        return 0x8000
    end,
    get_texture_info("gd_texture_red_star_0"),
    get_texture_info("gd_texture_red_star_1"),
    get_texture_info("gd_texture_red_star_2"),
    get_texture_info("gd_texture_red_star_3"),
    get_texture_info("gd_texture_red_star_4"),
    get_texture_info("gd_texture_red_star_5"),
    get_texture_info("gd_texture_red_star_6"),
    get_texture_info("gd_texture_red_star_7"),
}

local radarBhvs = {
    [id_bhvBlueCoinSwitch] = sBooCoinTextures,
    [id_bhvRedCoin] = sRedCoinTextures,
    [id_bhvHiddenStarTrigger] = sSecretTextures,
    [id_bhvStarSpawnCoordinates] = sRedStarTextures,
}

local customCoinHudValue = 0
local coinAnim = 0
local coinSpeed = 0
local prevNumCoinsToLifeCount = 0

---@param m MarioState Mario Object
---@param bhvId BehaviorId|integer
---@return integer
local function mario_get_radar_dist_nearest_object_with_behavior_id(m, bhvId)
    local oTarget = obj_get_nearest_object_with_behavior_id(m.marioObj, bhvId);
    if not oTarget or obj_is_hidden(oTarget) ~= 0 then return 0x8000 end
    local rotDiff = 1 + math.abs(math.s16(m.faceAngle.y - atan2s((oTarget.oPosZ - m.pos.z), (oTarget.oPosX - m.pos.x)))/0x8000)*0.4
    local visableMario = collision_find_surface_on_ray(m.pos.x, (m.pos.y + m.marioObj.hitboxHeight*0.5), m.pos.z, oTarget.oPosX - m.pos.x, (oTarget.oPosY + oTarget.hitboxHeight*0.5) - (m.pos.y + m.marioObj.hitboxHeight*0.5), oTarget.oPosZ - m.pos.z, 1).surface == nil
    local dist = math.sqrt((oTarget.oPosX - m.pos.x)^2 + (oTarget.oPosY*2 - m.pos.y*2)^2 + (oTarget.oPosZ - m.pos.z)^2)
    dist = dist*(visableMario and 1 or 2)*rotDiff
    return radarBhvs[bhvId].func and radarBhvs[bhvId].func(oTarget, dist) or dist
end

local function update_dynos(name, enabled)
    for _, texTable in pairs(radarBhvs) do
        for id, tex in pairs(texTable) do
            if type(tex) == "userdata" then
                texTable[id] = get_texture_info(tex.name)
            end
        end
    end
end

hook_event(HOOK_ON_DYNOS_PACK_TOGGLED, update_dynos)

local prevTex = nil
local transOpacity = 1
local function coin_counter()
    local m = gMarioStates[0]
    local l = gLakituState
    djui_hud_set_resolution(RESOLUTION_N64)
    local sW = djui_hud_get_screen_width()
    local sH = djui_hud_get_screen_height()

    local levelNum, levelData = master_cap_get_level()
    local activeRun = levelData.runState > 0
    local coinTarget = activeRun and levelData.coins or m.numCoins
    if customCoinHudValue ~= -1 then
        customCoinHudValue = math.min(math.ceil(math.lerp(customCoinHudValue, coinTarget, 0.1)), coinTarget)
    end
    hud_set_value(HUD_DISPLAY_COINS, math.max(customCoinHudValue, 0))
    gLevelValues.hudCapTimer = 1

    gLevelValues.hudRedCoinsRadar = 0
    gLevelValues.hudSecretsRadar = 0

    -- Hud 
    if gBetterCoinValues.numCoinsToLife > 0 and not activeRun then
        if hud_get_value(HUD_DISPLAY_COINS) > (prevNumCoinsToLifeCount + gBetterCoinValues.numCoinsToLife) then
            m.numLives = m.numLives + 1
            play_sound(SOUND_GENERAL_COLLECT_1UP, gGlobalSoundSource)
            prevNumCoinsToLifeCount = prevNumCoinsToLifeCount + gBetterCoinValues.numCoinsToLife
        end
        prevNumCoinsToLifeCount = math.min(prevNumCoinsToLifeCount, m.numCoins)
    end

    if (m.marioObj) then
        local currTex = nil
        local currDist = 0x8000
        for bhvId, texTable in pairs(radarBhvs) do
            local dist = mario_get_radar_dist_nearest_object_with_behavior_id(m, bhvId);
            if currDist > dist then
                currTex = texTable
                currDist = dist
            end
        end

        if currDist and prevTex then
            local hudScale = hudDodge.find_average_hud_scale(0, 0)
            local targetCoinSpeed = math.clamp((500*5 / currDist), 0, 1)
            coinSpeed = math.lerp(coinSpeed, targetCoinSpeed, 0.1)
            coinAnim = (coinAnim + coinSpeed*0.5) % (#prevTex)
            local colorRed = (prevTex == sRedCoinTextures) and 0 or 255
            djui_hud_set_color(255, colorRed, colorRed, 255*coinSpeed*transOpacity)
            local dX, dY = hudDodge.find_open_hud_space(0, 0, 16*hudScale, 16*hudScale, 0, 1)
            djui_hud_render_texture(prevTex[math.floor(coinAnim) + 1], dX, dY, 0.5*hudScale, 0.5*hudScale)
        else
            coinSpeed = math.lerp(coinSpeed, 0, 0.1)
        end

        if prevTex ~= currTex then
            transOpacity = math.clamp(transOpacity - 0.1, 0, 1)
            if transOpacity == 0 then
                prevTex = currTex
            end
        else
            transOpacity = math.clamp(transOpacity + 0.1, 0, 1)
        end

        --[[
        -- Red Coin Radar
        local redCoin = obj_get_nearest_object_with_behavior_id(m.marioObj, id_bhvRedCoin);
        if (redCoin) then
            local dist = math.sqrt((redCoin.oPosX - m.pos.x)^2 + (redCoin.oPosY - m.pos.y)^2 + (redCoin.oPosZ - m.pos.z)^2)
            local visableCam = collision_find_surface_on_ray(l.pos.x, l.pos.y, l.pos.z, redCoin.oPosX - l.pos.x, redCoin.oPosY - l.pos.y, redCoin.oPosZ - l.pos.z, 1).surface == nil
            local visableMario = collision_find_surface_on_ray(m.pos.x, m.pos.y, m.pos.z, redCoin.oPosX - m.pos.x, redCoin.oPosY - m.pos.y, redCoin.oPosZ - m.pos.z, 1).surface == nil
            local targetCoinSpeed = math.clamp((400*5 / dist), 0, 0.75) + ((visableCam and visableMario) and 0.25 or 0)
            coinSpeed = math.lerp(coinSpeed, targetCoinSpeed, 0.1)
        else
            coinSpeed = math.lerp(coinSpeed, 0, 0.1)
        end

        coinAnim = (coinAnim + coinSpeed*0.5) % #sRedCoinTextures
        djui_hud_set_color(255, 0, 0, 255*coinSpeed)
        djui_hud_render_texture(sRedCoinTextures[math.floor(coinAnim)], screenWidth*0.25 + 18, 15, 0.5, 0.5)

        -- Secret Radar
        local secret = obj_get_nearest_object_with_behavior_id(m.marioObj, id_bhvHiddenStarTrigger);
        if (secret) then
            local dist = math.sqrt((secret.oPosX - m.pos.x)^2 + (secret.oPosY - m.pos.y)^2 + (secret.oPosZ - m.pos.z)^2)
            local visableCam = collision_find_surface_on_ray(l.pos.x, l.pos.y, l.pos.z, secret.oPosX - l.pos.x, secret.oPosY - l.pos.y, secret.oPosZ - l.pos.z, 1).surface == nil
            local visableMario = collision_find_surface_on_ray(m.pos.x, m.pos.y, m.pos.z, secret.oPosX - m.pos.x, secret.oPosY - m.pos.y, secret.oPosZ - m.pos.z, 1).surface == nil
            local targetSecretSpeed = math.clamp((400*5 / dist), 0, 0.75) + ((visableCam and visableMario) and 0.25 or 0)
            secretSpeed = math.lerp(secretSpeed, math.clamp(targetSecretSpeed, 0, 0.75), 0.1)
        else
            secretSpeed = math.lerp(secretSpeed, 0, 0.1)
        end

        secretAnim = (secretAnim + secretSpeed*0.5) % #sSecretTextures
        djui_hud_set_color(255, 255, 255, 255*secretSpeed)
        djui_hud_render_texture(sSecretTextures[math.floor(secretAnim)], screenWidth*0.25, 15, 0.5, 0.5)
        ]]
    end

    -- Mouse
    if gGlobalSyncTable.mouseGrab == true then
        djui_hud_set_resolution(RESOLUTION_DJUI)
        local djuiWidth = djui_hud_get_screen_width()
        local djuiHeight = djui_hud_get_screen_height()
        djui_hud_set_resolution(RESOLUTION_N64)
        local newMouseX = djui_hud_get_mouse_x() * (djui_hud_get_screen_width()/djuiWidth)
        local newMouseY = djui_hud_get_mouse_y() * (djui_hud_get_screen_height()/djuiHeight)
        djui_hud_render_rect_interpolated(gMousePosX, gMousePosY, 16, 16, gMousePosX, gMousePosY, 16, 16)
        gMousePosX = newMouseX
        gMousePosY = newMouseY
    end
end

local function star_tracker()
    if not djui_hud_is_pause_menu_created() then return end
    
    djui_hud_set_resolution(RESOLUTION_N64)
    local sW = djui_hud_get_screen_width()

    djui_hud_set_font(FONT_NORMAL)
    djui_hud_set_color(255, 255, 255, 255)
    local _, hackData = get_romhack_data()
    local y = 10
    local renderQueue = {}
    for levelNum, levelData in pairs(hackData) do
        if type(levelNum) == "number" then
            local levelTotal = (levelData.starCount or 0)
            log_to_console(tostring(levelNum).."-"..tostring(levelTotal))
            if levelTotal > 0 then
                local courseNum = get_level_course_num(levelNum)
                local levelCollected = save_file_get_course_star_count(get_current_save_file_num() - 1, courseNum - 1)
                local name = get_level_name(courseNum, levelNum, 1)
                local color = {r = 255, g = 255, b = 255}
                if levelCollected == 0 and courseNum ~= 0 then
                    name = "???"
                    color.r = 127
                    color.g = 127
                    color.b = 127
                elseif levelCollected >= levelTotal then
                    color.b = 127
                end
                table.insert(renderQueue, {
                    course = courseNum,
                    text = name .. " - " .. tostring(levelCollected) .. "/" .. tostring(levelTotal),
                    color = color,
                })
            end
        end
    end
    table.sort(renderQueue, function(a, b)
        return a.course < b.course
    end)

    local secretGap = false
    for i = 0, #renderQueue do
        local data = renderQueue[i]
        if data then
            if data.course > 15 and not secretGap then
                y = y + 32*0.225
                secretGap = true
            end
            djui_hud_set_color(data.color.r, data.color.g, data.color.b, 255)
            djui_hud_print_text(data.text, sW - 120, y, 0.25, 0.225)
            if data.course <= 15 and data.course > 0 then
                local cW = djui_hud_measure_text(tostring(data.course))
                djui_hud_print_text(tostring(data.course), sW - 120 - cW*0.25 - 3, y, 0.25, 0.225)
            end
            y = y + 32*0.225
        end
    end

    y = y + 32*0.225
    djui_hud_set_color(255, 255, hud_get_value(HUD_DISPLAY_STARS) < hackData.starCount and 255 or 127, 255)
    djui_hud_print_text("Total - "..tostring(hud_get_value(HUD_DISPLAY_STARS)).."/"..hackData.starCount, sW - 120, y, 0.25, 0.225)
end

local coinSoundCombo = 0
local coinSoundComboEnd = 0
customCoinSound = false
---@param m MarioState
local function interact(m, o, int)
    if m.playerIndex ~= 0 then return end
    if o.oIntangibleTimer ~= 0 then return end
    if int == INTERACT_COIN then
        -- Make Coin Sound
        savedCoinCount = savedCoinCount + o.oDamageOrCoinValue
        if get_global_timer() > coinSoundComboEnd then
            coinSoundCombo = 0
        else
            coinSoundCombo = coinSoundCombo + 1
        end
        local freqScale = math.lerp(0.95, 1.5, math.clamp(coinSoundCombo/50, 0, 1))
        local l = gLakituState
        customCoinSound = true
        play_sound_with_freq_scale((l.pos.y > find_water_level(l.pos.x, l.pos.z) - 10) and SOUND_GENERAL_COIN or SOUND_GENERAL_COIN_WATER, gGlobalSoundSource, freqScale)
        coinSoundComboEnd = get_global_timer() + 90

        if mario_master_cap_active(m) then
            master_cap_add_coin(nil, o.oDamageOrCoinValue)
        else
            if m.capTimer > 0 then
                m.capTimer = m.capTimer + 25*o.oDamageOrCoinValue
            end
        end
        return
    end
end

jpRedCoinSounds = {}
for i = 1, 8 do
    jpRedCoinSounds[i] = audio_stream_load("sm64_jp_red_"..i..".ogg")
    audio_stream_set_volume_channel(jpRedCoinSounds[i], MOD_AUDIO_CHANNEL_SFX)
end
local function on_coin_sound(sound, pos)
    if configJPReds ~= 0 then
        for i = 0, 7 do
            if sound == SOUND_MENU_COLLECT_RED_COIN + ((7 - i) << 16) then
                audio_stream_play(jpRedCoinSounds[configJPReds == 1 and 1 or 8-i], true, 1)
                return NO_SOUND
            end
        end
    end
    if (sound == SOUND_GENERAL_COIN or sound == SOUND_GENERAL_COIN_WATER) and not customCoinSound then
        return NO_SOUND
    end
    customCoinSound = false
end

local function courtyard_secret()
    
    if CURR_ROMHACK ~= "sm64" then return end
    if gNetworkPlayers[0].currLevelNum == LEVEL_CASTLE_COURTYARD and gMarioStates[0].numStars >= 12 then
        if obj_get_first_with_behavior_id(id_bhvCourtyardCondition) == nil then
            spawn_sync_object(id_bhvCourtyardCondition, E_MODEL_NONE, 0, 425, -1735, function (o) end)
        end
    end
end

local queueGameOverPunish = false
local function level_init()
    if queueGameOverPunish then
        reward_user_coins(math.min(-savedCoinCount*0.1, -50))
        queueGameOverPunish = false
    end
    save_coin_count()
    if gNetworkPlayers[0].currCourseNum == 0 then
        gMarioStates[0].numCoins = 0
    end
    customCoinHudValue = -1
end

local function on_sync()
    if customCoinHudValue == -1 then
        customCoinHudValue = gMarioStates[0].numCoins
        prevNumCoinsToLifeCount = math.floor(customCoinHudValue/gBetterCoinValues.numCoinsToLife)*gBetterCoinValues.numCoinsToLife
    end
    courtyard_secret()
end

---@param m MarioState
local function mario_update(m)
    -- Allow Infinate Metal Jumping
    if m.action & ACT_FLAG_METAL_WATER ~= 0 and m.flags & MARIO_WING_CAP ~= 0 and m.controller.buttonPressed & A_BUTTON ~= 0 then
        m.marioObj.header.gfx.animInfo.animID = -1
        set_mario_action(m, m.heldObj == nil and ACT_METAL_WATER_JUMP or ACT_HOLD_METAL_WATER_JUMP, 0)
    end

    -- Remove star dance dialog
    if m.action == ACT_STAR_DANCE_WATER or m.action == ACT_STAR_DANCE_NO_EXIT then
        if m.actionState == 0 and m.actionTimer > 70 then 
           m.actionState = 2 
        end
    end
end

local function on_exit()
    save_coin_count()
    local profit = savedCoinCount - savedCoinCountStart
    log_to_console("Better Coins: Saved Coin Count, "..(profit >= 0 and "Profited " or "Lost ") .. math.abs(profit) .. " Coin"..(math.abs(profit) ~= 1 and "s" or "").." this Session.")
end

local function on_death()
    -- Punish
    if gMarioStates[0].numLives <= 0 then
        queueGameOverPunish = true
    end
end

hook_event(HOOK_ON_HUD_RENDER_BEHIND, coin_counter)
hook_event(HOOK_ON_HUD_RENDER, star_tracker)
hook_event(HOOK_ON_INTERACT, interact)
hook_event(HOOK_ON_PLAY_SOUND, on_coin_sound)
hook_event(HOOK_ON_LEVEL_INIT, level_init)
hook_event(HOOK_ON_SYNC_VALID, on_sync)
hook_event(HOOK_MARIO_UPDATE, mario_update)
hook_event(HOOK_ON_EXIT, on_exit)
hook_event(HOOK_ON_DEATH, on_death)

local resetConfirm = false
local function chat_command(msg)
    local moderator = network_is_server() or network_is_moderator()
    msg = string.lower(msg)
    local msgSplit = string_split(msg)

    if msgSplit[1] == "reset" then
        if resetConfirm then
            local storage = modfs_storage_load_all()
            for key, _ in pairs(storage) do
                if not string.find(key, "saveFile") then
                    modfs_storage_remove(key)
                end
            end
            savedCoinCount = 0
            djui_chat_message_create("Better Coins User Data Reset")
        else
            djui_chat_message_create("Are you sure you want to reset Better Coins' Save Data?\nThis will remove all user data (independant of save file data), type command again if you're sure.")
        end
        resetConfirm = not resetConfirm
        return true
    else
        resetConfirm = false
    end

    if msgSplit[1] == "master-cap" then
        if moderator then
            if gGlobalSyncTable.allowMasterCapApi ~= nil then
                djui_chat_message_create("This option is being forced by the API.")
            else
                gGlobalSyncTable.allowMasterCap = not gGlobalSyncTable.allowMasterCap
                djui_chat_message_create("Master Cap has been turned ".. (gGlobalSyncTable.allowMasterCap and "On" or "Off")..".")
            end
        else
            djui_chat_message_create("This command is host only.")
        end
        return true
    end

    if msgSplit[1] == "redeem" then
        local codeHash = hash(msgSplit[2])
        if redeems[codeHash] then
            if not modfs_storage_load_bool("redeem"..codeHash, false) then
                redeems[codeHash](msgSplit[2])
                modfs_storage_save_bool("redeem"..codeHash, true)
            else
                djui_chat_message_create("Code already Redeemed")
            end
        else
            djui_chat_message_create("Invalid Code")
        end
        print(msgSplit[2].." - "..codeHash)
        return true
    end

    local askedForHelp = false
    if msgSplit[1] == "?" or msgSplit[1] == "help" then
        askedForHelp = true
    end

    if not askedForHelp then
        djui_chat_message_create("Invalid Command (/better-coins help)")
    end

    return true
end

hook_chat_command("better-coins", "- Toggle options for Better Coins\nUse \\#00ff00\\/better-coins help\\#ffffff\\ for command info!", chat_command)
