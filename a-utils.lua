-- Load Libraries
oTagLib = require("libs/oTagLib")
hudDodge = require("libs/hudDodge")

---@class Object
---@field oIsCarried integer
---@field oCustomCoins integer
---@field oThwompGroundPounded integer
---@field oThwompHitstun integer
---@field oHitMario integer
---@field oPrevHealth number
---@field oBooCoinFace integer
---@field oBooCoinAnimState integer
---@field oBooCoinSwitchMusic integer
---@field oScarecrowLastY integer
define_custom_obj_fields({
    oIsCarried = "u32",
    --oIsCarried = { type = "u32", global = true }, -- used in API
    oCustomCoins = "u32",
    oThwompGroundPounded = "u32",
    oThwompHitstun = "u32",
    oThwompPrevAngle = "u32",
    oHitMario = "u32",
    oPrevHealth = "f32",
    oBooCoinFace = "u32",
    oBooCoinAnimState = "u32",
    oBooCoinSwitchMusic = "u32",
    oScarecrowLastY = "f32",
})

evilFloorTypes = {
    [SURFACE_BURNING] = true,
    [SURFACE_DEEP_MOVING_QUICKSAND] = true,
    [SURFACE_DEEP_QUICKSAND] = true,
    [SURFACE_INSTANT_MOVING_QUICKSAND] = true,
    [SURFACE_INSTANT_QUICKSAND] = true,
    [SURFACE_DEATH_PLANE] = true,
    [SURFACE_VERY_SLIPPERY] = true,
    [SURFACE_VERTICAL_WIND] = true,
    [SURFACE_HORIZONTAL_WIND] = true,
}

--- @param obj Object
--- Replacement for DROP_TO_FLOOR()
function object_drop_to_floor(obj)
    local x = obj.oPosX
    local y = obj.oPosY
    local z = obj.oPosZ

    local floorHeight = find_floor_height(x, y + 200, z)
    obj.oPosY = floorHeight
    obj.oMoveFlags = (obj.oMoveFlags | OBJ_MOVE_ON_GROUND)
end

--[[
function obj_pos_to_vec3f(o)
    if not o then o = get_current_object() end
    return {x = o.oPosX, y = o.oPosY, z = o.oPosZ}
end
]]

function obj_to_obj_dist(o1, o2)
    if not o1 or not o2 then return 0x8000 end
    return math.sqrt((o1.oPosX - o2.oPosX)^2 + (o1.oPosY - o2.oPosY)^2 + (o1.oPosZ - o2.oPosZ)^2)
end

function obj_is_in_container(o)
    -- Check if inside Clam
    local oClam = obj_get_nearest_object_with_behavior_id(o, id_bhvClamShell)
    if oClam ~= nil and obj_to_obj_dist(o, oClam) < 100 then
        if oClam.oAction ~= 1 or oClam.oTimer < 15 then
            return true, oClam
        end
        return false, oClam
    end

    -- Check if inside breakable box
    local oBox = obj_get_nearest_object_with_behavior_id(o, id_bhvBreakableBox)
    if oBox ~= nil and obj_to_obj_dist(o, oBox) < 300 then
        return true, oBox
    end
    return false
end

-- Automatically check for if the objects is synced
local og_network_init_object = network_init_object
function network_init_object(object, standardSync, fieldTable)
    if object.oSyncID ~= 0 and sync_object_is_initialized(object.oSyncID) then
        return og_network_init_object(object, standardSync, fieldTable)
    end
end

local og_network_send_object = network_send_object
function network_send_object(object, reliable)
    if object.oSyncID ~= 0 and sync_object_is_initialized(object.oSyncID) then
        return og_network_send_object(object, reliable)
    end
end

function nearest_mario_state_to_pos(x, y, z)
    if not x or not y or not z then return end
    local nearest = nil;
    local nearestDist = 0;
    for i = 0, MAX_PLAYERS - 1 do
        local m = gMarioStates[i]
        if (not m.marioObj) then goto continue end
        if (not m.visibleToObjects) then goto continue end
        if (not is_player_active(gMarioStates[i])) then goto continue end
        local dist = math.sqrt((gMarioStates[i].pos.x - x)^2 + (gMarioStates[i].pos.y - y)^2 + (gMarioStates[i].pos.z - z)^2);
        if (nearest == nil or dist < nearestDist) then
            nearest = gMarioStates[i];
            nearestDist = dist;
        end
        ::continue::
    end

    return nearest;
end

function nearest_object_with_behavior_id_to_pos(x, y, z, bhvId)
    if not x or not y or not z or not bhvId then return end
    local nearest = nil;
    local nearestDist = 0;
    local o = obj_get_first_with_behavior_id(bhvId)
    while o do
        local dist = math.sqrt((o.oPosX - x)^2 + (o.oPosY - y)^2 + (o.oPosZ - z)^2);
        if (nearest == nil or dist < nearestDist) then
            nearest = o;
            nearestDist = dist;
        end
        o = obj_get_next_with_same_behavior_id(o)
    end

    return nearest, nearestDist
