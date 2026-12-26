

--- @param m MarioState
--- @param o Object
--- @return boolean
local function obj_can_interact_with_mario(m, o, strict)
    if not gNetworkPlayers[m.playerIndex].connected then return false end
    if not o or o.activeFlags == ACTIVE_FLAG_DEACTIVATED then return true end
    if strict then
        if o.oIntangibleTimer ~= 0 then return false end
        if m.action & ACT_FLAG_INTANGIBLE ~= 0 then return false end
    end
    if m.health < 0x100 then return false end
    if not m.visibleToObjects then return false end
    if master_cap_box_active() and get_level_timer() < 150 then return false end
    return true
end

--- @param o Object
local function bhv_coin_carry_init(o)
    o.oFlags = o.oFlags | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_COMPUTE_DIST_TO_MARIO
    o.oBobombFuseTimer = 90
    o.oFaceAngleYaw = 0
    network_init_object(o, true, {
        "usingObj",
        "parentObj",
        "globalPlayerIndex",
        "oForwardVel",
        "oPosX",
        "oPosY",
        "oPosZ",
    })
end

local carrierMax = 30

--- @param o Object
local function bhv_coin_carry_loop(o)
    -- parent is target
    -- using is held
    if not o.usingObj or o.usingObj.oIsCarried == 0 then
        obj_mark_for_deletion(o)
        return
    end

    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]
    if not o.parentObj then
        o.usingObj.oIsCarried = 0
    else
        if (obj_has_behavior_id(o.parentObj, id_bhvMario) == 0 and (obj_is_hidden(o.parentObj) ~= 0) or o.parentObj.activeFlags == ACTIVE_FLAG_DEACTIVATED) then
            o.parentObj = m.marioObj
        end
        if (m and not obj_can_interact_with_mario(m, o.usingObj)) then
            o.usingObj.oIsCarried = 0
        end
    end

    cur_obj_hide()
    if o.globalPlayerIndex == MAX_PLAYERS then return end
    if o.usingObj.activeFlags == ACTIVE_FLAG_DEACTIVATED then
        network_send_object(o.usingObj, true)
        obj_mark_for_deletion(o)
        return
    end
    
    if is_player_active(m) == 0 and o.usingObj.oSyncID ~= 0 then 
        m = nearest_mario_state_to_object(o)
        o.globalPlayerIndex = network_global_index_from_local(m.playerIndex)
        o.oForwardVel = 0
    end


    local velLerp = math.clamp(o.oForwardVel/carrierMax, 0, 1)
    local targetPos = {
        x = o.parentObj.oPosX + o.parentObj.oVelX*2,
        y = o.parentObj.oPosY + o.parentObj.hitboxHeight*0.5,
        z = o.parentObj.oPosZ + o.parentObj.oVelZ*2,
    }
    if o.parentObj.oPosY > find_floor(o.parentObj.oPosX, o.parentObj.oPosY + 10, o.parentObj.oPosZ) + 10 then
        targetPos.y = targetPos.y + o.parentObj.oVelY*2
    end

    -- Make objs circle mario when uninteractable
    if not obj_can_interact_with_mario(m, o.usingObj, true) then
        local total, curr = count_carrier_objects(o.parentObj, o.usingObj)
        o.oFaceAngleYaw = lerp_s16(o.oFaceAngleYaw, 0x10000*((curr - 1)/math.max(total, 1)) + get_global_timer()*0x200, 0.08)
        local ray = collision_find_surface_on_ray(targetPos.x, targetPos.y, targetPos.z, sins(o.oFaceAngleYaw)*(250 + o.usingObj.hitboxRadius), 0, coss(o.oFaceAngleYaw)*(250 + o.usingObj.hitboxRadius), 128)
        targetPos.x = ray.hitPos.x - sins(o.oFaceAngleYaw)*(o.usingObj.hitboxRadius)
        targetPos.z = ray.hitPos.z - coss(o.oFaceAngleYaw)*(o.usingObj.hitboxRadius)
        o.oForwardVel = math.min(o.oForwardVel, carrierMax)
        o.usingObj.oTimer = o.usingObj.oTimer - 1
        o.oAction = 1
        velLerp = math.min(velLerp, 0.99)
    else
        if o.oAction == 1 then
            velLerp = 0
            o.oForwardVel = 0
            o.oAction = 0
        end
    end

    o.oPosX = math.lerp(o.oPosX + o.usingObj.oVelX, targetPos.x, velLerp)
    o.oPosY = math.lerp(o.oPosY + o.usingObj.oVelY, targetPos.y, velLerp)
    o.oPosZ = math.lerp(o.oPosZ + o.usingObj.oVelZ, targetPos.z, velLerp)

    -- Remove duplicate coins being stuck on other players
    if m.playerIndex ~= 0 and obj_check_hitbox_overlap(o.usingObj, o.parentObj) then
        if interact_coin(m, INTERACT_COIN, o.usingObj) == 0 then
            obj_mark_for_deletion(o.usingObj)
        end
    end

    o.oForwardVel = math.min(o.oForwardVel + 1, carrierMax)

    -- Update Parent Obj
    o.usingObj.oPosX = o.oPosX
    o.usingObj.oPosY = o.oPosY
    o.usingObj.oPosZ = o.oPosZ
    --o.parentObj.oHomeX = o.oPosX
    --o.parentObj.oHomeY = o.oPosY
    --o.parentObj.oHomeZ = o.oPosZ
    o.usingObj.oVelX = approach_f32(o.oVelX, 0, 1, 1)
    o.usingObj.oVelY = approach_f32(o.oVelY, -o.parentObj.oGravity, 1, 1)
    o.usingObj.oVelZ = approach_f32(o.oVelZ, 0, 1, 1)
end

local id_bhvCoinCarry = hook_behavior(nil, OBJ_LIST_LEVEL, true, bhv_coin_carry_init, bhv_coin_carry_loop, "bhvCoinCarry")

--- @param o1 Object Object to carry (Such as Coin)
--- @param o2 Object Object to carry to (Such as Mario)
function obj_carry_to_obj(o1, o2)
    if not o1 or not o2 then return end
    if o1.oIsCarried ~= 0 then return end
    local m = gMarioStates[network_local_index_from_global(o2.globalPlayerIndex)]
    if m and not obj_can_interact_with_mario(m, o1) then return end
    local spawn_func = o1.oSyncID ~= 0 and spawn_sync_object or spawn_non_sync_object
    o1.oIsCarried = 1
    --- @param oCarry Object
    return spawn_func(id_bhvCoinCarry, E_MODEL_NONE, o1.oPosX, o1.oPosY, o1.oPosZ, function(oCarry)
        oCarry.globalPlayerIndex = o2.globalPlayerIndex
        oCarry.parentObj = o2
        oCarry.usingObj = o1
    end)
end

function stop_object_carry(o)
    if o.oIsCarried == 0 then return end
    o.oIsCarried = 0
end

function is_object_being_carried(o)
    return o.oIsCarried ~= 0
end

--- @param o Object Object that's carrying (Such as Mario)
--- @param oTarget Object? Object that's being carried
-- Counts how many objects an object is carrying, and which ca 
function count_carrier_objects(o, oTarget)
    local totalCount = 0
    local objCount = 0
    local oCarry = obj_get_first_with_behavior_id(id_bhvCoinCarry)
    while oCarry ~= nil do
        if oCarry.parentObj == o
        and oCarry.oAction == 1 then
            totalCount = totalCount + 1
            if oTarget == oCarry.usingObj then
                objCount = totalCount
            end
        end

        oCarry = obj_get_next_with_same_behavior_id(oCarry)
    end
    return totalCount, objCount
