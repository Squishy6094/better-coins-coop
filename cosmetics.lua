local E_MODEL_FLOWER = smlua_model_util_get_id("unused_flower_geo")
local E_MODEL_TRANS_CLOUD = smlua_model_util_get_id("trans_cloud_geo")
local E_MODEL_RAINBOW_TRAIL = smlua_model_util_get_id("rainbow_trail_geo")
local E_MODEL_COWBOY_HAT = smlua_model_util_get_id("cowboy_hat_geo")

local TEX_COSMETIC_DEFAULT = get_texture_info("cosmetic_default")
local TEX_COSMETIC_RAINBOW = get_texture_info("cosmetic_rainbow")
local TEX_COSMETIC_FLOWER = get_texture_info("cosmetic_flower")
local TEX_COSMETIC_HOT_FOOTED = get_texture_info("cosmetic_hot_footed")
local TEX_COSMETIC_COTTON_CANDY_CLOUDS = get_texture_info("cosmetic_trans")

local l = gLakituState
local prevMarioGfxPos = {}
for i = 0, MAX_PLAYERS - 1 do
    prevMarioGfxPos[i] = {x = 0, y = 0, z = 0}
end

local function bhv_particle_fire_init(o)
    cur_obj_hide()
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE
    obj_set_billboard(o)
end

---@param o Object
local function bhv_particle_fire_loop(o)
    if o.oIntangibleTimer > 0 then
        o.oIntangibleTimer = o.oIntangibleTimer - 1
        o.oTimer = 0
        cur_obj_hide()
        return
    end
    cur_obj_unhide()
    if o.oBehParams == 0 then
        o.oBehParams = 15
    end
    obj_scale(o, (o.oBehParams - o.oTimer)/10)
    --o.oAnimState = o.oAnimState + 1

    o.oPosX = o.oPosX + sins(o.oFaceAngleYaw)*o.oForwardVel + o.oVelX
    o.oPosY = o.oPosY + o.oForwardVel + o.oVelY
    o.oPosZ = o.oPosZ + coss(o.oFaceAngleYaw)*o.oForwardVel + o.oVelZ

    o.oVelX = math.lerp(o.oVelX, 0, 0.1)
    o.oVelY = math.lerp(o.oVelY, 0, 0.1)
    o.oVelZ = math.lerp(o.oVelZ, 0, 0.1)

    if o.oTimer > o.oBehParams then
        obj_mark_for_deletion(o)
    end
end

id_bhvCosmeticFireFoot = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, true, bhv_particle_fire_init, bhv_particle_fire_loop)

---@param o Object
local function bhv_particle_flower_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE
    obj_set_billboard(o)
    cur_obj_scale(0)
    o.oBehParams = math.random(0, 3)
end

---@param o Object
local function bhv_particle_flower_loop(o)
    local m = nearest_mario_state_to_object(o)
    
    o.oAnimState = math.round((get_global_timer())/3 + o.oBehParams)%6
    if o.oAction == 0 then
        cur_obj_scale(o.oTimer/5)
        if o.oTimer > 5 then
            o.oAction = o.oAction + 1
        end
    elseif o.oAction == 1 then
        if not m or is_player_active(m) == 0 then
            o.oAction = o.oAction + 1
            return
        end
        local timerMax = 30
        if obj_to_obj_dist(m.marioObj, o) < 300 and is_player_wearing_cosmetic(m, "Flowers") then
            timerMax = 90
        end
        if o.oTimer > timerMax then
            o.oAction = o.oAction + 1
        end
    elseif o.oAction == 2 then
        cur_obj_scale((30-o.oTimer)/30)
        if o.oTimer > 30 then
            obj_mark_for_deletion(o)
        end
    end
end

id_bhvCosmeticFlower = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, true, bhv_particle_flower_init, bhv_particle_flower_loop)

local marioPosHistory = {}
local function rainbow_reset_history()
    for i = 0, MAX_PLAYERS - 1 do
        marioPosHistory[i] = {
            waveRot = 0
        }
    end
end
rainbow_reset_history()


