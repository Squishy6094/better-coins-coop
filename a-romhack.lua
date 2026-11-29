LEVEL_MASTER_CAP_STAGE = level_register("level_master_cap_stage_entry", COURSE_MAX, "Master Cap in Paradise", "master_cap_stage", 28000, 0x28, 0x28, 0x28)

CURR_ROMHACK = "sm64"
GAMEMODE_ACTIVE = false

for i in pairs(gActiveMods) do
    local mod = gActiveMods[i]
    if mod.incompatible ~= nil then
        if mod.incompatible:find("romhack") then
            CURR_ROMHACK = mod.name
        end
        if mod.incompatible:find("gamemode") then
            GAMEMODE_ACTIVE = true
        end
    end
    if mod.category ~= nil then
        if mod.category:find("romhack") then
            CURR_ROMHACK = mod.name
        end
        if mod.category:find("gamemode") then
            GAMEMODE_ACTIVE = true
        end
    end
    CURR_ROMHACK = CURR_ROMHACK:gsub("\\(.-)\\", "")
    CURR_ROMHACK = CURR_ROMHACK:gsub('%W','')
    CURR_ROMHACK = CURR_ROMHACK:gsub('v%d+','')
    CURR_ROMHACK = CURR_ROMHACK:lower()
end

romhackData = {
    ["bettercoins"] = {
        [LEVEL_MASTER_CAP_STAGE] = {
            [1] = {
                masterCap = {x = -6700, y = 400, z = -900, yaw = 0x4000}
            }
        }
    },
    ["sm64"] = {
        starCount = 120,
        [LEVEL_CASTLE_GROUNDS] = {
            [1] = {
                masterCap = 0,
                masterDoor = {x = -5626, y = 543, z = -3994, yaw = 0x2800},
                shopkeeper = {x = 400, y = 810, z = -125, yaw = -0x1800},
                retroSecret = {x = 1394, y = 3174, z = -4072},
            },
        },
        [LEVEL_CASTLE] = {
            [1] = {
                masterCap = 0,
                retroSecret = {x = -1021, y = -50, z = 715},
            },
            [2] = {
                masterCap = 0,
                retroSecret = {x = 3159, y = 1613, z = 3159},
            },
            [3] = {
                masterCap = 0,
                retroSecret = {x = 7000, y = -1586, z = -510},
            },
        },
        [LEVEL_CASTLE_COURTYARD] = {
            [1] = {
                masterCap = 0,
                retroSecret = {x = 0, y = 512, z = 462},
            },
        },
        [LEVEL_BOB] = {
            [1] = {
                masterCap = {x = -6700, y = 350, z = 4600, yaw = 0x4000},
                retroSecret = {x = 7152, y = 2030, z = -6718},
            }
        },
        [LEVEL_WF] = {
            [1] = {
                masterCap = {x = 3000, y = 600, z = 4610, yaw = 0x8000},
                retroSecret = {x = 4000, y = 1075, z = -4000},
            }
        },
        [LEVEL_CCM] = {
            [1] = {
                masterCap = {x = -1350, y = 2900, z = -1600, yaw = 0x8000},
                retroSecret = {x = 2211, y = -3887, z = 4138},
            },
            [2] = {
                retroSecret = {x = -6567, y = -4812, z = -7526},
            },
        },
        [LEVEL_JRB] = {
            [1] = {
                masterCap = {x = -6800, y = 1500, z = -500, yaw = 0x2000},
                retroSecret = {x = -4154, y = -2966, z = -2940},
            }
        },
        [LEVEL_BBH] = {
            [1] = {
                masterCap = {x = 670, y = 204, z = 3383, yaw = 0x2000},
                retroSecret = {x = -1554, y = 0, z = -1782, yaw = 0x2000},
            }
        },
        [LEVEL_SA] = {
            [1] = {
                masterCap = {x = 800, y = -1800, z = 800, yaw = 0x2000},
                retroSecret = 0,
            }
        },
        [LEVEL_PSS] = {
            [1] = {
                masterCap = {x = 5423, y = 6400, z = -4754, yaw = 0},
                retroSecret = {x = -4740, y = -3057, z = -2980},
            }
        },
        [LEVEL_TOTWC] = {
            [1] = {
                masterCap = {x = 0, y = 2400, z = 0, yaw = 0x4000},
                retroSecret = {x = -999, y = -2047, z = 1012},
            }
        },
        [LEVEL_BITDW] = {
            [1] = {
                masterCap = {x = -7150, y = -2700, z = 3550, yaw = 0x4000},
                retroSecret = {x = 2370, y = 1024, z = -165},
            }
        },
        [LEVEL_BOWSER_1] = {
            levelMerge = LEVEL_BITDW
        },

        [LEVEL_LLL] = {
            [1] = {
                masterCap = {x = -2558, y = 500, z = 6278, yaw = 0x4000},
                retroSecret = {x = 4172, y = 563, z = 4793},
            },
            [2] = {
                retroSecret = {x = 2325, y = 3862, z = -1683},
            },
        },
        [LEVEL_SSL] = {
            [1] = {
                masterCap = {x = -400, y = 400, z = 6522, yaw = 0x4000},
                retroSecret = {x = 7106, y = 0, z = -3524},
            },
            [2] = {
                retroSecret = {x = -3223, y = 0, z = -3280},
            },
        },
        [LEVEL_HMC] = {
            [1] = {
                masterCap = {x = -7346, y = 2425, z = 6923, yaw = 0x6000},
                retroSecret = {x = 6439, y = -357, z = -1578},
            },
        },
        [LEVEL_DDD] = {
            [1] = {
                masterCap = {x = -3000, y = 200, z = 500, yaw = 0},
                retroSecret = 0,
            },
            [2] = {
                retroSecret = {x = 1765, y = 929, z = -1792},
            },
        },
        [LEVEL_COTMC] = {
            [1] = {
                masterCap = {x = -3400, y = 400, z = 10, yaw = 0x3D00},
                retroSecret = {x = 573, y = 256, z = -4884},
            },
        },
        [LEVEL_VCUTM] = {
            [1] = {
                masterCap = {x = -3276, y = 6134, z = -6143, yaw = -0x4000},
                retroSecret = {x = 4710, y = 26, z = -6248},
            },
        },
        [LEVEL_WMOTR] = {
            [1] = {
                masterCap = {x = -355, y = 2069, z = -771, yaw = 0x2000},
                retroSecret = {x = -4749, y = 824, z = 0},
            },
        },
        [LEVEL_BOWSER_2] = {
            levelMerge = LEVEL_BITFS
        },

        [LEVEL_SL] = {
            [1] = {
                masterCap = {x = 5500, y = 1400, z = 3000, yaw = 0x8000},
                retroSecret = {x = -3689, y = 1622, z = -3180},
            },
            [2] = {
                retroSecret = {x = -1330, y = 0, z = -100},
            },
        },
        [LEVEL_WDW] = {
            [1] = {
                masterCap = {x = 4080, y = 400, z = -2048, yaw = 0x0000},
                retroSecret = {x = -1077, y = 4199, z = 1277},
            },
            [2] = {
                retroSecret = {x = 1975, y = -1586, z = 3645},
            },
        },
        [LEVEL_TTM] = {
            [1] = {
                masterCap = {x = 4939, y = -3500, z = 5087, yaw = 0x4000},
                retroSecret = {x = -1935, y = -706, z = -3131},
            },
            [2] = {
                retroSecret = 0,
            },
            [3] = {
                retroSecret = 0,
            },
            [4] = {
                retroSecret = {x = -7284, y = -1865, z = -3996},
            },
        },
        [LEVEL_THI] = {
            [1] = {
                masterCap = {x = -5799, y = -2369, z = 7594, yaw = -0x4000, scale = 2},
                retroSecret = {x = -520, y = -2544, z = 6665, scale = 2},
            },
            [2] = {
                masterCap = {x = -1716, y = -690, z = 2267, yaw = -0x4000, scale = 0.5},
                retroSecret = {x = -152, y = -767, z = 1998, scale = 0.5},
            },
            [3] = {
                retroSecret = {x = -1600, y = 512, z = -1899},
            },
        },
        [LEVEL_TTC] = {
            [1] = {
                masterCap = {x = 1068, y = -4422, z = -217, yaw = 0x6000},
                retroSecret = {x = -945, y = 6011, z = -838},
            },
        },
        [LEVEL_RR] = {
            [1] = {
                masterCap = {x = 2060, y = -1433, z = 2070, yaw = 0x4000},
                retroSecret = {x = -4979, y = 6451, z = -5125},
            },
        },
        [LEVEL_BITFS] = {
            [1] = {
                masterCap = {x = -6280, y = -2400, z = 0, yaw = 0x4000},
                retroSecret = {x = 2458, y = 3789, z = 103},
            }
        },

        [LEVEL_BITS] = {
            [1] = {
                masterCap = {x = -5900, y = -4300, z = 0, yaw = 0x4000},
                retroSecret = {x = -3728, y = -1535, z = -778},
            }
        },
        [LEVEL_BOWSER_3] = {
            levelMerge = LEVEL_BITS
        },
    },
    ["supermario74ee"] = {
        starCount = 151,
        [LEVEL_CASTLE_COURTYARD] = {
            [1] = {
                masterDoor = {x = 3708, y = -714, z = -1200, yaw = -0x2000},
            },
            [2] = {
                masterDoor = {x = -3708, y = -765, z = -1200, yaw = 0x2000},
            },
        },
    },
}