end

function nearest_object_to_pos_with_condition(x, y, z, condition)
    if not x or not y or not z then return end
    local nearest = nil;
    local nearestDist = 0;
    for i = 0, NUM_OBJ_LISTS - 1 do
        local o = obj_get_first(i)
        while o do
            local dist = math.sqrt((o.oPosX - x)^2 + (o.oPosY - y)^2 + (o.oPosZ - z)^2);
            if (nearest == nil or dist < nearestDist) and (not condition or condition(o)) then
                nearest = o;
                nearestDist = dist;
            end
            o = obj_get_next(o)
        end
    end

    return nearest, nearestDist
end

function timestamp(frames)
    if type(frames) ~= "number" then return "x:xx:x" end
    local seconds = math.round(frames) / 30
    local minutes = math.floor(seconds / 60)
    local milliseconds = math.floor((seconds - math.floor(seconds)) * 10)
    seconds = math.floor(seconds % 60)
    return minutes > 0 and string.format("%d:%02d.%01d", minutes, seconds, milliseconds) or string.format("%01d.%01d", seconds, milliseconds)
end

function ordinal(n)
    local s = tostring(n)
    -- Handle 11, 12, 13
    if #s >= 2 then
        local lastTwo = tonumber(string.sub(s, -2))
        if lastTwo >= 11 and lastTwo <= 13 then
            return s .. "th"
        end
    end
    
    local lastDigit = tonumber(string.sub(s, -1))
    if lastDigit == 1 then return s .. "st"
    elseif lastDigit == 2 then return s .. "nd"
    elseif lastDigit == 3 then return s .. "rd"
    else return s .. "th"
    end
end

function hash(word)
    local result = 5381
    for i = 1, #word do
        result = (result << 5) + result + word:byte(i)
    end
    return result
end

redeemPinkCoin = 7873909706893735147
redeems = {
    [249892621358844525] = function(code)
        djui_chat_message_create(string.format('Redeemed "%s" for 1000 coins', code))
        reward_user_coins(1000)
    end,
    [redeemPinkCoin] = function(code)
        local item = get_shop_item_from_name("Pink Companion")
        local itemTarget = 1000
        djui_chat_message_create(string.format('Redeemed "%s" to discount "%s" from %d to %d', code, item.name, item.coins, itemTarget))
        item.coins = itemTarget
    end,
}

---@param string string
--- Splits a string into a table by spaces
function string_split(string, splitAt)
    if splitAt == nil then
        splitAt = " "
    end
    local result = {}
    for match in string:gmatch(string.format("[^%s]+", splitAt)) do
        table.insert(result, match)
    end
    return result
end

function nearest_antibubble_mario_state_to_object(obj)
    if (not obj) then return nil end
    local nearest = nil;
    local nearestDist = 0;
    for i = 0, MAX_PLAYERS - 1 do
        local m = gMarioStates[i];
        if (not m.marioObj) then goto continue end
        if (m.marioObj == obj) then goto continue end
        if (m.action == ACT_BUBBLED or m.action == ACT_MASTER_CAP_BUBBLED) then goto continue end
        if (is_player_active(m) == 0) then goto continue end

        if m.action == ACT_DEATH_ON_BACK then
            goto continue
        end

        local dist = dist_between_objects(obj, m.marioObj);
        if (nearest == nil or dist < nearestDist) then
            nearest = m;
            nearestDist = dist;
        end

        ::continue::
    end

    return nearest;
end

function get_area_minimum_y()
    local m = gMarioStates[0] ---@type MarioState
    local np = gNetworkPlayers[0]
    if (m.area.camera and m.area.camera.mode == CAMERA_MODE_ROM_HACK) then return end
    if np.currCourseNum == COURSE_WF then    return true, 8; end;
    if np.currCourseNum == COURSE_CCM then   return true, (np.currAreaIndex == 2) and -5856 or -5068; end;
    if np.currCourseNum == COURSE_PSS then   return true, -4600; end;
    if np.currCourseNum == COURSE_BITDW then return true, -3416; end;
    if np.currCourseNum == COURSE_TTM then   return (np.currAreaIndex == 1) and true, -6000 or false end
    if np.currCourseNum == COURSE_RR then    return true, -4790; end;
    if np.currCourseNum == COURSE_BITS then  return true, -5065; end;
end