local segCount = 0
local prevTrans = {x = 0, y = 0, z = 0}
function geo_particle_rainbow_traverse(node)
    local o = geo_get_current_object()
    local h = marioPosHistory[network_local_index_from_global(o.globalPlayerIndex)]
    ---@type GraphNode
    local child = node.children
    local firstChild = child
    if not child then return end
    repeat
        local nodeCast = cast_graph_node(child) ---@type GraphNodeTranslationRotation|GraphNodeScale
        local oldPos = h[math.clamp(segCount*3, 1, #h)]
        if child.type == GRAPH_NODE_TYPE_TRANSLATION_ROTATION then
            nodeCast.translation.x = (oldPos.x - prevTrans.x)/o.header.gfx.scale.x
            nodeCast.translation.y = (oldPos.y - prevTrans.y)/o.header.gfx.scale.y
            nodeCast.translation.z = (oldPos.z - prevTrans.z)/o.header.gfx.scale.z
            vec3s_copy(prevTrans, oldPos)
            segCount = segCount + 1
        end

        geo_particle_rainbow_traverse(child)
        child = child.next
    until child == firstChild
end

function geo_particle_rainbow(node)
    geo_particle_rainbow_traverse(node.next)
    segCount = 0
    prevTrans.x = 0
    prevTrans.y = 0
    prevTrans.z = 0
end

---@param o Object
local function bhv_particle_rainbow_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
    o.oFaceAngleYaw = 0
    o.oFaceAnglePitch = 0
    o.oFaceAngleRoll = 0
    o.header.gfx.skipInViewCheck = true
end

---@param o Object
local function bhv_particle_rainbow_loop(o)
    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]
    if not m or is_player_active(m) == 0 or not is_player_wearing_cosmetic(m, "GayTrail") then
        obj_mark_for_deletion(o)
        return
    end

    o.oPosX = 0
    o.oPosY = 0
    o.oPosZ = 0

    o.header.gfx.scale.x = m.marioObj.header.gfx.scale.x
    o.header.gfx.scale.y = m.marioObj.header.gfx.scale.y
    o.header.gfx.scale.z = m.marioObj.header.gfx.scale.z
end

id_bhvCosmeticRainbowTrail = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, true, bhv_particle_rainbow_init, bhv_particle_rainbow_loop)

local function bhv_particle_cloud_init(o)
    obj_scale(o, 0)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE
    o.hitboxHeight = 100
    o.hitboxRadius = 100
    obj_set_billboard(o)
end

local transCloudLifetimes = {450, 60, 5}

---@param o Object
local function bhv_particle_cloud_loop(o)
    local lifetime = transCloudLifetimes[o.oBehParams2ndByte + 1]
    local scale = math.clamp(math.lerp(0.4, 2, o.oForwardVel/30), 0.4, 2)*(o.oBehParams2ndByte ~= 2 and 1 or 0.5)
    if o.oAction == 0 then
        o.oVelY = o.oVelY*0.9
        
        obj_scale(o, (o.oTimer/30)*scale)
        o.oVelX = sins(o.oFaceAngleYaw)*o.oForwardVel*(1 - o.oTimer/30)
        o.oVelZ = coss(o.oFaceAngleYaw)*o.oForwardVel*(1 - o.oTimer/30)

        o.oPosX = o.oPosX + o.oVelX
        o.oPosY = o.oPosY + o.oVelY
        o.oPosZ = o.oPosZ + o.oVelZ
        obj_find_wall(o.oPosX + o.oVelX, o.oPosY, o.oPosZ + o.oVelZ, o.oVelX, o.oVelZ)

        if o.oTimer > 30 then
            o.oAction = o.oAction + 1
        end
    elseif o.oAction == 1 then
        local m = nearest_mario_state_to_object(o)
        if o.oTimer > lifetime or (m and obj_to_obj_dist(m.marioObj, o) < 100) then
            o.oMoveAngleYaw = random_u16()
            o.oVelX = sins(o.oMoveAngleYaw)*(10 + 10*random_float())
            o.oVelZ = coss(o.oMoveAngleYaw)*(10 + 10*random_float())
            o.oAction = o.oAction + 1
        end
    elseif o.oAction == 2 then
        obj_scale(o, (1 - o.oTimer/30)*scale)

        o.oPosX = o.oPosX + o.oVelX*(o.oTimer/30)
        o.oPosZ = o.oPosZ + o.oVelZ*(o.oTimer/30)
        if o.oTimer > 30 then
            obj_mark_for_deletion(o)
        end
    end