end

--- @param o Object
local function coin_spawner_init(o)
    network_init_object(o, false, {
        "oCustomCoins",
        "oAction",
    })
end



--- @param o Object
local function coin_spawner_loop(o)
    if o.oCustomCoins > 0 then
        local m = nearest_mario_state_to_object(o)
        local isNearest = (m and m.playerIndex == 0)
        if o.oCustomCoins >= 5 and o.oAction == 0 and (random_float() > 0.25 or o.oCustomCoins == 5) then
            o.oNumLootCoins = 5
            cur_obj_spawn_loot_blue_coin();
            o.oCustomCoins = o.oCustomCoins - 5
            network_send_object(o, true)
        else
            o.oNumLootCoins = 1
            obj_spawn_yellow_coins(o, 1);
            o.oCustomCoins = o.oCustomCoins - 1
            network_send_object(o, true)
        end
    else
        obj_mark_for_deletion(o)
        network_send_object(o, true)
    end
end

local id_bhvCoinSpawner = hook_behavior(nil, OBJ_LIST_SPAWNER, true, coin_spawner_init, coin_spawner_loop, "bhvCoinSpawner")

---@param o Object?
---@param coins integer
---@param forceYellow boolean?
---@param rX integer?
---@param rY integer?
---@param rZ integer?
---@return Object?
function spawn_coin_spawner(o, coins, forceYellow, rX, rY, rZ)
    if not coins or coins < 1 then return end
    rX = rX or 0
    rY = rY or 0
    rZ = rZ or 0
    if o then
        if o.oSyncID ~= 0 then
            if not sync_object_is_owned_locally(o.oSyncID) then return end
        else
            local m = nearest_mario_state_to_object(o)
            if not m or m.playerIndex ~= 0 then return end
        end
        rX = rX + o.oPosX
        rY = rY + o.oPosY
        rZ = rZ + o.oPosZ
    else
        local m = nearest_mario_state_to_pos(rX, rY, rZ)
        if not m or m.playerIndex ~= 0 then return end
    end
    --- @param oCoins Object
    return spawn_sync_object(id_bhvCoinSpawner, E_MODEL_NONE, rX, rY, rZ, function(oCoins)
        oCoins.oCustomCoins = coins
        oCoins.oAction = forceYellow and 1 or 0
    end)
end

local sCourtyardSecretSolved = false

--- @param o Object
local function courtyard_condition_init(o)
    o.oBehParams = 1
    o.oBehParams2ndByte = 1
    o.oAction = 0
end

--- @param o Object
local function courtyard_condition_loop(o)
    if sCourtyardSecretSolved then
        obj_mark_for_deletion(o)
        return
    end
    if o.oAction == 0 then
        local oBoo = obj_get_first_with_behavior_id(id_bhvGhostHuntBoo)
        local booCount = 0
        while oBoo ~= nil do
            booCount = booCount + 1
            oBoo = obj_get_next_with_same_behavior_id(oBoo)
        end

        if booCount < o.oBehParams and o.oTimer > 30 then
            o.oBehParams = o.oBehParams - 1
            if o.oBehParams > 0 then
                spawn_orange_number(o.oBehParams, 0, 10, 0)
                play_sound_with_freq_scale(SOUND_MENU_COLLECT_SECRET, gGlobalSoundSource, 1 + (o.oBehParams2ndByte - o.oBehParams)/o.oBehParams2ndByte*0.5)
            else
                o.oAction = o.oAction + 1
            end
            o.oTimer = 0
        end

        o.oBehParams = math.max(booCount, o.oBehParams)
    elseif o.oAction == 1 then
        play_puzzle_jingle()
        o.oAction = o.oAction + 1     
    else
        if o.oTimer > 60 then
            spawn_coin_spawner(o, 241 - gMarioStates[0].numCoins)
            sCourtyardSecretSolved = true
        end
    end
    o.oBehParams2ndByte = math.max(o.oBehParams2ndByte, o.oBehParams)
end

id_bhvCourtyardCondition = hook_behavior(nil, OBJ_LIST_SPAWNER, true, courtyard_condition_init, courtyard_condition_loop, "bhvCourtyardCondition")

-- Master Cap Objects

function bhv_master_cap_bubble_player_loop(o)
    --if (o.globalPlayerIndex >= MAX_PLAYERS) then return end
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.oOpacity = 150
    local m = gMarioStates[o.heldByPlayerIndex];
    if (not m) then return end
    smlua_anim_util_set_animation(o, ANIM_MASTER_CAP_BOX_IDLE)

    -- set position
    o.oPosX = m.pos.x + m.vel.x;
    o.oPosY = m.pos.y + m.vel.y - 35;
    o.oPosZ = m.pos.z + m.vel.z;

    -- slowly rotate the bubble
    o.oFaceAnglePitch = m.marioObj.oFaceAnglePitch;
    o.oFaceAngleYaw = m.marioObj.oFaceAngleYaw;
    o.oFaceAngleRoll = m.marioObj.oFaceAngleRoll;
    --[[
    o.oFaceAnglePitch = o.oFaceAnglePitch + 300;
    o.oFaceAngleYaw = o.oFaceAngleYaw + 230;
    o.oFaceAngleRoll = o.oFaceAngleRoll + 170;
    ]]

    -- scale the bubble
    cur_obj_scale(3)
    --[[
    local scale = sins(get_global_timer() * 800) * 0.1 + 1.4;
    o.header.gfx.scale.x = scale;
    o.header.gfx.scale.y = sins(get_global_timer() * 1500) * 0.2 + scale;
    o.header.gfx.scale.z = scale;
    ]]

    -- check if the bubble popped
    if (m.action ~= ACT_MASTER_CAP_BUBBLED or is_player_in_local_area(m) == 0) then
        spawn_mist_particles();
        create_sound_spawner(SOUND_OBJ_DIVING_IN_WATER);
        m.bubbleObj = nil;
        obj_mark_for_deletion(o);
    end
end

id_bhvMasterCapBubblePlayer = hook_behavior(nil, OBJ_LIST_SPAWNER, true, nil, bhv_master_cap_bubble_player_loop, "bhvMasterCapBubblePlayer")

E_MODEL_SCARECROW = smlua_model_util_get_id("mc_scarecrow_geo")
E_MODEL_SCARECROW_HEAD = smlua_model_util_get_id("mc_scarecrow_decap_head_geo")

function bhv_scarecrow_head_switch(node, matStackIndex)
    local asSwitchNode = cast_graph_node(node)
    local o = geo_get_current_object()
    local toNode = 0

    toNode = o.oHealth > 0 and 0 or 1

    asSwitchNode.selectedCase = toNode
end

---@param o Object
local function bhv_scarecrow_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.oHealth = 1
    o.oGravity = 5
    o.oBuoyancy = 0
    o.oHomeX = o.oPosX
    o.oHomeY = o.oPosY
    o.oHomeZ = o.oPosZ
    o.oScarecrowLastY = o.oPosY
    o.oFaceAnglePitch = 0
    o.oFaceAngleRoll = 0

    o.header.gfx.animInfo.animFrame = 0
    o.header.gfx.animInfo.animTimer = 0

    local objHitbox = get_temp_object_hitbox()
    objHitbox.hurtboxRadius = 80
    objHitbox.hurtboxHeight = 200
    objHitbox.radius = 80
    objHitbox.height = 200
    objHitbox.health = 1
    obj_set_hitbox(o, objHitbox)
    play_sound_with_freq_scale(SOUND_MENU_EXIT_PIPE, o.header.gfx.cameraToObject, 1.5)
    cur_obj_disable_rendering()

    network_init_object(o, true, {
        "oMoveAngleYaw",
        "oHealth",
        "oPosX",
        "oPosY",
        "oPosZ",
        "oVelX",
        "oVelY",
        "oVelZ",
    })
