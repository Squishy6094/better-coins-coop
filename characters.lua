
local ACT_GODDESS_FLICK = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_AIR)

---@param m MarioState
local function act_goddess_flick(m)
    if m.actionTimer > 30 then
        set_mario_action(m, ACT_FREEFALL, 0)
    end

    if m.actionTimer > 5 and m.actionState == 0 then
        if m.playerIndex == 0 then
            spawn_sync_object(id_bhvCoinProjectile, E_MODEL_NONE, get_hand_foot_pos_x(m, 0), get_hand_foot_pos_y(m, 0), get_hand_foot_pos_z(m, 0), function(o)
                o.globalPlayerIndex = network_global_index_from_local(0)
            end)
        end
        m.actionState = m.actionState + 1
    end

    m.actionTimer = m.actionTimer + 1
end

hook_mario_action(ACT_GODDESS_FLICK, act_goddess_flick, INT_PUNCH)

local function goddess_before_action(m, nextAct)
    if nextAct == ACT_PUNCHING then
        return set_mario_action(m, ACT_GODDESS_FLICK, 0)
    end
end

local function on_mods_loaded()
    if not charSelectExists then return end

    -- Check unlock condition
    local goddessUnlocked = modfs_storage_load_bool("goddessUnlocked", false)
    local function goddess_unlock()
        if goddessUnlocked then return end
        local _, levelData = master_cap_get_level()
        if levelData.runState == 1 and levelData.coins >= 250 then
            modfs_storage_save_bool("goddessUnlocked", true)
            goddessUnlocked = true
        end
    end

    hook_event(HOOK_UPDATE, goddess_unlock)

    CT_GODDESS = charSelect.character_add("Goddess", "WIP", "Better Coins Team", "01002d", E_MODEL_MARIO, CT_MARIO)
    charSelect.character_set_locked(CT_GODDESS, function()
        return goddessUnlocked
    end, true)
    charSelect.character_hook_moveset(CT_GODDESS, HOOK_BEFORE_SET_MARIO_ACTION, goddess_before_action)
end

hook_event(HOOK_ON_MODS_LOADED, on_mods_loaded)