end

id_bhvCosmeticTransCloud = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, true, bhv_particle_cloud_init, bhv_particle_cloud_loop)

function geo_cowboy_hat_height(node)
    local o = geo_get_current_object()
    local nodeCast = cast_graph_node(node.next.next) ---@type GraphNodeTranslationRotation
    local targetHeight = collision_find_surface_on_ray(o.oPosX, o.oPosY, o.oPosZ, 0, 30 + 50 + gPlayerSyncTable[network_local_index_from_global(o.globalPlayerIndex)].betterCoinsCount/25, 0, 16).hitPos.y - 50 - o.oPosY
    nodeCast.translation.y = math.lerp(nodeCast.translation.y, math.max(targetHeight, 30), 0.7)
end

---@param o Object
local function bhv_cowboy_hat_init(o)
    o.oFlags = OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE
end

---@param o Object
local function bhv_cowboy_hat_loop(o)
    local m = gMarioStates[network_local_index_from_global(o.globalPlayerIndex)]
    if not m or is_player_active(m) == 0 or not is_player_wearing_cosmetic(m, "CowboyTask") then
        obj_mark_for_deletion(o)
        return
    end
    local partPos = m.marioBodyState.animPartsPos[MARIO_ANIM_PART_HEAD]
    local targetHeight = collision_find_surface_on_ray(partPos.x, partPos.y, partPos.z, 0, 100 + 70, 0, 16).hitPos.y - 70
    o.oPosX = math.lerp(o.oPosX, partPos.x + m.vel.x, 0.7)
    o.oPosY = math.lerp(o.oPosY, targetHeight, 0.7)
    o.oPosZ = math.lerp(o.oPosZ, partPos.z + m.vel.z, 0.7)
    o.oFaceAnglePitch = 0
    o.oFaceAngleRoll = 0
    o.oFaceAngleYaw = lerp_s16(o.oFaceAngleYaw, m.faceAngle.y, 0.2)
end

id_bhvCowboyHat = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, true, bhv_cowboy_hat_init, bhv_cowboy_hat_loop)