end

---@param o Object
local function bhv_scarecrow_loop(o)
    local startAction = o.oAction
    local startForwardVel = o.oForwardVel
    local startYVel = o.oVelY
    local step = object_step_without_floor_orient()
    o.oFloorHeight, o.oFloor = find_floor(o.oPosX + o.oVelX, o.oPosY, o.oPosZ + o.oVelZ)

    -- Remove effects of being underwater
    local isInWater = step & OBJ_COL_FLAG_UNDERWATER ~= 0
    if isInWater then
        o.oForwardVel = startForwardVel
        o.oVelY = startYVel - o.oGravity*0.8
    end

    local m = nearest_mario_state_to_object(o)
    local dist = not m and 0x8000 or math.sqrt((o.oPosX - m.pos.x)^2 + (o.oPosY - m.pos.y)^2 + (o.oPosZ - m.pos.z)^2)

    if o.oAction ~= 3 and o.oPosY < o.oFloorHeight + 10 then
        obj_check_floor_death(step, o.oFloor)
    end

    local deathPlaneKill = (o.oAction == OBJ_ACT_DEATH_PLANE_DEATH or o.oAction == OBJ_ACT_LAVA_DEATH or not o.oFloor)
    if o.oHealth > 0 and (m and (obj_check_hitbox_overlap(o, m.marioObj) and (determine_interaction(m, o) ~= 0 or isInWater)) or deathPlaneKill) then
        o.oHealth = 0
        if deathPlaneKill then
            o.oAction = 3
        end
        play_sound(SOUND_ACTION_UNSTUCK_FROM_GROUND, o.header.gfx.cameraToObject)
        --spawn_coin_spawner(o, 25, false, 0, 200, 0)
        if sync_object_is_owned_locally(o.oSyncID) then
            ---@param oHead Object 
            spawn_sync_object(id_bhvMasterCapScarecrowHead, E_MODEL_SCARECROW_HEAD, o.oPosX, o.oPosY + 100, o.oPosZ, function (oHead)
                local floorDifVel = math.max(0, math.sqrt(2 * 4 * (o.oScarecrowLastY - o.oPosY)) - 50)
                oHead.oMoveAngleYaw = (deathPlaneKill and o.oMoveAngleYaw + 0x8000 or lerp_s16(o.oMoveAngleYaw, atan2s(m.vel.z, m.vel.x), 0.5))
                oHead.oFaceAngleYaw = oHead.oMoveAngleYaw + 0x8000
                oHead.oVelY = floorDifVel + (deathPlaneKill and 0 or math.max(m.vel.y, 0))
                oHead.oForwardVel = 30 + (deathPlaneKill and -1 or m.forwardVel)
            end)
            network_send_object(o, true)
        end
    end

    if o.oAction == 0 then -- Spawn Animation
        cur_obj_enable_rendering()
        smlua_anim_util_set_animation(o, ANIM_SCARECROW_SPAWN)
        o.oFaceAngleYaw = atan2s(o.oPosZ - m.pos.z, o.oPosX - m.pos.x) + 0x8000
        if cur_obj_check_if_at_animation_end() ~= 0 then
            o.oAction = 1
        end
    elseif o.oAction == 1 then -- Idle action
        smlua_anim_util_set_animation(o, ANIM_SCARECROW_IDLE)
        if dist < 2000 then
            o.oAction = 2
        end
    elseif o.oAction == 2 then -- Bounce Away from Mario
        if not m then
            o.oAction = 1
            return
        end
        if o.oHealth > 0 then
            o.oFaceAngleYaw = atan2s(o.oPosZ - m.pos.z, o.oPosX - m.pos.x) + 0x8000
        end
        o.oForwardVel = isInWater and 15 or 35
        if step & (OBJ_COL_FLAG_GROUNDED | OBJ_COL_FLAG_HIT_WALL) ~= 0 and o.oHealth > 0 then
            local isOnFloor = step & OBJ_COL_FLAG_GROUNDED ~= 0
            o.header.gfx.animInfo.animFrame = 0
            o.header.gfx.animInfo.animTimer = 0
            smlua_anim_util_set_animation(o, ANIM_SCARECROW_BOUNCE)
            local bounceRng = random_float() > 0.5
            local baitRng = isOnFloor and dist < 500 and m.forwardVel > 30 and random_float() < 0.2
            if not baitRng then
                o.oVelY = (isOnFloor and random_float() < 0.2) and 35 or 55
                play_sound(bounceRng and SOUND_GENERAL_BOING1 or SOUND_GENERAL_BOING2, o.header.gfx.cameraToObject)
                if isOnFloor then
                    o.oMoveAngleYaw = math.round(atan2s(o.oPosZ - m.pos.z, o.oPosX - m.pos.x)/0x4000)*0x4000 + 0x2000*(bounceRng and 1 or -1)
                    for i = 0, 7 do
                        local targetAngle = o.oMoveAngleYaw + 0x2000*i*(bounceRng and 1 or -1)
                        local angleValid = nil
                        local emulate = {
                            oPosX = o.oPosX,
                            oPosY = o.oPosY,
                            oPosZ = o.oPosZ,
                            oMoveAngle = targetAngle,
                            oVelX = o.oForwardVel*sins(targetAngle),
                            oVelY = o.oVelY,
                            oVelZ = o.oForwardVel*coss(targetAngle),
                            frame = 0
                        }
                        repeat
                            local floorRay = collision_find_surface_on_ray(emulate.oPosX, emulate.oPosY + 100, emulate.oPosZ, 0, -0x8000, 0)
                            local floorHeight, floor = floorRay.hitPos.y, floorRay.surface
                            local velAngle = atan2s(emulate.oVelZ, emulate.oVelX)
                            local velHitboxX = sins(velAngle)*o.hitboxRadius
                            local velHitboxZ = coss(velAngle)*o.hitboxRadius
                            local wall = nil
                            for i = 0, 2 do
                                if not wall or not wall.surface then
                                    wall = collision_find_surface_on_ray(emulate.oPosX, emulate.oPosY + o.hitboxHeight*(i/2), emulate.oPosZ, velHitboxX, 0, velHitboxZ, 128)
                                end
                            end
                            if wall.surface and wall.surface.normal.y == 0 then
                                local nX = wall.surface.normal.x
                                local nZ = wall.surface.normal.z
                                
                                local objYawX = (nZ * nZ - nX * nX) * emulate.oVelX / (nX * nX + nZ * nZ)
                                        - 2 * emulate.oVelZ * (nX * nZ) / (nX * nX + nZ * nZ);

                                local objYawZ = (nX * nX - nZ * nZ) * emulate.oVelZ / (nX * nX + nZ * nZ)
                                        - 2 * emulate.oVelX * (nX * nZ) / (nX * nX + nZ * nZ);
                                emulate.oMoveAngle = atan2s(objYawZ, objYawX);
                                emulate.oVelX = o.oForwardVel*sins(emulate.oMoveAngle)
                                emulate.oVelY = 50
                                emulate.oVelZ = o.oForwardVel*coss(emulate.oMoveAngle)
                            elseif not floor then
                                angleValid = false
                                break
                            end

                            if emulate.oVelY < 0 and emulate.oPosY > floorHeight - math.abs(emulate.oVelY) and emulate.oPosY < floorHeight + math.abs(emulate.oVelY) then
                                if floor.normal.y > 0.825 and not evilFloorTypes[floor.type] and (isInWater or emulate.oPosY > find_water_level(emulate.oPosX, emulate.oPosZ)) then
                                    angleValid = true
                                    break
                                end
                            end
                            --spawn_non_sync_object(id_bhvSparkle, E_MODEL_METALLIC_BALL, emulate.oPosX, emulate.oPosY, emulate.oPosZ, function (o) end)

                            emulate.oPosX = emulate.oPosX + emulate.oVelX
                            emulate.oPosY = emulate.oPosY + emulate.oVelY
                            emulate.oPosZ = emulate.oPosZ + emulate.oVelZ
                            emulate.oVelY = math.clamp(emulate.oVelY - o.oGravity, -75, 75)
                            emulate.frame = emulate.frame + 1
                            if emulate.frame > 5000 then
                                angleValid = false
                            end
                        until angleValid ~= nil

                        if angleValid then
                            o.oMoveAngleYaw = targetAngle
                            break
                        end
                    end
                end
            else
                o.oVelY = 80
                play_sound_with_freq_scale(SOUND_GENERAL_BOING1, o.header.gfx.cameraToObject, 0.8)
                o.oMoveAngleYaw = lerp_s16(atan2s(o.oPosZ - m.pos.z, o.oPosX - m.pos.x), m.faceAngle.y, 0.5) + 0x8000
            end
            if sync_object_is_owned_locally(o.oSyncID) then
                network_send_object(o, true)
            end
        end

        if dist > 4000 then
            o.oAction = 1
        end
    elseif o.oAction == 3 then -- Fall over when hit
        smlua_anim_util_set_animation(o, ANIM_SCARECROW_FALL_BACKWARDS)
        if cur_obj_check_if_at_animation_end() == 0 then
            o.oTimer = 0
        end
        if o.oTimer > 15 then
            obj_mark_for_deletion(o)
            spawn_mist_particles()
        end
    end

    if step & OBJ_COL_FLAG_GROUNDED ~= 0 then
        if o.oHealth == 0 then
            o.oAction = 3
            return
        elseif not m then
            o.oAction = 1
        else
            o.oScarecrowLastY = o.oPosY + 300
        end
    end

    if startAction ~= o.oAction then
        o.header.gfx.animInfo.animFrame = 0
        o.header.gfx.animInfo.animTimer = 0
        obj_anim_skip_interpolation(o)
    end