if not romhackData[CURR_ROMHACK] then
    romhackData[CURR_ROMHACK] = {
        [LEVEL_CASTLE_GROUNDS] = {},
        [LEVEL_CASTLE] = {},
        [LEVEL_CASTLE_COURTYARD] = {},
        [LEVEL_BOWSER_1] = {
            levelMerge = LEVEL_BITDW,
        },
        [LEVEL_BOWSER_2] = {
            levelMerge = LEVEL_BITFS,
        },
        [LEVEL_BOWSER_3] = {
            levelMerge = LEVEL_BITS,
        },
    }
end

function get_romhack_data(romhack)
    romhack = romhack or CURR_ROMHACK
    return romhack, romhackData[romhack]
end

---@param level integer
---@param area integer
---@return string, table, integer
function get_romhack_level_data(level, area)
    local hackName, hackData = get_romhack_data()
    repeat
        if hackData[level] then
            if hackData[level].levelMerge then
                level = hackData[level].levelMerge
            end
        else
            if level > LEVEL_COUNT then
                for otherHackName, otherHackData in pairs(romhackData) do
                    if otherHackData[level] then
                        hackName = otherHackName
                        hackData = otherHackData
                    end
                end
            end
        end
    until hackData[level] == nil or hackData[level].levelMerge == nil
    if not hackData[level] then
        hackData[level] = {}
    end
    if not hackData[level][area] then
        hackData[level][area] = {}
    end
    return hackName, hackData[level][area], level