cosmeticList = {
    {
        name = "Hot Footed",
        key = "HotFoot",
        desc = "A Cosmetic that causes your\nboots to catch ablaze! This gives\nmovement and impacts a little\nmore spice!",
        texture = TEX_COSMETIC_HOT_FOOTED,
        hooks = {
            [HOOK_MARIO_UPDATE] = function(m)
                local vel = math.sqrt(m.vel.x^2 + (m.action & ACT_FLAG_AIR ~= 0 and m.vel.y or 0)^2 + m.vel.z^2)
                if vel < 10 then return end
                local flameModel = vel > (80 + 20*random_float()) and E_MODEL_BLUE_FLAME or E_MODEL_RED_FLAME
                spawn_non_sync_object(id_bhvCosmeticFireFoot, flameModel, 
                    get_hand_foot_pos_x(m, 2) + m.vel.x,
                    get_hand_foot_pos_y(m, 2) + m.vel.y,
                    get_hand_foot_pos_z(m, 2) + m.vel.z, 
                function(o)
                    o.oForwardVel = 5 + random_float()*2
                    o.oMoveAngleYaw = m.faceAngle.y - 0x4000 - 0x2000*random_float()
                end)

                spawn_non_sync_object(id_bhvCosmeticFireFoot, flameModel, 
                    get_hand_foot_pos_x(m, 3) + m.vel.x,
                    get_hand_foot_pos_y(m, 3) + m.vel.y,
                    get_hand_foot_pos_z(m, 3) + m.vel.z,
                function(o)
                    o.oForwardVel = 5 + random_float()*2
                    o.oMoveAngleYaw = m.faceAngle.y + 0x4000 + 0x2000*random_float()
                end)
            end,
            [HOOK_BEFORE_SET_MARIO_ACTION] = function(m, nextAct)
                -- Wall Kick Flames
                if m.particleFlags & PARTICLE_VERTICAL_STAR ~= 0 or (nextAct == ACT_WALL_KICK_AIR and m.action & ACT_FLAG_ON_POLE == 0) then
                    m.particleFlags = m.particleFlags & ~PARTICLE_VERTICAL_STAR
                    for i = 0, 7 do
                        spawn_non_sync_object(id_bhvCosmeticFireFoot, m.wallKickTimer == 0 and E_MODEL_BLUE_FLAME or E_MODEL_RED_FLAME, 
                            m.pos.x,
                            m.pos.y,
                            m.pos.z,
                        function(o)
                            o.oIntangibleTimer = i
                            o.oBehParams = 25
                            local circleAngle = 0x2000*i
                            local wallAngle = atan2s(m.wallNormal.z, m.wallNormal.x)
                            o.oVelX = sins(circleAngle)*30*sins(wallAngle+0x4000) + coss(wallAngle-0x4000)*5
                            o.oVelY = coss(circleAngle)*30
                            o.oVelZ = sins(circleAngle)*30*coss(wallAngle+0x4000) + sins(wallAngle-0x4000)*5
                        end)
                    end
                end

                -- Ground Pound Flames
                if m.particleFlags & PARTICLE_HORIZONTAL_STAR ~= 0 then
                    m.particleFlags = m.particleFlags & ~PARTICLE_HORIZONTAL_STAR
                    for c = 1, 5 do
                        for i = 0, 7 do
                            local circleAngle = 0x2000*i + 0x800*c
                            local circleDist = 50*c
                            spawn_non_sync_object(id_bhvCosmeticFireFoot, m.wallKickTimer == 0 and E_MODEL_BLUE_FLAME or E_MODEL_RED_FLAME, 
                                m.pos.x + sins(circleAngle)*circleDist,
                                m.pos.y,
                                m.pos.z + coss(circleAngle)*circleDist,
                            function(o)
                                o.oIntangibleTimer = c
                                o.oBehParams = 5*c
                                o.oVelY = 5*c
                            end)
                        end
                    end
                end
            end
        },
    },
    {
        name = "Garden Grower",
        key = "Flowers",
        desc = "A Cosmetic that grows flowers\nwherever you step!",
        texture = TEX_COSMETIC_FLOWER,
        hooks = {
            [HOOK_MARIO_UPDATE] = function(m)
                if get_global_timer()%3 == 0 then
                    local latVel = math.sqrt(m.vel.x^2 + m.vel.z^2)
                    local randRot = random_u16()
                    local randDist = random_float()*150 + 150
                    local randX = m.pos.x + sins(m.faceAngle.y)*latVel*5 + sins(randRot)*randDist
                    local randZ = m.pos.z + coss(m.faceAngle.y)*latVel*5 + coss(randRot)*randDist
                    local floorHeight = find_floor(randX, m.pos.y, randZ)
                    spawn_non_sync_object(id_bhvCosmeticFlower, E_MODEL_FLOWER, 
                        randX,
                        floorHeight,
                        randZ,
                    function(o)
                    end)
                end
            end
        }
    },
    {
        name = "Rainbow Trail",
        key = "GayTrail",
        desc = "A Cosmetic that shines\na colorful prism!",
        texture = function(item, x, y, scale)
            local djuiColor = djui_hud_get_color()
            local rainbowColor = color_rainbow(get_global_timer()/300)
            djui_hud_set_color((rainbowColor.r*0.6 + 100) * (djuiColor.r/255), (rainbowColor.g*0.6 + 100) * (djuiColor.g/255), (rainbowColor.b*0.6 + 100) * (djuiColor.b/255), djuiColor.a)
            djui_hud_render_texture(TEX_COSMETIC_RAINBOW, x, y, scale, scale)
        end,
        hooks = {
            ---@param m MarioState
            [HOOK_MARIO_UPDATE] = function(m)
                -- Spawn object 
                local o = obj_get_first_with_behavior_id(id_bhvCosmeticRainbowTrail)
                local objFound = false
                while o do
                    if network_local_index_from_global(o.globalPlayerIndex) == m.playerIndex then
                        objFound = true
                        break
                    end
                    o = obj_get_next_with_same_behavior_id(o)
                end
                if not objFound then
                    o = spawn_non_sync_object(id_bhvCosmeticRainbowTrail, E_MODEL_RAINBOW_TRAIL, m.pos.x, m.pos.y, m.pos.z, function(o)
                        o.globalPlayerIndex = network_global_index_from_local(m.playerIndex)
                    end)
                end

                local h = marioPosHistory[m.playerIndex]
                h.waveRot = h.waveRot + m.forwardVel*0x30
                table.insert(h, 1, {x = m.pos.x, y = m.pos.y + 60 + sins(h.waveRot)*10, z = m.pos.z})
                if #h > 90 then
                    table.remove(h, 90)
                end
            end,
            [HOOK_ON_WARP] = rainbow_reset_history,
        }
    },
    {
        name = "Cotton Candy Clouds",
        key = "TransClouds",
        desc = "A Cosmetic that leaves a trail\nof soft colored clouds behind you!",
        texture = TEX_COSMETIC_COTTON_CANDY_CLOUDS,
        hooks = {
            ---@param m MarioState
            [HOOK_MARIO_UPDATE] = function(m)
                local flyActive = m.action == ACT_SHOT_FROM_CANNON or (m.action == ACT_FLYING and m.controller.buttonDown & L_TRIG == 0) or (m.action == ACT_SPECIAL_TRIPLE_JUMP) or (m.pos.y < m.peakHeight - 1000 and m.action & ACT_FLAG_AIR ~= 0)
                local moveActive = (m.action & ACT_FLAG_AIR ~= 0 and math.abs(m.forwardVel) > 40)
                local miscActive = m.particleFlags & PARTICLE_DUST ~= 0 or (m.action == ACT_WALL_KICK_AIR and m.vel.y > -30)
                if miscActive or flyActive or moveActive then
                    --if get_global_timer()%3 == 0 then
                        spawn_non_sync_object(id_bhvCosmeticTransCloud, E_MODEL_TRANS_CLOUD, 
                            m.pos.x,
                            m.pos.y,
                            m.pos.z,
                        function(o)
                            if flyActive then
                                o.oBehParams2ndByte = 0
                            elseif moveActive then
                                o.oBehParams2ndByte = 2
                            elseif miscActive then
                                o.oBehParams2ndByte = 1
                            end
                            o.oForwardVel = m.forwardVel*0.5
                            o.oMoveAngleYaw = m.faceAngle.y - 0x1000 + 0x2000*random_float()
                            local transTimer = math.sin((get_global_timer() + random_float()*15)/10)
                            if transTimer < -0.6 then
                                o.oAnimState = 0
                            elseif transTimer > 0.6 then
                                o.oAnimState = 2
                            else
                                o.oAnimState = 1
                            end
                        end)
                    --end
                end
            end,
        }
    },
    {
        name = "High-Roller Hat",
        key = "CowboyTask",
        desc = "A Cosmetic that gives you a fancy hat!",
        texture = TEX_COSMETIC_DEFAULT,
        hooks = {
            ---@param m MarioState
            [HOOK_MARIO_UPDATE] = function(m)
                -- Spawn object 
                local o = obj_get_first_with_behavior_id(id_bhvCowboyHat)
                local objFound = false
                while o do
                    if network_local_index_from_global(o.globalPlayerIndex) == m.playerIndex then
                        objFound = true
                        break
                    end
                    o = obj_get_next_with_same_behavior_id(o)
                end
                if not objFound then
                    o = spawn_non_sync_object(id_bhvCowboyHat, E_MODEL_COWBOY_HAT, m.pos.x, m.pos.y, m.pos.z, function(o)
                        o.globalPlayerIndex = network_global_index_from_local(m.playerIndex)
                    end)
                end
            end,
        }
    },
}