function bubbled_offset_visual(m)
    if not m then return end
    -- scary 3d trig ahead

    local forwardOffset = 25;
    local upOffset = -35;

    -- figure out forward vector
    local forward = {
        x = sins(m.faceAngle.y) * coss(m.faceAngle.x),
        y = -sins(m.faceAngle.x),
        z = coss(m.faceAngle.y) * coss(m.faceAngle.x),
    };
    vec3f_normalize(forward);

    -- figure out right vector
    local globalUp = { x = 0, y = 1, z = 0 };
    local right = { x = 0, y = 0, z = 0 };
    vec3f_cross(right, forward, globalUp);
    vec3f_normalize(right);

    -- figure out up vector
    local up = { x = 0, y = 0, z = 0 };
    vec3f_cross(up, right, forward);
    vec3f_normalize(up);

    -- offset forward direction
    vec3f_mul(forward, forwardOffset);
    vec3f_add(m.marioObj.header.gfx.pos, forward);

    -- offset up direction
    vec3f_mul(up, upOffset);
    vec3f_add(m.marioObj.header.gfx.pos, up);

    -- offset global up direction
    m.marioObj.header.gfx.pos.y = m.marioObj.header.gfx.pos.y - upOffset;
end

function mario_set_master_cap_bubbled(m)
    if not m then return end
    if (m.playerIndex ~= 0) then return end
    if (m.action == ACT_MASTER_CAP_BUBBLED) then return end

    gLocalBubbleCounter = 20;

    m.health = 0x880
    m.healCounter = 0;
    m.hurtCounter = 0;
    m.area.camera.cutscene = 0;
    m.statusForCamera.action = m.action;
    m.statusForCamera.cameraEvent = 0;
    m.marioObj.activeFlags = m.marioObj.activeFlags | ACTIVE_FLAG_MOVE_THROUGH_GRATE;
    set_mario_action(m, ACT_MASTER_CAP_BUBBLED, 0);

    gCutsceneTimer = 0;
    soft_reset_camera(m.area.camera);
end


local levelTimer = 0
function get_level_timer() return levelTimer end

local function level_timer_update() levelTimer = levelTimer + 1 end
local function level_timer_reset() levelTimer = 0 end
hook_event(HOOK_UPDATE, level_timer_update)
hook_event(HOOK_ON_LEVEL_INIT, level_timer_reset)

function num_to_hex(num)
    if num == 0 then
        return '0'
    end
    local neg = false
    if num < 0 then
        neg = true
        num = num * -1
    end
    local hexstr = "0123456789ABCDEF"
    local result = ""
    while num > 0 do
        local n = (num%16)
        result = string.sub(hexstr, n + 1, n + 1) .. result
        num = math.floor(num / 16)
    end
    result = '0x'..result
    if neg then
        result = '-' .. result
    end
    return result
end

function lerp_s16(a, b, t)
    a = math.s16(math.round(a))
    b = math.s16(math.round(b))

    local delta = b - a

    if delta > 0x8000 then
        delta = delta - 0x10000
    elseif delta < -0x8000 then
        delta = delta + 0x10000
    end

    return math.s16(a + delta * t)
end

function obj_get_nearest_object(o)
    local minDist = 0x20000;
    local closestObj = nil;

    if (o) then
        for i = 0, NUM_OBJ_LISTS - 1 do
            local obj = obj_get_first(i)
            repeat
                if obj ~= nil then
                    if o ~= obj and obj.activeFlags ~= ACTIVE_FLAG_DEACTIVATED then
                        local objDist = dist_between_objects(o, obj);
                        if (objDist < minDist) then
                            closestObj = obj;
                            minDist = objDist;
                        end
                    end
                    obj = obj_get_next(obj)
                end
            until obj == nil
        end
    end
    return closestObj;
end

---@param levelname string
function string_abbriviate(levelname)
	local s = ''
	local space = true
	-- Check for if levels actually have the 2d format like "1-2 Mushroom Caverns"
	_, _, format_name = string.find(levelname, "^(%d-%d)")
	if format_name then
		return levelname:sub(1,3)
	end
	-- Otherwise abbriviate level name
	for i = 1, #levelname do
		local c = levelname:sub(i,i)
		if space then
			if i ~= 1 or string.lower(levelname:sub(1,4)) ~= "the " then
				s = s..string.upper(c)
			end
			space = false
		end
		if c == " " or c == "-" then
			space = true
		end
	end
	return s
end

function mods_get_all_pausable()
    for _, mod in pairs(gActiveMods) do
        if not mod.pausable then
            return false
        end
    end

    return true;
end

function run_func_or_get_var(x, ...)
    if type(x) == "function" then
        return x(...)
    else
        return x
    end
end

function save_file_prefix(str)
    return "saveFile"..tostring(get_current_save_file_num())..(save_file_get_using_backup_slot() and "B" or "")..str
end

function imul(a, b)
    return math.u32(a * b)
end

function mulberry32(a)
    a = math.u32(a + 0x6D2B79F5)
    local t = a;
    t = imul(t ~ (t >> 15), t | 1);
    t = math.u32(t ~ (t + imul(t ~ (t >> 7), t | 61)))
    return math.u32(t ~ (t >> 14)) / 4294967296;