end

function set_romhack_data(romhack, hackData)
    romhack = romhack or CURR_ROMHACK
    romhackData[romhack] = hackData
    on_mods_loaded()
end

--------------------------
-- Romhack Star Counter --
--------------------------

function on_mods_loaded()

local sLevelTable = {
    LEVEL_BBH,
    LEVEL_CCM,
    LEVEL_CASTLE,
    LEVEL_HMC,
    LEVEL_SSL,
    LEVEL_BOB,
    LEVEL_SL,
    LEVEL_WDW,
    LEVEL_JRB,
    LEVEL_THI,
    LEVEL_TTC,
    LEVEL_RR,
    LEVEL_CASTLE_GROUNDS,
    LEVEL_BITDW,
    LEVEL_VCUTM,
    LEVEL_BITFS,
    LEVEL_SA,
    LEVEL_BITS,
    LEVEL_LLL,
    LEVEL_DDD,
    LEVEL_WF,
    LEVEL_ENDING,
    LEVEL_CASTLE_COURTYARD,
    LEVEL_PSS,
    LEVEL_COTMC,
    LEVEL_TOTWC,
    LEVEL_BOWSER_1,
    LEVEL_WMOTR,
    LEVEL_BOWSER_2,
    LEVEL_BOWSER_3,
    LEVEL_TTM
}