function is_player_wearing_cosmetic(m, key)
    local cosmetic = gPlayerSyncTable[m.playerIndex].cosmeticActive
    if cosmetic == 0 then return false end
    return cosmeticList[cosmetic].key == key
end

-- Adds a cosmetic to the shop, running the associated hooks and restricting use of other cosmetics while active
function add_cosmetic(cosmetic)
    if not cosmetic then return end
    local mod = get_active_mod()
    if not cosmetic.fromMod and mod.index ~= MOD_INDEX then
        cosmetic.fromMod = mod.name
    end
    if not cosmetic.texture then cosmetic.texture = TEX_COSMETIC_DEFAULT end
    table.insert(cosmeticList, cosmetic)
end

local function get_cosmetic_from_name(name)
    for id, cosmetic in pairs(cosmeticList) do
        if cosmetic.name == name or cosmetic.key == name then
            return id, cosmetic
        end
    end
end

local function get_mario_state(m) return m end
local function run_cosmetic_func(m, hook, ...)
    if not m or is_player_active(m) == 0 then return end
    local cosmetic = gPlayerSyncTable[m.playerIndex].cosmeticActive
    if cosmetic == 0 then return end
    if cosmeticList[cosmetic] and cosmeticList[cosmetic].hooks and cosmeticList[cosmetic].hooks[hook] then
        return cosmeticList[cosmetic].hooks[hook](...)
    end
