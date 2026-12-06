
---@param status boolean? Forces Master Cap On/Off (use nil to return to default functionality)
local function master_cap_allow_spawn(status)
    gGlobalSyncTable.allowMasterCapApi = status
end

_G.betterCoins = {
    get_romhack_data = get_romhack_data,
    set_romhack_data = set_romhack_data,

    bhv_init_for_magnitize = bhv_init_for_magnitize,
    bhv_check_for_magnitize = bhv_check_for_magnitize,
    is_object_being_carried = is_object_being_carried,
    hook_range_multiplier = hook_range_multiplier,
    hook_attract_object = hook_attract_object,

    reward_user_coins = reward_user_coins,
    add_shop_item = add_shop_item,
    get_shop_item_from_name = get_shop_item_from_name,
    add_cosmetic = add_cosmetic,
    hook_shopkeeper_context_dialog = hook_shopkeeper_context_dialog,

    modfs_storage_save = modfs_storage_save,
    modfs_storage_load = modfs_storage_load,
    modfs_storage_save_integer = modfs_storage_save_integer,
    modfs_storage_load_integer = modfs_storage_load_integer,
    modfs_storage_save_bool = modfs_storage_save_bool,
    modfs_storage_load_bool = modfs_storage_load_bool,

    -- Master Cap Funcs
    master_cap_init_level = master_cap_init_level,
    master_cap_get_merged_level_num = master_cap_get_merged_level_num,
    master_cap_allow_spawn = master_cap_allow_spawn,
}