local isRomhack = false

for _, levelNum in pairs(sLevelTable) do
    if not level_is_vanilla_level(levelNum) then
        isRomhack = true
    end
end

local function check_exclamation_box(bhvParams)
    local contents = get_exclamation_box_contents()
    local bhvParams2ndByte = (bhvParams >> 16) & 0xFF

    for id, content in pairs(contents) do
        if content.id == bhvParams2ndByte and gStarBehaviors[content.behavior] then
            return true
        end
    end
end

local function check_toad(bhvParams)


    local sStarDialogTable = {
        [gBehaviorValues.dialogs.ToadStar1Dialog] = true,
        [gBehaviorValues.dialogs.ToadStar2Dialog] = true,
        [gBehaviorValues.dialogs.ToadStar3Dialog] = true,
    }

    local dialog = (bhvParams >> 24) & 0xFF

    return sStarDialogTable[dialog]
end

local function check_mips()
    local count = 0

    if gBehaviorValues.MipsStar1Requirement < 182 then
        count = count + 1
    end

    if gBehaviorValues.MipsStar2Requirement < 182 then
        count = count + 1
    end

    return count
end

gStarBehaviors = {
    [id_bhvEyerokBoss] = function (bhvParams) return true end,
    [id_bhvTreasureChestsJrb] = function (bhvParams) return true end,
    [id_bhvTreasureChests] = function (bhvParams) return true end,
    [id_bhvMerryGoRoundBooManager] = function (bhvParams) return true end,
    [id_bhvBalconyBigBoo] = function (bhvParams) return true end,
    [id_bhvBigChillBully] = function (bhvParams) return true end,
    [id_bhvTuxiesMother] = function (bhvParams) return true end,
    [id_bhvWigglerHead] = function (bhvParams) return true end,
    [id_bhvKingBobomb] = function (bhvParams) return true end,
    [id_bhvWhompKingBoss] = function (bhvParams) return true end,
    [id_bhvBigBully] = function (bhvParams) return true end,
    [id_bhvBigBullyWithMinions] = function (bhvParams) return true end,
    [id_bhvMantaRay] = function (bhvParams) return true end,
    [id_bhvCcmTouchedStarSpawn] = function (bhvParams) return true end,
    [id_bhvSnowmansHead] = function (bhvParams) return true end,
    [id_bhvJetStreamRingSpawner] = function (bhvParams) return true end,
    [id_bhvGhostHuntBigBoo] = function (bhvParams) return true end,
    [id_bhvUkikiCage] = function (bhvParams) return true end,
    [id_bhvRacingPenguin] = function (bhvParams) return true end,
    [id_bhvKoopaRaceEndpoint] = function (bhvParams) return true end,

    [id_bhvStar] = function (bhvParams) return true end,
    [id_bhvSpawnedStar] = function (bhvParams) return true end,
    [id_bhvHiddenStar] = function (bhvParams) return true end,
    [id_bhvHiddenRedCoinStar] = function (bhvParams) return true end,
    [id_bhvBowserCourseRedCoinStar] = function (bhvParams) return true end,

    [id_bhvExclamationBox] = check_exclamation_box,

    [id_bhvKlepto] = function (bhvParams) return (bhvParams & 0x00FF0000) ~= 0 end,
    [id_bhvMrI] = function (bhvParams) return (bhvParams & 0x00FF0000) ~= 0 end,
    [id_bhvFirePiranhaPlant] = function (bhvParams, count) return ((bhvParams & 0x00FF0000) ~= 0 and count == 1) end,
    [id_bhvUnagi] = function (bhvParams) return ((bhvParams >> 16) & 0xFF) == 1 end,
    [id_bhvToadMessage] = check_toad,

    [id_bhvMips] = check_mips,
}