end

id_bhvMasterCapScarecrow = hook_behavior(nil, OBJ_LIST_DEFAULT, true, bhv_scarecrow_init, bhv_scarecrow_loop, "bhvMasterCapScarecrow")

---@param o Object
local function bhv_scarecrow_head_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.oGravity = 4
    o.oVelY = o.oVelY + 60
    network_init_object(o, true, {
        "oMoveAngleYaw",
    })
end

---@param o Object
local function bhv_scarecrow_head_loop(o)
    -- Jank workaround to uncapping Y Vel
    local prevVelY = o.oVelY
    o.oVelY = 0
    local step = object_step_without_floor_orient()
    o.oVelY = prevVelY - o.oGravity
    o.oPosY = o.oPosY + o.oVelY

    o.oFaceAnglePitch = o.oFaceAnglePitch + 0x800
    if o.oVelY < -40 or step & OBJ_COL_FLAG_GROUNDED ~= 0 then
        play_sound(SOUND_GENERAL_DONUT_PLATFORM_EXPLOSION, o.header.gfx.cameraToObject)
        spawn_coin_spawner(o, 25, true)
        spawn_mist_particles()
        obj_mark_for_deletion(o)
    end
end

id_bhvMasterCapScarecrowHead = hook_behavior(nil, OBJ_LIST_DEFAULT, true, bhv_scarecrow_head_init, bhv_scarecrow_head_loop, "bhvMasterCapScarecrowHead")

---@param o Object
local function bhv_master_cap_box_init(o)
    o.oFlags = o.oFlags | OBJ_FLAG_SET_FACE_YAW_TO_MOVE_YAW | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.collisionData = gGlobalObjectCollisionData.exclamation_box_outline_seg8_collision_08025F78
    o.oCollisionDistance = 450

    cur_obj_set_home_once()

    o.oPosY = o.oHomeY + 0x8000
    o.oSubAction = 0

    o.areaTimerType = AREA_TIMER_TYPE_MAXIMUM
    o.areaTimer = 0
    o.areaTimerDuration = 300

    smlua_anim_util_set_animation(o, ANIM_MASTER_CAP_BOX_IDLE)

    network_init_object(o, true, {
        "oExclamationBoxForce",
        "areaTimer",
        "oAction",
        "oSubAction",
    })
end