end

local mulberrySeed = 1
function mul_random_seed(seed)
    mulberrySeed = seed
end

function mul_random(a, b)
    local num = mulberry32(mulberrySeed)
    mulberrySeed = math.round(num*4294967296)
    if a then
        if b then
            return math.round(num*(b - a)) + a
        else
            return math.round(num*(a-1)) + 1
        end
    else
        return num
    end
end


function spawn_sync_object_if_not_exist(behaviorId, modelId, x, y, z, objSetupFunction, objDetectFunction)
    local o = obj_get_first_with_behavior_id(behaviorId)
    while o ~= nil do
        if not objDetectFunction or objDetectFunction(o) then
            return o
        end
        o = obj_get_next_with_same_behavior_id(o)
    end
    return spawn_sync_object(behaviorId, modelId, x, y, z, objSetupFunction)
end

function color_rainbow(v)
    -- bring into [0,1)
    local h = v % 1
    if h < 0 then h = h + 1 end

    -- which of the six "sectors" we're in
    local i = math.floor(h * 6)
    local f = (h * 6) - i       -- position within the sector
    local r,g,b

    if     i == 0 then r,g,b = 1,       f,       0
    elseif i == 1 then r,g,b = 1 - f,   1,       0
    elseif i == 2 then r,g,b = 0,       1,       f
    elseif i == 3 then r,g,b = 0,       1 - f,   1
    elseif i == 4 then r,g,b = f,       0,       1
    else               r,g,b = 1,       0,       1 - f
    end

    return { r = r*255, g = g*255, b = b*255 }
end

local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
function enc(data)
    return ((data:gsub('.', function(x) 
        local r,b='',x:byte()
        for i=8,1,-1 do r=r..(b%2^i-b%2^(i-1)>0 and '1' or '0') end
        return r;
    end)..'0000'):gsub('%d%d%d?%d?%d?%d?', function(x)
        if (#x < 6) then return '' end
        local c=0
        for i=1,6 do c=c+(x:sub(i,i)=='1' and 2^(6-i) or 0) end
        return b:sub(c+1,c+1)
    end)..({ '', '==', '=' })[#data%3+1])
end

-- decoding
function dec(data)
    data = string.gsub(data, '[^'..b..'=]', '')
    return (data:gsub('.', function(x)
        if (x == '=') then return '' end
        local r,f='',(b:find(x)-1)
        for i=6,1,-1 do r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0') end
        return r;
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
        if (#x ~= 8) then return '' end
        local c=0
        for i=1,8 do c=c+(x:sub(i,i)=='1' and 2^(8-i) or 0) end
            return string.char(c)
    end))
end

-- Custom Save System
local modFs = mod_fs_get() or mod_fs_create()
local saveData = modFs:get_file("better_coins_save_data.bin") or modFs:create_file("better_coins_save_data.bin", false)
saveData:set_text_mode(false)
local saveDataTable = {}
local saveString = saveData:read_string()
if saveString then
    for _, str in pairs(string_split(dec(saveString), ",")) do
        local strKeyValue = string_split(str, "=")
        if strKeyValue[1] and strKeyValue[2] then
            saveDataTable[strKeyValue[1]] = strKeyValue[2]
        end
    end
end

local function write_save_table()
    if get_active_mod().index ~= MOD_INDEX then
        return false
    end
    saveData:erase(saveData.size)
    saveData:rewind()
    local saveString = ""
    for key, value in pairs(saveDataTable) do
        saveString = saveString..key.."="..value..","
    end

    saveData:write_string(enc(saveString))
    return modFs:save()
end

---@param key string
---@param value string
function modfs_storage_save(key, value)
    saveDataTable[key] = value
    return write_save_table()
end

---@param key string
---@param failsafe string?
function modfs_storage_load(key, failsafe)
    return saveDataTable[key] or failsafe
end

---@param key string
---@param value integer
function modfs_storage_save_integer(key, value)
    saveDataTable[key] = tostring(value)
    return write_save_table()
end

---@param key string
---@param failsafe integer?
function modfs_storage_load_integer(key, failsafe)
    return tonumber(saveDataTable[key]) or failsafe
end

---@param key string
---@param value boolean
function modfs_storage_save_bool(key, value)
    saveDataTable[key] = value and "true" or "false"
    return write_save_table()
end

---@param key string
---@param failsafe boolean?
function modfs_storage_load_bool(key, failsafe)
    if saveDataTable[key] ~= nil then
        return saveDataTable[key] == "true"
    else
        return failsafe
    end
end

function modfs_storage_load_all()
    return saveDataTable
end

---@param key string
function modfs_storage_remove(key)
    saveDataTable[key] = nil
    return write_save_table()
end