end

local getIndex = {
    [HOOK_MARIO_UPDATE] = get_mario_state,
    [HOOK_BEFORE_MARIO_UPDATE] = get_mario_state,
    [HOOK_ON_SET_MARIO_ACTION] = get_mario_state,
    [HOOK_BEFORE_PHYS_STEP] = get_mario_state,
    [HOOK_ON_PLAYER_CONNECTED] = get_mario_state,
    [HOOK_ON_PLAYER_DISCONNECTED] = get_mario_state,
    [HOOK_ALLOW_INTERACT] = get_mario_state,
    [HOOK_ON_INTERACT] = get_mario_state,
    [HOOK_ON_DEATH] = get_mario_state,
    [HOOK_ALLOW_HAZARD_SURFACE] = get_mario_state,
    [HOOK_ON_CHAT_MESSAGE] = get_mario_state,
    [HOOK_CHARACTER_SOUND] = get_mario_state,
    [HOOK_BEFORE_SET_MARIO_ACTION] = get_mario_state,
    [HOOK_ON_COLLIDE_LEVEL_BOUNDS] = get_mario_state,
    [HOOK_MARIO_OVERRIDE_PHYS_STEP_DEFACTO_SPEED] = get_mario_state,
    [HOOK_ON_ATTACK_OBJECT] = get_mario_state,
    [HOOK_MARIO_OVERRIDE_GEOMETRY_INPUTS] = get_mario_state,
    [HOOK_ON_INTERACTIONS] = get_mario_state,
    [HOOK_ALLOW_FORCE_WATER_ACTION] = get_mario_state,
    [HOOK_MARIO_OVERRIDE_FLOOR_CLASS] = get_mario_state,
}

-- Hook everything after other mods
hook_event(HOOK_ON_MODS_LOADED, function ()
    for hookId = 0, HOOK_MAX - 1 do
        hook_event(hookId, function (...)
            -- special case for PVP
            if hookId == HOOK_ALLOW_PVP_ATTACK or hookId == HOOK_ON_PVP_ATTACK then
                local a, v = ...
                local rtrnVar = run_cosmetic_func(a, hookId, ...)
                local rtrnVarV = run_cosmetic_func(v, hookId, ...)
                if rtrnVarV ~= nil then return rtrnVarV
                else return rtrnVar end
            else
                local get = getIndex[hookId]
                local m = get and get(...) or gMarioStates[0]

                run_cosmetic_func(m, hookId, ...)
            end
        end)
    end
end)

local function on_sync()
    gPlayerSyncTable[0].cosmeticActive = get_cosmetic_from_name(modfs_storage_load("configCosmetic")) or 0
end

hook_event(HOOK_ON_SYNC_VALID, on_sync)