---@param o Object
local function bhv_master_cap_box_loop(o)
    local spawnData = master_cap_get_spawn("masterCap")
    local boxScale = 3
    if spawnData and spawnData.scale then
        boxScale = boxScale * spawnData.scale
    end
    cur_obj_scale(boxScale)
    local masterCapHitbox = get_temp_object_hitbox()
    masterCapHitbox.interactType = INTERACT_BREAKABLE
    masterCapHitbox.downOffset = 0
    masterCapHitbox.damageOrCoinValue = 0
    masterCapHitbox.health = 1
    masterCapHitbox.numLootCoins = 0
    masterCapHitbox.radius = 30
    masterCapHitbox.height = 30
    masterCapHitbox.hurtboxRadius = 30
    masterCapHitbox.hurtboxHeight = 30
    obj_set_hitbox(o, masterCapHitbox)
    local nearestM = nearest_mario_state_to_object(o)

    local levelIndex, levelData = master_cap_get_level()
    if not master_cap_allowed(true) or levelData.runState ~= 0 then
        obj_mark_for_deletion(o)
        return
    end

    if o.oAction == 0 then
        o.oExclamationBoxForce = 0
        o.oAction = 1
    elseif o.oAction == 1 then
        if (o.oTimer == 0) then
            cur_obj_unhide()
            cur_obj_become_tangible()
            o.oInteractStatus = 0
            --o.oPosY = o.oHomeY
            o.oGraphYOffset = 0.0
        end

        o.oPosY = math.lerp(o.oPosY, o.oHomeY + math.sin(o.areaTimer/10)*30, 0.1)
        if hud_get_value(HUD_DISPLAY_COINS) > 0 then
            o.oHomeY = o.oHomeY + o.oVelY
            o.oVelY = math.clamp(o.oVelY + 1, 0, 50)
            o.oSubAction = 1
            o.header.gfx.animInfo.animAccel = 0x10000 + 0x600*o.oVelY
        end

        local isNearest = (nearestM ~= nil and nearestM == gMarioStates[0])
        if (o.oExclamationBoxForce ~= 0 or isNearest) then
            local neicheActs = nearestM.action & ACT_FLAG_SWIMMING_OR_FLYING ~= 0 and dist_between_objects(nearestM.marioObj, o) < o.hitboxRadius*2
            if (o.oExclamationBoxForce ~= 0 or (isNearest and (cur_obj_was_attacked_or_ground_pounded() ~= 0 or neicheActs))) then
                if (o.oExclamationBoxForce == 0) then
                    o.oExclamationBoxForce = 1
                    network_send_object(o, true)
                    o.oExclamationBoxForce = 0
                end
                o.oExclamationBoxUnkFC = 0x4000
                o.oVelY = 30.0
                o.oGravity = -8.0
                o.oFloorHeight = o.oPosY
                o.oAction = 2
                spawn_mist_particles()
                play_sound(SOUND_OBJ_KING_BOBOMB_JUMP, o.header.gfx.cameraToObject)
                queue_rumble_data_object(o, 5, 80)
                cur_obj_become_intangible()
                network_send_object(o, true)
            end
        end
        if nearestM.action & ACT_FLAG_SWIMMING_OR_FLYING == 0 then
            load_object_collision_model()
        end

        if cur_obj_check_if_at_animation_end() ~= 0 then
            play_sound(SOUND_OBJ_BOWSER_SPINNING, o.header.gfx.cameraToObject)
        end
    elseif o.oAction == 2 then
        cur_obj_move_using_fvel_and_gravity()
        if o.oPosY <= o.oHomeY then
            o.oPosY = o.oHomeY
            if o.oVelY < -4.0 then
                o.oVelY = -o.oVelY * 0.35
            else
                o.oVelY = 0.0
                o.oGravity = 0.0
            end
        end

        local t = o.oTimer

        o.oExclamationBoxUnkFC = o.oExclamationBoxUnkFC + 0x1800
        local sin = sins(o.oExclamationBoxUnkFC)
        local cos = coss(o.oExclamationBoxUnkFC)

        local impact = math.max(0, 1 - t / 10)
        local squash = 1.0 - 0.6 * impact * math.abs(sin)
        local stretch = 1.0 + 0.8 * impact * math.abs(sin)

        local increase = 1.0
        if t < 5 then
            increase = 1.0 + 0.35 * (1 - t / 5)
        elseif t < 10 then
            increase = 1.0 + 0.15 * ((t - 5) / 5)
        end

        local bounce = sin * (14.0 * boxScale) * (0.8 ^ (t / 6))
        o.oGraphYOffset = bounce

        o.oFaceAngleYaw = o.oFaceAngleYaw + 0x900
        o.oFaceAngleRoll = sin * 0x1200 * impact
        o.oFaceAnglePitch = cos * 0x800 * impact

        local scale = boxScale * increase
        o.header.gfx.scale.x = stretch * scale
        o.header.gfx.scale.y = squash * scale
        o.header.gfx.scale.z = stretch * scale

        if t >= 14 then
            o.oAction = 3
        end
    elseif o.oAction == 3 then
        if sync_object_is_owned_locally(o.oSyncID) ~= 0 then
            master_cap_start_course()
        end
        play_character_sound(gMarioStates[0], CHAR_SOUND_HERE_WE_GO)
        spawn_mist_particles_variable(0, 0, 46.0)
        spawn_triangle_break_particles(20, 139, 0.3, o.oAnimState)
        create_sound_spawner(SOUND_GENERAL_BREAK_BOX)
        cur_obj_hide()
        o.oAction = 4
        o.oSubAction = 2
        network_send_object(o, true)
    end
end

id_bhvMasterCapBox = hook_behavior(id_bhvMasterCapBox, OBJ_LIST_SURFACE, true, bhv_master_cap_box_init, bhv_master_cap_box_loop, "bhvMasterCapBox")

local masterCapScale = 1.5
---@param o Object
local function bhv_master_cap_switch_init(o)
    o.oFlags = o.oFlags | (OBJ_FLAG_SET_FACE_YAW_TO_MOVE_YAW | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE)
    o.collisionData = gGlobalObjectCollisionData.capswitch_collision_050033D0
    o.oHealth = 4
    o.oDamageOrCoinValue = 0

    spawn_non_sync_object(id_bhvCapSwitchBase, E_MODEL_CAP_SWITCH_BASE, o.oPosX, o.oPosY - 71*masterCapScale, o.oPosZ, function(oBase)
        oBase.oFaceAngleYaw = o.oFaceAngleYaw
        oBase.oMoveAngleYaw = o.oMoveAngleYaw
        obj_scale(oBase, masterCapScale)
    end)

    network_init_object(o, false, {
        "oHealth",
        "oAction",
        "oDamageOrCoinValue",
    })
    obj_set_model_extended(o, E_MODEL_CAP_SWITCH)
end

local capSwitchForcePress = false
---@param o Object
local function bhv_master_cap_switch_loop(o)
    local m = nearest_mario_state_to_object(o)
    if o.oAction == 0 then
        o.oAnimState = o.oBehParams2ndByte;
        cur_obj_scale(masterCapScale)
        o.oPosY = o.oPosY + 71*masterCapScale
        --spawn_object_relative_with_scale(0, 0, -71, 0, 0.5f, o, MODEL_CAP_SWITCH_BASE, bhvCapSwitchBase);
        if gGlobalSyncTable.unlockedMasterCap then
            o.header.gfx.scale.y = masterCapScale*0.2
            o.oAction = 3;
        else
            o.oAction = 1;
        end
    elseif o.oAction == 1 then
        if (capSwitchForcePress or (cur_obj_is_mario_on_platform() ~= 0 and cur_obj_is_mario_ground_pounding_platform() ~= 0)) then
            --save_file_set_flags(BHV_ARR(D_8032F0C0, o->oBehParams2ndByte, s32));
            o.oAction = 2;
            if not capSwitchForcePress then
                capSwitchForcePress = true;
                master_cap_switch_press(o.oHealth)
                network_send_object(o, true);
            end
            capSwitchForcePress = false;
        end
    elseif o.oAction == 2 then
        capSwitchForcePress = false;
        if (o.oTimer < 5) then
            cur_obj_scale_over_time(2, 4, masterCapScale*((o.oHealth + 1)/5), masterCapScale*((o.oHealth)/5));
            if (o.oTimer == 4) then
                cur_obj_shake_screen(SHAKE_POS_LARGE);
                spawn_mist_particles();
                spawn_triangle_break_particles(60, 139, 0.3, o.oBehParams2ndByte);
                queue_rumble_data_object(o, 5, 80);
            end
        else
            o.oHealth = o.oHealth - 1
            o.oAction = o.oHealth > 0 and 1 or 3
            network_send_object(o)
        end
    end
    load_object_collision_model()
end

id_bhvMasterCapSwitch = hook_behavior(id_bhvMasterCapSwitch, OBJ_LIST_SURFACE, true, bhv_master_cap_switch_init, bhv_master_cap_switch_loop, "bhvMasterCapSwitch")

local function on_mods_loaded()

DIALOG_SHOPKEEPER_1 = smlua_text_utils_allocate_dialog()
DIALOG_SHOPKEEPER_CLOUDS = smlua_text_utils_allocate_dialog()
smlua_text_utils_dialog_replace(DIALOG_SHOPKEEPER_1, 1, 4, 30, 200, "Come look at our stock\
today! We have lots of\
fun trinkets for you\
to browse!")
smlua_text_utils_dialog_replace(DIALOG_SHOPKEEPER_CLOUDS, 1, 4, 30, 200, "Cough! Cough! Cough!\
Too many clouds...\
\
Oufghhh...")

end

hook_event(HOOK_ON_MODS_LOADED, on_mods_loaded)

E_MODEL_SHOPKEEPER = smlua_model_util_get_id("shopkeeper_geo")