-- Check for common custom behaviors
if get_id_from_behavior_name("bhvFlipswitch_Panel_MOP") then
    gStarBehaviors[get_id_from_behavior_name("bhvFlipswitch_Panel_MOP")] = function (bhvParams, count) return ((bhvParams & 0x00FF0000) ~= 0 and count == 1) end
end

local behaviorCounts = {}
local function check_bhv_for_star(behavior, bhvParams)
    if not behavior then return 0 end
    if not gStarBehaviors[behavior] then return 0 end

    behaviorCounts[behavior] = (behaviorCounts[behavior] or 0) + 1
    local count = behaviorCounts[behavior]

    bhvParams = bhvParams or 0

    local result = gStarBehaviors[behavior](bhvParams, count)
    if result and result ~= 0 then
        --log_to_console("      "..get_behavior_name_from_id(behavior).." - "..tostring(result))
    end

    if result == true then return 1 end
    if result == false or result == nil then return 0 end

    return result
end

local function get_all_possible_level_stars(level)
    if isRomhack and level_is_vanilla_level(level) then return 0 end
    local stars = 0

    level_script_parse(level, function (_, bhvData, macroBhvIds, macroBhvArgs)
        if macroBhvIds and macroBhvArgs then
            for i, macroBhvId in pairs(macroBhvIds) do
                stars = stars + check_bhv_for_star(macroBhvId, macroBhvArgs[i])
            end
        else
            if bhvData and bhvData.behavior then
                stars = stars + check_bhv_for_star(bhvData.behavior, bhvData.behaviorArg)
            end
        end
    end)

    if stars ~= 7 and gLevelValues.coinsRequiredForCoinStar > 0 and course_is_main_course(get_level_course_num(level)) then
        stars = stars + 1
    end

    return stars
end

local function get_max_possible_stars()
    log_to_console("Better Coins: Running Star Parser...")
    local count = 0
    for _, levelNum in pairs(sLevelTable) do
        if levelNum and not (isRomhack and level_is_vanilla_level(levelNum)) then
            --local courseNum = get_level_course_num(levelNum)
            --local levelCollected = save_file_get_course_star_count(get_current_save_file_num() - 1, courseNum - 1)
            local levelCount = get_all_possible_level_stars(levelNum)
            count = count + levelCount
            --log_to_console("   "..levelNum.. " - " .. get_level_name(courseNum, levelNum, 1) .. " - " .. tostring(levelCollected) .. "/" .. tostring(levelCount) .. " ("..tostring(count)..")", (levelCollected < levelCount) and CONSOLE_MESSAGE_WARNING or CONSOLE_MESSAGE_INFO)
            if not romhackData[CURR_ROMHACK][levelNum] then
                romhackData[CURR_ROMHACK][levelNum] = {}
            end
            romhackData[CURR_ROMHACK][levelNum].parsedStars = levelCount or 0
            if not romhackData[CURR_ROMHACK][levelNum].starCount then
                romhackData[CURR_ROMHACK][levelNum].starCount = romhackData[CURR_ROMHACK][levelNum].parsedStars
            end
        end
    end

    -- Account for slide stars
    if isRomhack then
        if gLevelValues.pssSlideStarTime ~= 630 or gLevelValues.pssSlideStarIndex ~= 1 then
            count = count + 1
        end
    else
        count = count + 1
    end

    return count
end

romhackData[CURR_ROMHACK].parsedStars = get_max_possible_stars()
if not romhackData[CURR_ROMHACK].starCount then
    romhackData[CURR_ROMHACK].starCount = romhackData[CURR_ROMHACK].parsedStars
end

function get_romhack_star_count()
    return romhackData[CURR_ROMHACK].starCount
end

local unlocked, reason = master_cap_allowed()
log_to_console('Better Coins: Hack - "'..CURR_ROMHACK..'" | Stars - '..tostring(get_romhack_star_count()).." ("..tostring(romhackData[CURR_ROMHACK].parsedStars)..")")
end

hook_event(HOOK_ON_MODS_LOADED, on_mods_loaded)