function geo_shopkeeper_money_bag_switch(node, matStackIndex)
    local asSwitchNode = cast_graph_node(node)
    local o = geo_get_current_object()
    local toNode = 1

    asSwitchNode.selectedCase = toNode
end

function geo_shopkeeper_gameboy_switch(node, matStackIndex)
    local asSwitchNode = cast_graph_node(node)
    local o = geo_get_current_object()
    local toNode = 1

    asSwitchNode.selectedCase = toNode
end

function geo_shopkeeper_face_switch(node, matStackIndex)
    local asSwitchNode = cast_graph_node(node)
    local o = geo_get_current_object()
    local toNode = 0

    asSwitchNode.selectedCase = toNode
end

shopkeeperDialogHooks = {
    function (o)
        local oCloud = obj_get_first_with_behavior_id(id_bhvCosmeticTransCloud)
        local cloudCount = 0
        while oCloud do
            if obj_to_obj_dist(o, oCloud) < 300 then
                cloudCount = cloudCount + 1
            end
            oCloud = obj_get_next_with_same_behavior_id(oCloud)
        end

        if cloudCount > 10 then
            return DIALOG_SHOPKEEPER_CLOUDS
        end
    end,
}

-- Hooks a function to run when interacting with the Shopkeeper, return a dialogID to use it 
function hook_shopkeeper_context_dialog(func)
    table.insert(shopkeeperDialogHooks, func)
end

---@return DialogId
local function get_shopkeeper_dialog_from_context(o)
    local dialogId = DIALOG_SHOPKEEPER_1
    for _, func in pairs(shopkeeperDialogHooks) do
        local newDialog = func(o)
        if newDialog then
            dialogId = newDialog
        end
    end
    return dialogId
end

---@param o Object 
local function bhv_shopkeeper_init(o)
    o.oFlags = (OBJ_FLAG_COMPUTE_ANGLE_TO_MARIO | OBJ_FLAG_HOLDABLE | OBJ_FLAG_COMPUTE_DIST_TO_MARIO | OBJ_FLAG_SET_FACE_YAW_TO_MOVE_YAW | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE)
    o.oInteractType = INTERACT_TEXT
    o.hitboxRadius = 100
    o.hitboxHeight = 60
    

    o.oGravity = 2.5;
    o.oFriction = 0.8;
    o.oBuoyancy = 1.3;
    o.oInteractionSubtype = INT_SUBTYPE_NPC;

    network_init_object(o, true, {
        "oBobombBuddyHasTalkedToMario",
        "oBobombBuddyCannonStatus"
    })
end

local function bhv_shopkeeper_loop(o)
    o.oIntangibleTimer = 0
    if o.oAction == 0 then
        smlua_anim_util_set_animation(o, ANIM_SHOPKEEPER_IDLE)
        local animFrame = o.header.gfx.animInfo.animFrame;

        o.oBobombBuddyPosXCopy = o.oPosX;
        o.oBobombBuddyPosYCopy = o.oPosY;
        o.oBobombBuddyPosZCopy = o.oPosZ;

        --[[
        local player = nearest_player_to_object(o);
        if (player and dist_between_objects(o, player) < 1000.0) then
            o.oMoveAngleYaw = approach_s16_symmetric(o.oMoveAngleYaw, obj_angle_to_object(o, player), 0x140);
        end
        ]]

        if (o.oInteractStatus == INT_STATUS_INTERACTED) then
            o.oAction = 1;
        end
    elseif o.oAction == 1 then
        smlua_anim_util_set_animation(o, ANIM_SHOPKEEPER_DIALOG_START)
        if cutscene_object_with_dialog(CUTSCENE_DIALOG, o, get_shopkeeper_dialog_from_context(o)) ~= BOBOMB_BUDDY_BP_STYPE_GENERIC then
            set_mario_action(m, ACT_READING_NPC_DIALOG, 0)
            gShopBoxState = 0
            play_sound(SOUND_MENU_MESSAGE_APPEAR, gGlobalSoundSource)
            o.oAction = 0
        end
    end

    o.oInteractStatus = 0;
end

id_bhvShopkeeper = hook_behavior(id_bhvShopkeeper, OBJ_LIST_GENACTOR, true, bhv_shopkeeper_init, bhv_shopkeeper_loop, "bhvShopkeeper")

local function bhv_howling_wind(o)
    local levelNum, levelData = master_cap_get_level()
    if levelData.runState ~= 1 then
        play_sound(SOUND_AIR_HOWLING_WIND, gGlobalSoundSource);
    end
end

id_bhvHowlingWind = hook_behavior(id_bhvHowlingWind, OBJ_LIST_GENACTOR, true, nil, bhv_howling_wind, "bhvHowlingWind")

local function bhv_pink_coin_init(o)
    o.oFlags = OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    obj_set_billboard(o)
    network_init_object(o, false, {
        "oAction",
        "oPosX",
        "oPosY",
        "oPosZ",
        "oHomeX",
        "oHomeY",
        "oHomeZ",
    })
end

---@param o Object
local function bhv_pink_coin_follow_using_pos(o, m)
    local oT = o.usingObj

    if not oT or oT.activeFlags == ACTIVE_FLAG_DEACTIVATED or o.oTimer > 300 then
        o.oAction = 0
    end

    o.oHomeX = oT.oPosX
    o.oHomeY = oT.oPosY
    o.oHomeZ = oT.oPosZ
end

---@param o Object
local function bhv_pink_coin_follow_using_home(o, m)
    local oT = o.usingObj

    if not oT or oT.activeFlags == ACTIVE_FLAG_DEACTIVATED or o.oTimer > 300 then
        o.oAction = 0
    end

    o.oHomeX = oT.oHomeX
    o.oHomeY = oT.oHomeY
    o.oHomeZ = oT.oHomeZ
end

local pinkCoinActs = {
    -- Show Mario's Position
    {
        ---@param o Object
        loop = function(o, m)
            o.oHomeX = m.pos.x
            o.oHomeY = m.pos.y
            o.oHomeZ = m.pos.z

            if o.oTimer > 300 then
                o.oAction = 0
            end
        end,
    },
    -- Show Camera Focus
    {
        ---@param o Object
        loop = function(o, m)
            if m.playerIndex ~= 0 or o.oTimer > 300 then
                o.oAction = 0
            end

            o.oHomeX = gLakituState.goalFocus.x
            o.oHomeY = gLakituState.goalFocus.y
            o.oHomeZ = gLakituState.goalFocus.z
        end,
    },
    -- Show HOLP
    {
        ---@param o Object
        ---@param m MarioState
        loop = function(o, m)
            o.oHomeX = m.marioBodyState.heldObjLastPosition.x
            o.oHomeY = m.marioBodyState.heldObjLastPosition.y
            o.oHomeZ = m.marioBodyState.heldObjLastPosition.z

            if o.oTimer > 300 then
                o.oAction = 0
            end
        end,
    },
    -- Show Scuttlebug Object Home
    {
        init = function(o, m)
            local oT = obj_get_nearest_object_with_behavior_id(o, id_bhvScuttlebug)
            if oT and obj_to_obj_dist(o, oT) < 5000 then
                o.usingObj = oT
                return true
            end
            return false
        end,
        loop = bhv_pink_coin_follow_using_home
    },
    -- Show Moneybag Object Home
    {
        init = function(o, m)
            local oT = obj_get_nearest_object_with_behavior_id(o, id_bhvMoneybag)
            if oT and obj_to_obj_dist(o, oT) < 5000 then
                o.usingObj = oT
                return true
            end
            return false
        end,
        loop = bhv_pink_coin_follow_using_home
    },
    -- Show Pyramid Activators
    {
        init = function(o, m)
            local oT = obj_get_nearest_object_with_behavior_id(o, id_bhvPyramidPillarTouchDetector)
            if oT then
                o.usingObj = oT
                return true
            end
            return false
        end,
        loop = bhv_pink_coin_follow_using_pos
    },
    -- Show Mystery Inside Cannon
    {
        init = function(o, m)
            local oT = obj_get_nearest_object_with_behavior_id(o, id_bhvInsideCannon)
            if oT then
                o.usingObj = oT
                return true
            end
            return false
        end,
        loop = bhv_pink_coin_follow_using_pos
    },
    -- Show Mystery Splash Spawner
    {
        init = function(o, m)
            local oT = obj_get_nearest_object_with_behavior_id(o, id_bhvBetaFishSplashSpawner)
            if oT then
                o.usingObj = oT
                return true
            end
            return false
        end,
        loop = bhv_pink_coin_follow_using_pos
    },
}

---@param o Object
local function bhv_pink_coin_loop(o)
    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]
    if not m or not gPlayerSyncTable[m.playerIndex].pinkCoinActive then
        spawn_mist_from_global()
        obj_mark_for_deletion(o)
        return
    end

    local angle = m.faceAngle.y + 0x6000
    if o.oAction == 0 then
        o.oHomeX = math.lerp(o.oHomeX, m.pos.x + sins(angle)*m.marioObj.hitboxHeight*1.5, 0.2)
        o.oHomeY = math.lerp(o.oHomeY, m.pos.y + m.marioObj.hitboxHeight*1.5, 0.2) + math.sin(get_global_timer()/10)*2
        o.oHomeZ = math.lerp(o.oHomeZ, m.pos.z + coss(angle)*m.marioObj.hitboxHeight*1.5, 0.2)
        if o.oTimer > 300 then
            repeat
                local randAct = math.ceil(random_float()*#pinkCoinActs)
                if pinkCoinActs[randAct] and (not pinkCoinActs[randAct].init) or pinkCoinActs[randAct].init(o, m) then
                    o.oAction = randAct
                end
            until o.oAction ~= 0
            o.oTimer = 0
            network_send_object(o, true)
        end
    else
        pinkCoinActs[o.oAction].loop(o, m)
    end

    o.oPosX = math.lerp(o.oPosX, o.oHomeX, math.clamp(o.oTimer/30, 0, 1))
    o.oPosY = math.lerp(o.oPosY, o.oHomeY, math.clamp(o.oTimer/30, 0, 1))
    o.oPosZ = math.lerp(o.oPosZ, o.oHomeZ, math.clamp(o.oTimer/30, 0, 1))
    if m.playerIndex == 0 then 
        network_send_object(o, false)
    end
end

id_bhvPinkCoinCompanion = hook_behavior(id_bhvPinkCoinCompanion, OBJ_LIST_DEFAULT, true, bhv_pink_coin_init, bhv_pink_coin_loop, "bhvPinkCoinCompanion")

hook_event(HOOK_UPDATE, function()
    local m = gMarioStates[0]
    if gPlayerSyncTable[0].pinkCoinActive then
        local oPinkCoin = obj_get_first_with_behavior_id(id_bhvPinkCoinCompanion)
        while oPinkCoin do
            if network_local_index_from_global(oPinkCoin.globalPlayerIndex) == 0 then
                return
            end
            oPinkCoin = obj_get_next_with_same_behavior_id(oPinkCoin)
        end

        spawn_sync_object(id_bhvPinkCoinCompanion, E_MODEL_YELLOW_COIN, m.pos.x, m.pos.y + 5000, m.pos.z, function(oNewPinkCoin)
            oNewPinkCoin.globalPlayerIndex = network_global_index_from_local(0)
        end)
    end
end)

E_MODEL_RETRO_SECRET = smlua_model_util_get_id("retro_secret_geo")
local retroSecretIDs = {
    [0] = {0, 1, 2}, -- Squishy
    {3}, -- walt_theFan
    {4, 5, 4}, -- WootInABoot
    {6, 7}, -- mrPorkchop
}
local SOUND_RETRO_DEATH = audio_sample_load("smb_death.ogg")

local function bhv_retro_secret_init(o)
    o.oFlags = OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE | OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    obj_set_billboard(o)
    cur_obj_hide()
    local hitbox = get_temp_object_hitbox()
    hitbox.height = 120
    hitbox.radius = 40
    o.oGravity = 2

    -- Show donaters when re-finding secret
    if o.oNumLootCoins == 10 then
        o.oBehParams2ndByte = math.random(0, #retroSecretIDs)
    end

    o.oAnimState = retroSecretIDs[o.oBehParams2ndByte][1]
end

function retro_secret_get_save_flag()
    local np = gNetworkPlayers[0]
    local levelName = get_level_name(get_level_course_num(np.currLevelNum), np.currLevelNum, 1)
    return "retroSecret"..CURR_ROMHACK..string_abbriviate(levelName)..np.currAreaIndex
end

---@param o Object
local function bhv_retro_secret_loop(o)
    local spawnData = master_cap_get_spawn("retroSecret")
    local squishScale = 1
    if spawnData and spawnData.scale then
        squishScale = spawnData.scale
    end
    cur_obj_scale(squishScale)
    if o.oAction == 0 then
        local nM = nearest_mario_state_to_object(o)
        if nM and obj_check_hitbox_overlap(nM.marioObj, o) and determine_interaction(nM, o) == INT_GROUND_POUND and nM.action & ACT_FLAG_AIR == 0 then
            -- note, pitch in 1.6 based on size
            audio_sample_play(SOUND_RETRO_DEATH, {x = o.oPosX, y = o.oPosY, z = o.oPosZ}, 1)
            if nM.playerIndex == 0 then
                cur_obj_unhide()
                o.oMoveAngleYaw = random_u16()
                o.oForwardVel = 5
                o.oVelY = 40
                o.oFriction = 1

                o.oAction = 1
            end
        end
        if o.oNumLootCoins > 10 and random_float() > 0.99 then
            spawn_non_sync_object(id_bhvSparkleSpawn, E_MODEL_NONE, o.oPosX, o.oPosY, o.oPosZ, function() end)
        end
    elseif o.oAction == 1 then
        if o.oTimer > 30 then
            reward_user_coins(o.oNumLootCoins)
            modfs_storage_save_bool(retro_secret_get_save_flag(), true)
            o.oAction = 2
        end
    elseif o.oAction == 2 then
        o.oVelX = sins(o.oMoveAngleYaw)*o.oForwardVel
        o.oVelY = o.oVelY - o.oGravity
        o.oVelZ = coss(o.oMoveAngleYaw)*o.oForwardVel

        o.oPosX = o.oPosX + o.oVelX
        o.oPosY = o.oPosY + o.oVelY
        o.oPosZ = o.oPosZ + o.oVelZ
        
        local animTable = retroSecretIDs[o.oBehParams2ndByte]
        if #animTable > 1 then
            o.oAnimState = animTable[math.floor(o.oTimer*0.5 % (#animTable - 1)) + 2]
        end

        cur_obj_scale(squishScale*(1 - math.max(o.oTimer - 80, 0)/10))
        if o.oTimer > 90 then
            obj_mark_for_deletion(o)
        end
    end
end

id_bhvRetroSecret = hook_behavior(id_bhvRetroSecret, OBJ_LIST_DEFAULT, true, bhv_retro_secret_init, bhv_retro_secret_loop, "bhvRetroSecret")

---@param o Object
local function bhv_coin_projectile_init(o)
    o.oOpacity = 255
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    obj_set_billboard(o)

    local objPos = {x = o.oPosX, y = o.oPosY, z = o.oPosZ}
    local randomModel = math.random()
    if randomModel > 0.9 then
        obj_set_model_extended(o, E_MODEL_BOO_COIN)
        o.oBooCoinFace = mul_random(0, 4)
        play_sound_with_freq_scale(SOUND_GENERAL_COIN_SPURT_EU, objPos, 0.9)
        play_sound_with_freq_scale(SOUND_OBJ_BOO_LAUGH_LONG, objPos, 1.2)
    elseif randomModel > 0.7 then
        obj_set_model_extended(o, E_MODEL_BLUE_COIN)
        play_sound_with_freq_scale(SOUND_GENERAL_COIN_SPURT_EU, objPos, 0.9)
    elseif randomModel > 0.4 then
        obj_set_model_extended(o, E_MODEL_RED_COIN)
        play_sound_with_freq_scale(SOUND_GENERAL_COIN_SPURT_EU, objPos, 1.1)
    else
        obj_set_model_extended(o, E_MODEL_YELLOW_COIN)
        play_sound_with_freq_scale(SOUND_GENERAL_COIN_SPURT_EU, objPos, 1.2)
    end

    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]
    o.oVelY = math.random() * 20 + 50
    o.oForwardVel = math.random() * 10
    o.oMoveAngleYaw = m.faceAngle.y + (math.random()*2 - 1)*0x1000

    local objHitbox = get_temp_object_hitbox()
    objHitbox.radius = 100
    objHitbox.height = 64
end

local coinTargetTypes = {
    [INTERACT_BOUNCE_TOP] = true,
    [INTERACT_BOUNCE_TOP2] = true,
    [INTERACT_BREAKABLE] = true,
    [INTERACT_KOOPA] = true,
    [INTERACT_MR_BLIZZARD] = true,
}

---@param o Object
local function bhv_coin_projectile_loop(o)
    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]

    if o.oAction == 0 then
        o.oVelX = sins(o.oMoveAngleYaw)*o.oForwardVel
        o.oVelZ = coss(o.oMoveAngleYaw)*o.oForwardVel
        o.oVelY = o.oVelY - 4

        o.oPosX = o.oPosX + o.oVelX
        o.oPosY = o.oPosY + o.oVelY
        o.oPosZ = o.oPosZ + o.oVelZ

        if o.oVelY < -10 then
            o.oAction = o.oAction + 1
        end
    elseif o.oAction == 1 then
        ---@param oTarget Object
        o.usingObj = nearest_object_to_pos_with_condition(o.oPosX, o.oPosY, o.oPosZ, function(oTarget)
            --djui_chat_message_create("check")
            for int, _ in pairs(coinTargetTypes) do
                -- Check interact type
                if (oTarget.oInteractType & int) ~= 0 and obj_is_hidden(oTarget) == 0 and oTarget.oIntangibleTimer == 0 then
                    local isWall = collision_find_surface_on_ray(o.oPosX, o.oPosY + o.hitboxHeight*0.5, o.oPosZ, oTarget.oPosX - o.oPosX, (oTarget.oPosY + oTarget.hitboxHeight*0.5) - (o.oPosY + o.hitboxHeight*0.5), oTarget.oPosZ - o.oPosZ, 3).surface ~= nil
                    -- check wall
                    if (not isWall and not obj_is_in_container(o)) or (m.flags & MARIO_VANISH_CAP ~= 0) then
                        return true
                    end
                end
            end
            return false
        end)
        if not o.usingObj then
            o.usingObj = m.marioObj
        end
        o.oAction = o.oAction + 1
    elseif o.oAction == 2 then
        local velLerp = math.clamp(o.oForwardVel/carrierMax, 0, 1)
        local targetPos = {
            x = o.usingObj.oPosX + o.usingObj.oVelX*2,
            y = o.usingObj.oPosY + o.usingObj.hitboxHeight*0.5,
            z = o.usingObj.oPosZ + o.usingObj.oVelZ*2,
        }
        if o.usingObj.oPosY > find_floor(o.usingObj.oPosX, o.usingObj.oPosY + 10, o.usingObj.oPosZ) + 10 then
            targetPos.y = targetPos.y + o.usingObj.oVelY*2
        end

        o.oPosX = math.lerp(o.oPosX, targetPos.x, velLerp)
        o.oPosY = math.lerp(o.oPosY, targetPos.y, velLerp)
        o.oPosZ = math.lerp(o.oPosZ, targetPos.z, velLerp)

        if obj_check_hitbox_overlap(o, o.usingObj) then
            if o.usingObj ~= m.marioObj then
                o.usingObj.oInteractStatus = o.usingObj.oInteractStatus | INT_STATUS_WAS_ATTACKED | INT_STATUS_INTERACTED | INT_STATUS_TOUCHED_BOB_OMB | ATTACK_PUNCH
            end
            obj_mark_for_deletion(o)
        end

        o.oForwardVel = math.min(o.oForwardVel + 1, carrierMax)
    end

    if obj_has_model_extended(o, E_MODEL_BOO_COIN) ~= 0 then
        o.oBooCoinAnimState = o.oBooCoinAnimState + 1
    else
        o.oAnimState = o.oAnimState + 1
    end
end


id_bhvCoinProjectile = hook_behavior(id_bhvCoinProjectile, OBJ_LIST_DEFAULT, true, bhv_coin_projectile_init, bhv_coin_projectile_loop, "bhvCoinProjectile")

E_MODEL_PARADISE_SLIDING_PLATFORM = smlua_model_util_get_id("paradise_sliding_platform_geo")
local COL_PARADISE_SLIDING_PLATFORM = smlua_collision_util_get("paradise_sliding_platform_collision")

---@param o Object
local function bhv_paradise_sliding_platform_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.oCollisionDistance = 10000
    o.collisionData = COL_PARADISE_SLIDING_PLATFORM
    o.oHomeX = o.oPosX
    o.oHomeY = o.oPosY
    o.oHomeZ = o.oPosZ

    o.parentObj = obj_get_nearest_object_with_behavior_id(o, id_bhvFloorSwitchHiddenObjects)
end

---@param o Object
local function bhv_paradise_sliding_platform_loop(o)
    local switchOn = o.parentObj.oAction == PURPLE_SWITCH_TICKING
    local targetX = o.oHomeX + (switchOn and 700 or 0)
    local speed = switchOn and 100 or 25
    load_object_collision_model()
    local prevPosX = o.oPosX
    o.oPosX = approach_f32(o.oPosX, targetX, speed, speed)

    for i = 0, MAX_PLAYERS - 1 do
        local m = gMarioStates[i]
        if (is_player_active(m) ~= 0 and gMarioStates[i].marioObj.platform == o) then
            m.pos.x = m.pos.x + (o.oPosX - prevPosX)
        end
    end
end

id_bhvParadiseSlidingPlatform = hook_behavior(id_bhvParadiseSlidingPlatform, OBJ_LIST_SURFACE, true, bhv_paradise_sliding_platform_init, bhv_paradise_sliding_platform_loop, "bhvParadiseSlidingPlatform")